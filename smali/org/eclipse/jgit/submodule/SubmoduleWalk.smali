###### Class org.eclipse.jgit.submodule.SubmoduleWalk (org.eclipse.jgit.submodule.SubmoduleWalk)
.class public Lorg/eclipse/jgit/submodule/SubmoduleWalk;
.super Ljava/lang/Object;
.source "SubmoduleWalk.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;
    }
.end annotation


# instance fields
.field private factory:Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;

.field private modulesConfig:Lorg/eclipse/jgit/lib/Config;

.field private path:Ljava/lang/String;

.field private pathToName:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private repoConfig:Lorg/eclipse/jgit/lib/StoredConfig;

.field private final repository:Lorg/eclipse/jgit/lib/Repository;

.field private rootTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

.field private final walk:Lorg/eclipse/jgit/treewalk/TreeWalk;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 373
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 374
    iput-object p1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    .line 375
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repoConfig:Lorg/eclipse/jgit/lib/StoredConfig;

    .line 376
    new-instance v0, Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const/4 p1, 0x1

    .line 377
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    return-void
.end method

.method public static containsGitModulesFile(Lorg/eclipse/jgit/lib/Repository;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 524
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 527
    :cond_8
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object p0

    const-string v1, ".gitmodules"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 529
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method public static forIndex(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    new-instance v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 96
    :try_start_5
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object p0

    .line 97
    new-instance v1, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_11} :catch_12

    return-object v0

    :catch_12
    move-exception p0

    .line 99
    invoke-virtual {v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    .line 100
    throw p0
.end method

.method public static forPath(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    new-instance v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 124
    :try_start_5
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 125
    invoke-static {p2}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p0

    .line 126
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 127
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setRootTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 128
    :cond_12
    invoke-virtual {v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result p1
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_16} :catch_26

    if-nez p1, :cond_1d

    .line 135
    invoke-virtual {v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    const/4 p0, 0x0

    return-object p0

    .line 129
    :cond_1d
    :try_start_1d
    iget-object p1, v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->isDone(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z

    move-result p1
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_23} :catch_26

    if-eqz p1, :cond_12

    return-object v0

    :catch_26
    move-exception p0

    .line 132
    invoke-virtual {v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    .line 133
    throw p0
.end method

.method public static forPath(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Ljava/lang/String;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    new-instance v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 158
    :try_start_5
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 159
    invoke-static {p2}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p0

    .line 160
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 161
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setRootTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 162
    :cond_12
    invoke-virtual {v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result p1
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_16} :catch_26

    if-nez p1, :cond_1d

    .line 169
    invoke-virtual {v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    const/4 p0, 0x0

    return-object p0

    .line 163
    :cond_1d
    :try_start_1d
    iget-object p1, v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->isDone(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z

    move-result p1
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_23} :catch_26

    if-eqz p1, :cond_12

    return-object v0

    :catch_26
    move-exception p0

    .line 166
    invoke-virtual {v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    .line 167
    throw p0
.end method

.method private getBuilder()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/lib/BaseRepositoryBuilder<",
            "*+",
            "Lorg/eclipse/jgit/lib/Repository;",
            ">;"
        }
    .end annotation

    .line 651
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->factory:Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;

    if-eqz v0, :cond_b

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    goto :goto_10

    :cond_b
    new-instance v0, Lorg/eclipse/jgit/lib/RepositoryBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;-><init>()V

    :goto_10
    return-object v0
.end method

.method private getModuleName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 539
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->pathToName:Ljava/util/Map;

    if-eqz v0, :cond_b

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    if-eqz v0, :cond_f

    move-object p1, v0

    :cond_f
    return-object p1
.end method

.method public static getSubmoduleDirectory(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/io/File;
    .registers 3

    .line 184
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getSubmoduleRemoteUrl(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "./"

    .line 292
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "../"

    if-nez v1, :cond_11

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    return-object p1

    :cond_11
    const-string v1, "HEAD"

    .line 297
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    const-string v3, "remote"

    if-eqz v1, :cond_38

    .line 299
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v4

    if-eqz v4, :cond_25

    .line 300
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    .line 301
    :cond_25
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v4

    .line 303
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "branch"

    .line 301
    invoke-virtual {v4, v5, v1, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_39

    :cond_38
    const/4 v1, 0x0

    :goto_39
    if-nez v1, :cond_3d

    const-string v1, "origin"

    .line 311
    :cond_3d
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v4

    const-string v5, "url"

    invoke-virtual {v4, v3, v1, v5}, Lorg/eclipse/jgit/lib/StoredConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x2f

    if-nez v1, :cond_5d

    .line 317
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 319
    sget-char p0, Ljava/io/File;->separatorChar:C

    const/16 v4, 0x5c

    if-ne v4, p0, :cond_5d

    .line 320
    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 324
    :cond_5d
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v4, 0x1

    sub-int/2addr p0, v4

    invoke-virtual {v1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/4 v5, 0x0

    if-ne p0, v3, :cond_73

    .line 325
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, v4

    invoke-virtual {v1, v5, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_73
    move p0, v3

    .line 329
    :goto_74
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-gtz v6, :cond_7b

    goto :goto_b9

    .line 330
    :cond_7b
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_87

    const/4 v6, 0x2

    .line 331
    invoke-virtual {p1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_74

    .line 332
    :cond_87
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b9

    .line 333
    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    if-ge v6, v4, :cond_99

    const/16 p0, 0x3a

    .line 335
    invoke-virtual {v1, p0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    :cond_99
    if-lt v6, v4, :cond_a5

    .line 342
    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x3

    .line 343
    invoke-virtual {p1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_74

    .line 339
    :cond_a5
    new-instance p0, Ljava/io/IOException;

    .line 340
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->submoduleParentRemoteUrlInvalid:Ljava/lang/String;

    new-array v0, v4, [Ljava/lang/Object;

    aput-object v1, v0, v5

    .line 339
    invoke-static {p1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 347
    :cond_b9
    :goto_b9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getSubmoduleRepository(Ljava/io/File;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 215
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getSubmoduleRepository(Ljava/io/File;Ljava/lang/String;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p0

    return-object p0
.end method

.method public static getSubmoduleRepository(Ljava/io/File;Ljava/lang/String;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/Repository;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 233
    new-instance v0, Lorg/eclipse/jgit/lib/RepositoryBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;-><init>()V

    .line 232
    invoke-static {p0, p1, p2, v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getSubmoduleRepository(Ljava/io/File;Ljava/lang/String;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p0

    return-object p0
.end method

.method public static getSubmoduleRepository(Ljava/io/File;Ljava/lang/String;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;)Lorg/eclipse/jgit/lib/Repository;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/util/FS;",
            "Lorg/eclipse/jgit/lib/BaseRepositoryBuilder<",
            "*+",
            "Lorg/eclipse/jgit/lib/Repository;",
            ">;)",
            "Lorg/eclipse/jgit/lib/Repository;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 258
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 259
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    const/4 p1, 0x0

    if-nez p0, :cond_d

    return-object p1

    :cond_d
    const/4 p0, 0x1

    .line 264
    :try_start_e
    invoke-virtual {p3, p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setMustExist(Z)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p0

    .line 265
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setFS(Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p0

    .line 266
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setWorkTree(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p0

    .line 267
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->build()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p0
    :try_end_1e
    .catch Lorg/eclipse/jgit/errors/RepositoryNotFoundException; {:try_start_e .. :try_end_1e} :catch_1f

    return-object p0

    :catch_1f
    return-object p1
.end method

.method public static getSubmoduleRepository(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v0

    .line 200
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object p0

    .line 199
    invoke-static {v0, p1, p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getSubmoduleRepository(Ljava/io/File;Ljava/lang/String;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p0

    return-object p0
.end method

.method private lazyLoadModulesConfig()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 533
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    if-nez v0, :cond_7

    .line 534
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->loadModulesConfig()Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    :cond_7
    return-void
.end method

.method private loadPathNames()V
    .registers 7

    const/4 v0, 0x0

    .line 496
    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->pathToName:Ljava/util/Map;

    .line 497
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    if-eqz v0, :cond_33

    .line 498
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 499
    iget-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    const-string v2, "submodule"

    .line 500
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Config;->getSubsections(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 499
    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_21

    .line 505
    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->pathToName:Ljava/util/Map;

    goto :goto_33

    .line 500
    :cond_21
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 501
    iget-object v4, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    const-string v5, "path"

    invoke-virtual {v4, v2, v3, v5}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    :cond_33
    :goto_33
    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 835
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    return-void
.end method

.method public getConfigUpdate()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 727
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repoConfig:Lorg/eclipse/jgit/lib/StoredConfig;

    .line 728
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModuleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "update"

    const-string v3, "submodule"

    .line 727
    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/lib/StoredConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getConfigUrl()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 700
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repoConfig:Lorg/eclipse/jgit/lib/StoredConfig;

    .line 701
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModuleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "url"

    const-string v3, "submodule"

    .line 700
    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/lib/StoredConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDirectory()Ljava/io/File;
    .registers 3

    .line 606
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    iget-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->path:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getSubmoduleDirectory(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public getHead()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 787
    :try_start_1
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    if-nez v1, :cond_d

    if-eqz v1, :cond_c

    .line 792
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_20

    :cond_c
    return-object v0

    :cond_d
    :try_start_d
    const-string v2, "HEAD"

    .line 791
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_19

    if-eqz v1, :cond_18

    .line 792
    :try_start_15
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_18
    return-object v2

    :catchall_19
    move-exception v0

    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_1f
    throw v0
    :try_end_20
    .catchall {:try_start_15 .. :try_end_20} :catchall_20

    :catchall_20
    move-exception v1

    if-eqz v0, :cond_29

    if-eq v0, v1, :cond_2a

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2a

    :cond_29
    move-object v0, v1

    :cond_2a
    :goto_2a
    throw v0
.end method

.method public getHeadRef()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 802
    :try_start_1
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    if-nez v1, :cond_d

    if-eqz v1, :cond_c

    .line 808
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_2c

    :cond_c
    return-object v0

    :cond_d
    :try_start_d
    const-string v2, "HEAD"

    .line 806
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_1e

    .line 807
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_25

    goto :goto_1f

    :cond_1e
    move-object v2, v0

    :goto_1f
    if-eqz v1, :cond_24

    .line 808
    :try_start_21
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_24
    return-object v2

    :catchall_25
    move-exception v0

    if-eqz v1, :cond_2b

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_2b
    throw v0
    :try_end_2c
    .catchall {:try_start_21 .. :try_end_2c} :catchall_2c

    :catchall_2c
    move-exception v1

    if-eqz v0, :cond_35

    if-eq v0, v1, :cond_36

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_36

    :cond_35
    move-object v0, v1

    :cond_36
    :goto_36
    throw v0
.end method

.method public getModuleName()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 664
    invoke-direct {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->lazyLoadModulesConfig()V

    .line 665
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->path:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getModulesIgnore()Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 756
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repoConfig:Lorg/eclipse/jgit/lib/StoredConfig;

    .line 757
    invoke-static {}, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->values()[Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    move-result-object v1

    const-string v2, "submodule"

    .line 758
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModuleName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ignore"

    const/4 v5, 0x0

    .line 756
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/StoredConfig;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-eqz v0, :cond_18

    return-object v0

    .line 763
    :cond_18
    invoke-direct {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->lazyLoadModulesConfig()V

    .line 764
    iget-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    invoke-static {}, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->values()[Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    move-result-object v2

    const-string v3, "submodule"

    .line 765
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModuleName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ignore"

    .line 766
    sget-object v6, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->NONE:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    .line 764
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/lib/Config;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    return-object v0
.end method

.method public getModulesPath()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 686
    invoke-direct {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->lazyLoadModulesConfig()V

    .line 687
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    .line 688
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModuleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "path"

    const-string v3, "submodule"

    .line 687
    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getModulesUpdate()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 740
    invoke-direct {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->lazyLoadModulesConfig()V

    .line 741
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    .line 742
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModuleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "update"

    const-string v3, "submodule"

    .line 741
    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getModulesUrl()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 713
    invoke-direct {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->lazyLoadModulesConfig()V

    .line 714
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    .line 715
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModuleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "url"

    const-string v3, "submodule"

    .line 714
    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3

    .line 674
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 635
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getRemoteUrl()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 822
    invoke-virtual {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModulesUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 823
    iget-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v1, v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getSubmoduleRemoteUrl(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return-object v0
.end method

.method public getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 776
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->path:Ljava/lang/String;

    .line 777
    iget-object v2, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v2

    invoke-direct {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getBuilder()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object v3

    .line 776
    invoke-static {v0, v1, v2, v3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getSubmoduleRepository(Ljava/io/File;Ljava/lang/String;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    return-object v0
.end method

.method public loadModulesConfig()Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 453
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->rootTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const-string v1, ".gitmodules"

    if-nez v0, :cond_25

    .line 454
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 456
    new-instance v1, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    .line 457
    iget-object v2, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v2

    .line 456
    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    .line 458
    invoke-virtual {v1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->load()V

    .line 459
    iput-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    .line 460
    invoke-direct {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->loadPathNames()V

    goto :goto_5f

    :cond_25
    const/4 v0, 0x0

    .line 462
    :try_start_26
    new-instance v2, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_2d
    .catchall {:try_start_26 .. :try_end_2d} :catchall_98

    .line 463
    :try_start_2d
    iget-object v3, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->rootTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    const/4 v3, 0x0

    move v4, v3

    .line 468
    :goto_34
    iget-object v5, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->rootTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-virtual {v5}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->first()Z

    move-result v5
    :try_end_3a
    .catchall {:try_start_2d .. :try_end_3a} :catchall_93

    if-eqz v5, :cond_8a

    .line 473
    :try_start_3c
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 474
    invoke-static {v1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v1

    .line 475
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 476
    :cond_46
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v5

    if-nez v5, :cond_60

    .line 484
    new-instance v1, Lorg/eclipse/jgit/lib/Config;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/Config;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    .line 485
    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->pathToName:Ljava/util/Map;
    :try_end_55
    .catchall {:try_start_3c .. :try_end_55} :catchall_81

    if-lez v4, :cond_5c

    .line 488
    :try_start_57
    iget-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->rootTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V
    :try_end_5c
    .catchall {:try_start_57 .. :try_end_5c} :catchall_93

    .line 490
    :cond_5c
    :try_start_5c
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_98

    :goto_5f
    return-object p0

    .line 477
    :cond_60
    :try_start_60
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->isDone(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z

    move-result v5

    if-eqz v5, :cond_46

    .line 478
    new-instance v1, Lorg/eclipse/jgit/lib/BlobBasedConfig;

    iget-object v5, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    .line 479
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-direct {v1, v0, v5, v3}, Lorg/eclipse/jgit/lib/BlobBasedConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 478
    iput-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    .line 480
    invoke-direct {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->loadPathNames()V
    :try_end_76
    .catchall {:try_start_60 .. :try_end_76} :catchall_81

    if-lez v4, :cond_7d

    .line 488
    :try_start_78
    iget-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->rootTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V
    :try_end_7d
    .catchall {:try_start_78 .. :try_end_7d} :catchall_93

    .line 490
    :cond_7d
    :try_start_7d
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_80
    .catchall {:try_start_7d .. :try_end_80} :catchall_98

    return-object p0

    :catchall_81
    move-exception v0

    if-lez v4, :cond_89

    .line 488
    :try_start_84
    iget-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->rootTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V

    .line 489
    :cond_89
    throw v0

    .line 469
    :cond_8a
    iget-object v5, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->rootTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->back(I)V
    :try_end_90
    .catchall {:try_start_84 .. :try_end_90} :catchall_93

    add-int/lit8 v4, v4, 0x1

    goto :goto_34

    :catchall_93
    move-exception v0

    .line 490
    :try_start_94
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v0
    :try_end_98
    .catchall {:try_start_94 .. :try_end_98} :catchall_98

    :catchall_98
    move-exception v1

    if-eqz v0, :cond_a1

    if-eq v0, v1, :cond_a2

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_a2

    :cond_a1
    move-object v0, v1

    :cond_a2
    :goto_a2
    throw v0
.end method

.method public next()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 619
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    const/4 v0, 0x0

    .line 625
    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->path:Ljava/lang/String;

    return v1

    .line 620
    :cond_d
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v2, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    if-eq v0, v1, :cond_18

    goto :goto_0

    .line 622
    :cond_18
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->path:Ljava/lang/String;

    const/4 v0, 0x1

    return v0
.end method

.method public reset()Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 2

    .line 593
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->repoConfig:Lorg/eclipse/jgit/lib/StoredConfig;

    const/4 v0, 0x0

    .line 594
    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    .line 595
    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->pathToName:Ljava/util/Map;

    .line 596
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset()V

    return-object p0
.end method

.method public setBuilderFactory(Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;)V
    .registers 2

    .line 647
    iput-object p1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->factory:Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;

    return-void
.end method

.method public setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 3

    .line 551
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    return-object p0
.end method

.method public setModulesConfig(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 2

    .line 391
    iput-object p1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    .line 392
    invoke-direct {p0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->loadPathNames()V

    return-object p0
.end method

.method public setRootTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 431
    new-instance v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>()V

    .line 432
    iget-object v1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 433
    iput-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->rootTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 p1, 0x0

    .line 434
    iput-object p1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    .line 435
    iput-object p1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->pathToName:Ljava/util/Map;

    return-object p0
.end method

.method public setRootTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 2

    .line 410
    iput-object p1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->rootTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 p1, 0x0

    .line 411
    iput-object p1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->modulesConfig:Lorg/eclipse/jgit/lib/Config;

    .line 412
    iput-object p1, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->pathToName:Ljava/util/Map;

    return-object p0
.end method

.method public setTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 583
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    return-object p0
.end method

.method public setTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 566
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    return-object p0
.end method

###### Class org.eclipse.jgit.submodule.SubmoduleWalk.IgnoreSubmoduleMode (org.eclipse.jgit.submodule.SubmoduleWalk$IgnoreSubmoduleMode)
.class public final enum Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;
.super Ljava/lang/Enum;
.source "SubmoduleWalk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/submodule/SubmoduleWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "IgnoreSubmoduleMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ALL:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

.field public static final enum DIRTY:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

.field public static final enum NONE:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

.field public static final enum UNTRACKED:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 58
    new-instance v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    const-string v1, "ALL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;-><init>(Ljava/lang/String;I)V

    .line 61
    sput-object v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ALL:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    .line 63
    new-instance v1, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    const-string v3, "DIRTY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;-><init>(Ljava/lang/String;I)V

    .line 66
    sput-object v1, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->DIRTY:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    .line 68
    new-instance v3, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    const-string v5, "UNTRACKED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;-><init>(Ljava/lang/String;I)V

    .line 71
    sput-object v3, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->UNTRACKED:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    .line 73
    new-instance v5, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    const-string v7, "NONE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;-><init>(Ljava/lang/String;I)V

    .line 76
    sput-object v5, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->NONE:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 57
    sput-object v7, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ENUM$VALUES:[Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 57
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ENUM$VALUES:[Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
