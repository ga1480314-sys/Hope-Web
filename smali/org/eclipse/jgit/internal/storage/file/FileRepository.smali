###### Class org.eclipse.jgit.internal.storage.file.FileRepository (org.eclipse.jgit.internal.storage.file.FileRepository)
.class public Lorg/eclipse/jgit/internal/storage/file/FileRepository;
.super Lorg/eclipse/jgit/lib/Repository;
.source "FileRepository.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;
    }
.end annotation


# static fields
.field private static final LOG:Lorg/slf4j/Logger;

.field private static final UNNAMED:Ljava/lang/String; = "Unnamed repository; edit this file to name it for gitweb."


# instance fields
.field private final objectDatabase:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

.field private refs:Lorg/eclipse/jgit/lib/RefDatabase;

.field private final repoConfig:Lorg/eclipse/jgit/storage/file/FileBasedConfig;

.field private snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

.field private final snapshotLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 98
    const-class v0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 97
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    new-instance v0, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;-><init>()V

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;

    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;->setup()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;-><init>(Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;-><init>(Ljava/io/File;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/Repository;-><init>(Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;)V

    .line 105
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->snapshotLock:Ljava/lang/Object;

    .line 161
    :try_start_a
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getUserConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0
    :try_end_12
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_a .. :try_end_12} :catch_cc

    .line 166
    new-instance v2, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    .line 167
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v3

    const-string v4, "config"

    .line 166
    invoke-virtual {v1, v3, v4}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 168
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v3

    invoke-direct {v2, v0, v1, v3}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    .line 166
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->repoConfig:Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    .line 169
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->loadRepoConfig()V

    .line 171
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->addChangeListener(Lorg/eclipse/jgit/events/ConfigChangedListener;)Lorg/eclipse/jgit/events/ListenerHandle;

    .line 173
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v3

    const-string v4, "core"

    const/4 v5, 0x0

    const-string v6, "repositoryformatversion"

    const-wide/16 v7, 0x0

    invoke-virtual/range {v3 .. v8}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getLong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v7

    const/4 v0, 0x0

    const-string v1, "refStorage"

    const-string v3, "extensions"

    .line 177
    invoke-virtual {v2, v3, v0, v1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide/16 v3, 0x1

    cmp-long v9, v7, v3

    if-ltz v9, :cond_72

    if-eqz v0, :cond_72

    const-string v1, "reftable"

    .line 181
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_66

    .line 183
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    goto :goto_79

    .line 185
    :cond_66
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unknownRepositoryFormat:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 188
    :cond_72
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    .line 191
    :goto_79
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    .line 192
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getObjectDirectory()Ljava/io/File;

    move-result-object v3

    .line 193
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getAlternateObjectDirectories()[Ljava/io/File;

    move-result-object v4

    .line 194
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v5

    .line 195
    new-instance v6, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object p1

    const-string v1, "shallow"

    invoke-direct {v6, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;[Ljava/io/File;Lorg/eclipse/jgit/util/FS;Ljava/io/File;)V

    .line 191
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->objectDatabase:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    .line 197
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->exists()Z

    move-result p1

    if-eqz p1, :cond_bb

    if-gtz v9, :cond_a1

    goto :goto_bb

    .line 199
    :cond_a1
    new-instance p1, Ljava/io/IOException;

    .line 200
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unknownRepositoryFormat2:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 201
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    .line 199
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 204
    :cond_bb
    :goto_bb
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->isBare()Z

    move-result p1

    if-nez p1, :cond_cb

    .line 205
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getIndexFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    :cond_cb
    return-void

    :catch_cc
    move-exception p1

    .line 163
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p1}, Lorg/eclipse/jgit/errors/ConfigInvalidException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 164
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/errors/ConfigInvalidException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private descriptionFile()Ljava/io/File;
    .registers 4

    .line 411
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "description"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private detectIndexChanges()V
    .registers 4

    .line 484
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->isBare()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 488
    :cond_7
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getIndexFile()Ljava/io/File;

    move-result-object v0

    .line 489
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->snapshotLock:Ljava/lang/Object;

    monitor-enter v1

    .line 490
    :try_start_e
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    if-nez v2, :cond_1a

    .line 491
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 492
    monitor-exit v1

    return-void

    .line 494
    :cond_1a
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 495
    monitor-exit v1

    return-void

    .line 489
    :cond_22
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_e .. :try_end_23} :catchall_28

    const/4 v0, 0x0

    .line 498
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->notifyIndexChanged(Z)V

    return-void

    :catchall_28
    move-exception v0

    .line 489
    :try_start_29
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    throw v0
.end method

.method private getAdditionalHaves(Ljava/util/Set;)Ljava/util/Set;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;",
            ">;)",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 443
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 444
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->objectDatabase:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->addMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    .line 445
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->objectDatabase:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_13
    if-lt v3, v2, :cond_16

    return-object v0

    :cond_16
    aget-object v4, v1, v3

    .line 446
    instance-of v5, v4, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateRepository;

    if-eqz v5, :cond_65

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_65

    .line 449
    check-cast v4, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateRepository;

    iget-object v4, v4, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateRepository;->repository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    .line 450
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getAllRefs()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_36
    :goto_36
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_44

    .line 456
    invoke-direct {v4, p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getAdditionalHaves(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    goto :goto_65

    .line 450
    :cond_44
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/Ref;

    .line 451
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    if-eqz v7, :cond_57

    .line 452
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 453
    :cond_57
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    if-eqz v7, :cond_36

    .line 454
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_36

    :cond_65
    :goto_65
    add-int/lit8 v3, v3, 0x1

    goto :goto_13
.end method

.method private loadRepoConfig()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->repoConfig:Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->load()V
    :try_end_5
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    .line 213
    new-instance v1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unknownRepositoryFormat:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private shouldAutoDetach()Z
    .registers 5

    .line 587
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v0

    const-string v1, "autoDetach"

    const/4 v2, 0x1

    const-string v3, "gc"

    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public autoGC(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 4

    .line 594
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/GC;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/GC;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    .line 595
    new-instance v1, Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/GC;->setPackConfig(Lorg/eclipse/jgit/storage/pack/PackConfig;)V

    .line 596
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/GC;

    const/4 p1, 0x1

    .line 597
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->setAuto(Z)V

    .line 598
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->shouldAutoDetach()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->setBackground(Z)V

    .line 600
    :try_start_1b
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/GC;->gc()Ljava/util/Collection;
    :try_end_1e
    .catch Ljava/text/ParseException; {:try_start_1b .. :try_end_1e} :catch_21
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p1

    goto :goto_22

    :catch_21
    move-exception p1

    .line 602
    :goto_22
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->gcFailed:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public convertRefStorage(Ljava/lang/String;ZZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "reftable"

    .line 808
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 809
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    instance-of p1, p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    if-eqz p1, :cond_23

    .line 810
    invoke-virtual {p0, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->convertToReftable(ZZ)V

    goto :goto_23

    :cond_12
    const-string v0, "refdir"

    .line 812
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 813
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    instance-of p1, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    if-eqz p1, :cond_23

    .line 814
    invoke-virtual {p0, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->convertToPackedRefs(ZZ)V

    :cond_23
    :goto_23
    return-void

    .line 817
    :cond_24
    new-instance p2, Ljava/io/IOException;

    .line 818
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->unknownRefStorageFormat:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 817
    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method convertToPackedRefs(ZZ)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 622
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v0

    .line 623
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "packed-refs"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 624
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_1a6

    .line 629
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v2

    const-string v5, "refs"

    invoke-direct {v1, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 630
    new-instance v2, Ljava/io/File;

    const-string v5, "heads"

    invoke-direct {v2, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 631
    new-instance v5, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v6

    const-string v7, "HEAD"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 632
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    check-cast v6, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    .line 636
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 639
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 641
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 645
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    .line 646
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    .line 647
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefDatabase;->create()V

    .line 649
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newLogWriter(Z)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    move-result-object v2

    .line 650
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 651
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefDatabase;->newBatchUpdate()Lorg/eclipse/jgit/lib/BatchRefUpdate;

    move-result-object v7

    .line 652
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_60
    :goto_60
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_157

    const/4 p1, 0x0

    .line 670
    :try_start_67
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_6c
    .catchall {:try_start_67 .. :try_end_6c} :catchall_14c

    .line 671
    :try_start_6c
    sget-object v1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    invoke-virtual {v7, v0, v1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_71
    .catchall {:try_start_6c .. :try_end_71} :catchall_147

    .line 672
    :try_start_71
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_14c

    .line 674
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 675
    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->getCommands()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_81
    :goto_81
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_115

    .line 681
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_f7

    .line 687
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_92
    :goto_92
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b9

    if-nez p2, :cond_aa

    .line 699
    new-instance p2, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "reftable"

    invoke-direct {p2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v0, 0x9

    .line 700
    invoke-static {p2, v0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 703
    :cond_aa
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->repoConfig:Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    const-string v0, "extensions"

    const-string v1, "refStorage"

    invoke-virtual {p2, v0, p1, v1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->unset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 705
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->repoConfig:Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->save()V

    return-void

    .line 687
    :cond_b9
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    .line 688
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v3}, Lorg/eclipse/jgit/lib/RefDatabase;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v5

    .line 689
    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    .line 690
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v5

    .line 691
    sget-object v6, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-eq v5, v6, :cond_92

    .line 692
    sget-object v6, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-ne v5, v6, :cond_e1

    goto :goto_92

    .line 693
    :cond_e1
    new-instance p1, Ljava/io/IOException;

    new-array p2, v2, [Ljava/lang/Object;

    .line 694
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, v3

    aput-object v5, p2, v4

    const-string v0, "ref %s: %s"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 693
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 682
    :cond_f7
    new-instance p1, Ljava/io/IOException;

    new-array p2, v2, [Ljava/lang/Object;

    .line 683
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->failedToConvert:Ljava/lang/String;

    aput-object v1, p2, v3

    const-string v1, ", "

    .line 684
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/StringUtils;->join(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, v4

    const-string v0, "%s: %s"

    .line 682
    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 675
    :cond_115
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 676
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v6

    sget-object v7, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eq v6, v7, :cond_81

    .line 677
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_81

    :catchall_147
    move-exception p1

    .line 672
    :try_start_148
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw p1
    :try_end_14c
    .catchall {:try_start_148 .. :try_end_14c} :catchall_14c

    :catchall_14c
    move-exception p2

    if-eqz p1, :cond_155

    if-eq p1, p2, :cond_156

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_156

    :cond_155
    move-object p1, p2

    :cond_156
    :goto_156
    throw p1

    .line 652
    :cond_157
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 653
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v8

    if-eqz v8, :cond_167

    .line 654
    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17b

    .line 656
    :cond_167
    new-instance v8, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    .line 657
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v8, v9, v10, v11}, Lorg/eclipse/jgit/transport/ReceiveCommand;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    .line 656
    invoke-virtual {v7, v8}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->addCommand(Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    :goto_17b
    if-eqz p1, :cond_60

    .line 661
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;

    move-result-object v8

    .line 662
    invoke-interface {v8}, Lorg/eclipse/jgit/lib/ReflogReader;->getReverseEntries()Ljava/util/List;

    move-result-object v8

    .line 663
    invoke-static {v8}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 664
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_190
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_198

    goto/16 :goto_60

    :cond_198
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/lib/ReflogEntry;

    .line 665
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10, v9}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->log(Ljava/lang/String;Lorg/eclipse/jgit/lib/ReflogEntry;)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    goto :goto_190

    .line 625
    :cond_1a6
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->fileAlreadyExists:Ljava/lang/String;

    new-array v0, v4, [Ljava/lang/Object;

    .line 626
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    .line 625
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method convertToReftable(ZZ)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 728
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "reftable"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 729
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v3

    const-string v4, "HEAD"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 730
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->hasFiles(Ljava/nio/file/Path;)Z

    move-result v0

    if-nez v0, :cond_27

    goto :goto_33

    .line 731
    :cond_27
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->reftableDirExists:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 735
    :cond_33
    :goto_33
    invoke-static {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->convertFrom(Lorg/eclipse/jgit/internal/storage/file/FileRepository;Z)Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    .line 737
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v0

    const-string v3, "refs"

    invoke-direct {p1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 740
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v3

    const-string v5, "packed-refs"

    invoke-direct {v0, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 741
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v5

    const-string v6, "logs"

    invoke-direct {v3, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 743
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/RefDatabase;->getAdditionalRefs()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    .line 744
    new-instance v6, Lorg/eclipse/jgit/internal/storage/file/FileRepository$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lorg/eclipse/jgit/internal/storage/file/FileRepository$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v5

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 745
    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_eb

    .line 747
    new-instance p2, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v4

    const-string v6, "refs.old"

    invoke-direct {p2, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;)V

    .line 748
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_9d

    .line 749
    new-instance p2, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v4

    const-string v6, "packed-refs.old"

    .line 750
    invoke-direct {p2, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 749
    invoke-static {v0, p2}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;)V

    .line 752
    :cond_9d
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_b1

    .line 754
    new-instance p2, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v0

    const-string v4, "logs.old"

    invoke-direct {p2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 753
    invoke-static {v3, p2}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;)V

    .line 756
    :cond_b1
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_b5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_bc

    goto :goto_103

    :cond_bc
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 757
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 758
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ".old"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v5, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 757
    invoke-static {v3, v4}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;)V

    goto :goto_b5

    :cond_eb
    const/4 p2, 0x4

    .line 761
    invoke-static {v0, p2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 762
    invoke-static {v1, p2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    const/4 p2, 0x5

    .line 763
    invoke-static {v3, p2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 765
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 767
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_fd
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_15a

    :goto_103
    const/4 p2, 0x1

    .line 772
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;Z)V

    const/4 p2, 0x0

    .line 776
    :try_start_108
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_10d
    .catchall {:try_start_108 .. :try_end_10d} :catchall_150

    :try_start_10d
    const-string v1, "ref: refs/heads/.invalid"

    .line 777
    invoke-static {v1}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_116
    .catchall {:try_start_10d .. :try_end_116} :catchall_14a

    .line 778
    :try_start_116
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_119
    .catchall {:try_start_116 .. :try_end_119} :catchall_150

    .line 782
    new-instance v0, Ljava/io/File;

    const-string v1, "heads"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->createNewFile(Ljava/io/File;)V

    .line 784
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->repoConfig:Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    const-string v0, "extensions"

    const-string v1, "refStorage"

    invoke-virtual {p1, v0, p2, v1, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->repoConfig:Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    const-string v4, "core"

    const/4 v5, 0x0

    const-string v6, "repositoryformatversion"

    const-wide/16 v7, 0x1

    invoke-virtual/range {v3 .. v8}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setLong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 789
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->repoConfig:Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->save()V

    .line 790
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefDatabase;->close()V

    .line 791
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    return-void

    :catchall_14a
    move-exception p1

    move-object p2, p1

    .line 778
    :try_start_14c
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    throw p2
    :try_end_150
    .catchall {:try_start_14c .. :try_end_150} :catchall_150

    :catchall_150
    move-exception p1

    if-eqz p2, :cond_159

    if-eq p2, p1, :cond_158

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_158
    move-object p1, p2

    :cond_159
    throw p1

    .line 767
    :cond_15a
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 768
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    goto :goto_fd
.end method

.method public create(Z)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 225
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v0

    .line 226
    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_18d

    .line 230
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v1

    invoke-static {v1, v3}, Lorg/eclipse/jgit/util/FileUtils;->mkdirs(Ljava/io/File;Z)V

    .line 231
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v1

    const-string v4, "hidedotfiles"

    .line 234
    sget-object v5, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;->DOTGITONLY:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    const-string v6, "core"

    const/4 v7, 0x0

    .line 231
    invoke-virtual {v1, v6, v7, v4, v5}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    .line 235
    sget-object v4, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    if-eq v1, v4, :cond_4d

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->isBare()Z

    move-result v1

    if-nez v1, :cond_4d

    .line 236
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v4, "."

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 237
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v1, v4, v3}, Lorg/eclipse/jgit/util/FS;->setHidden(Ljava/io/File;Z)V

    .line 238
    :cond_4d
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefDatabase;->create()V

    .line 239
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->objectDatabase:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->create()V

    .line 241
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v4

    const-string v5, "branches"

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    .line 242
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v4

    const-string v5, "hooks"

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    const-string v1, "HEAD"

    .line 244
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v1

    .line 245
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->disableRefLog()V

    .line 246
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "refs/heads/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getInitialBranch()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 249
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/FS;->supportsExecute()Z

    move-result v1

    if-eqz v1, :cond_cf

    const-string v1, "execute"

    .line 250
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v4

    const-string v5, "try"

    invoke-static {v5, v1, v4}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 252
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v4

    invoke-virtual {v4, v1, v3}, Lorg/eclipse/jgit/util/FS;->setExecute(Ljava/io/File;Z)Z

    .line 253
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v4

    invoke-virtual {v4, v1}, Lorg/eclipse/jgit/util/FS;->canExecute(Ljava/io/File;)Z

    move-result v4

    .line 255
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Lorg/eclipse/jgit/util/FS;->setExecute(Ljava/io/File;Z)Z

    .line 256
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v5

    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/util/FS;->canExecute(Ljava/io/File;)Z

    move-result v5

    .line 257
    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    if-eqz v4, :cond_cf

    if-nez v5, :cond_cf

    move v1, v3

    goto :goto_d0

    :cond_cf
    move v1, v2

    .line 264
    :goto_d0
    sget-object v4, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    .line 265
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/util/FS;->supportsSymlinks()Z

    move-result v5

    if-eqz v5, :cond_f4

    .line 266
    new-instance v5, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v8

    const-string v9, "tmplink"

    invoke-direct {v5, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 268
    :try_start_e7
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v8

    const-string v9, "target"

    invoke-virtual {v8, v5, v9}, Lorg/eclipse/jgit/util/FS;->createSymLink(Ljava/io/File;Ljava/lang/String;)V
    :try_end_f0
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_f0} :catch_f4

    .line 270
    :try_start_f0
    invoke-static {v5}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V
    :try_end_f3
    .catch Ljava/io/IOException; {:try_start_f0 .. :try_end_f3} :catch_f3

    :catch_f3
    move-object v4, v7

    :catch_f4
    :cond_f4
    if-eqz v4, :cond_105

    .line 277
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;->name()Ljava/lang/String;

    move-result-object v4

    .line 278
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "symlinks"

    .line 276
    invoke-virtual {v0, v6, v7, v5, v4}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_105
    const-string v4, "repositoryformatversion"

    .line 279
    invoke-virtual {v0, v6, v7, v4, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "filemode"

    .line 281
    invoke-virtual {v0, v6, v7, v2, v1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    if-eqz p1, :cond_116

    const-string v1, "bare"

    .line 284
    invoke-virtual {v0, v6, v7, v1, v3}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_116
    xor-int/lit8 v1, p1, 0x1

    const-string v2, "logallrefupdates"

    .line 286
    invoke-virtual {v0, v6, v7, v2, v1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 288
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/SystemReader;->isMacOS()Z

    move-result v1

    if-eqz v1, :cond_12c

    const-string v1, "precomposeunicode"

    .line 290
    invoke-virtual {v0, v6, v7, v1, v3}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_12c
    if-nez p1, :cond_189

    .line 293
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getWorkTree()Ljava/io/File;

    move-result-object p1

    .line 294
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_189

    .line 296
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getWorkTree()Ljava/io/File;

    move-result-object v1

    .line 297
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "worktree"

    .line 295
    invoke-virtual {v0, v6, v7, v2, v1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    new-instance v2, Ljava/io/File;

    const-string v3, ".git"

    .line 299
    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 298
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 301
    :try_start_159
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result p1

    if-eqz p1, :cond_180

    .line 302
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "gitdir: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 303
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 302
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write([B)V

    .line 304
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z
    :try_end_180
    .catchall {:try_start_159 .. :try_end_180} :catchall_184

    .line 307
    :cond_180
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    goto :goto_189

    :catchall_184
    move-exception p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 308
    throw p1

    .line 311
    :cond_189
    :goto_189
    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->save()V

    return-void

    .line 227
    :cond_18d
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 228
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryAlreadyExists:Ljava/lang/String;

    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v3

    aput-object v3, v1, v2

    .line 227
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createAttributesNodeProvider()Lorg/eclipse/jgit/attributes/AttributesNodeProvider;
    .registers 2

    .line 531
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public getAdditionalHaves()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 426
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getAdditionalHaves(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getConfig()Lorg/eclipse/jgit/lib/StoredConfig;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v0

    return-object v0
.end method

.method public getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;
    .registers 3

    .line 349
    :try_start_0
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getUserConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    .line 350
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->repoConfig:Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->isOutdated()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 351
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->loadRepoConfig()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_12} :catch_17
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_0 .. :try_end_12} :catch_15

    .line 356
    :cond_12
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->repoConfig:Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    return-object v0

    :catch_15
    move-exception v0

    goto :goto_18

    :catch_17
    move-exception v0

    .line 354
    :goto_18
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getGitwebDescription()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 365
    :try_start_1
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->descriptionFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object v1
    :try_end_d
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_d} :catch_23

    if-eqz v1, :cond_22

    .line 370
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 371
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_21

    const-string v2, "Unnamed repository; edit this file to name it for gitweb."

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    :cond_21
    return-object v0

    :cond_22
    return-object v1

    :catch_23
    return-object v0
.end method

.method public getIdentifier()Ljava/lang/String;
    .registers 2

    .line 338
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 340
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 342
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;
    .registers 2

    .line 326
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->objectDatabase:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    return-object v0
.end method

.method public bridge synthetic getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v0

    return-object v0
.end method

.method public getObjectsDirectory()Ljava/io/File;
    .registers 2

    .line 320
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->objectDatabase:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getDirectory()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;
    .registers 2

    .line 332
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    return-object v0
.end method

.method public getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 513
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->refs:Lorg/eclipse/jgit/lib/RefDatabase;

    instance-of v1, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    if-eqz v1, :cond_d

    .line 516
    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;

    move-result-object p1

    return-object p1

    .line 521
    :cond_d
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    if-nez p1, :cond_15

    const/4 p1, 0x0

    return-object p1

    .line 525
    :cond_15
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/ReflogReaderImpl;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/internal/storage/file/ReflogReaderImpl;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)V

    return-object v0
.end method

.method public notifyIndexChanged(Z)V
    .registers 4

    .line 504
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->snapshotLock:Ljava/lang/Object;

    monitor-enter v0

    .line 505
    :try_start_3
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getIndexFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 504
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_17

    .line 507
    new-instance v0, Lorg/eclipse/jgit/events/IndexChangedEvent;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/events/IndexChangedEvent;-><init>(Z)V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    return-void

    :catchall_17
    move-exception p1

    .line 504
    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1
.end method

.method public openPack(Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 472
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->objectDatabase:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openPack(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    return-void
.end method

.method public scanForRepoChanges()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 478
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    .line 479
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->detectIndexChanges()V

    return-void
.end method

.method public setGitwebDescription(Ljava/lang/String;)V
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 382
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getGitwebDescription()Ljava/lang/String;

    move-result-object v0

    .line 383
    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 387
    :cond_b
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->descriptionFile()Ljava/io/File;

    move-result-object v0

    .line 388
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 389
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v2

    if-eqz v2, :cond_4f

    if-eqz p1, :cond_3a

    .line 396
    :try_start_1c
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 397
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3c

    .line 398
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3c

    :cond_3a
    const-string p1, ""

    .line 403
    :cond_3c
    :goto_3c
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write([B)V

    .line 404
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z
    :try_end_46
    .catchall {:try_start_1c .. :try_end_46} :catchall_4a

    .line 406
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return-void

    :catchall_4a
    move-exception p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 407
    throw p1

    .line 390
    :cond_4f
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->lockError:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 391
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    .line 390
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileRepository.AttributesNodeProviderImpl (org.eclipse.jgit.internal.storage.file.FileRepository$AttributesNodeProviderImpl)
.class Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;
.super Ljava/lang/Object;
.source "FileRepository.java"

# interfaces
.implements Lorg/eclipse/jgit/attributes/AttributesNodeProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/FileRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AttributesNodeProviderImpl"
.end annotation


# instance fields
.field private globalAttributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

.field private infoAttributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 554
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 555
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/InfoAttributesNode;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/InfoAttributesNode;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;->infoAttributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    .line 556
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/GlobalAttributesNode;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/GlobalAttributesNode;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;->globalAttributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    return-void
.end method

.method static loadRulesFromFile(Lorg/eclipse/jgit/attributes/AttributesNode;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 577
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x0

    .line 578
    :try_start_7
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_18

    .line 579
    :try_start_c
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/attributes/AttributesNode;->parse(Ljava/io/InputStream;)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_13

    .line 580
    :try_start_f
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    goto :goto_22

    :catchall_13
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    throw v0
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_18

    :catchall_18
    move-exception p0

    if-eqz v0, :cond_21

    if-eq v0, p0, :cond_20

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_20
    move-object p0, v0

    :cond_21
    throw p0

    :cond_22
    :goto_22
    return-void
.end method


# virtual methods
.method public getGlobalAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 569
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;->globalAttributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    instance-of v1, v0, Lorg/eclipse/jgit/internal/storage/file/GlobalAttributesNode;

    if-eqz v1, :cond_e

    .line 570
    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/GlobalAttributesNode;

    .line 571
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/GlobalAttributesNode;->load()Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v0

    .line 570
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;->globalAttributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    .line 572
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;->globalAttributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    return-object v0
.end method

.method public getInfoAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 561
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;->infoAttributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    instance-of v1, v0, Lorg/eclipse/jgit/internal/storage/file/InfoAttributesNode;

    if-eqz v1, :cond_e

    .line 562
    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/InfoAttributesNode;

    .line 563
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/InfoAttributesNode;->load()Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v0

    .line 562
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;->infoAttributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    .line 564
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;->infoAttributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileRepository$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.file.FileRepository$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileRepository$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/events/ConfigChangedListener;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/FileRepository;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    return-void
.end method


# virtual methods
.method public final onConfigChanged(Lorg/eclipse/jgit/events/ConfigChangedEvent;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileRepository$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    return-void
.end method
