###### Class org.eclipse.jgit.internal.storage.dfs.DfsFsck (org.eclipse.jgit.internal.storage.dfs.DfsFsck)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;
.super Ljava/lang/Object;
.source "DfsFsck.java"


# instance fields
.field private connectivityOnly:Z

.field private objChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

.field private final objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

.field private final repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    .line 58
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    .line 59
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    return-void
.end method

.method private checkConnectivity(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/internal/fsck/FsckError;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->countingObjects:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    const/4 v0, 0x0

    .line 147
    :try_start_b
    new-instance v1, Lorg/eclipse/jgit/revwalk/ObjectWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_8b

    .line 148
    :try_start_12
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_85

    if-nez v3, :cond_3d

    .line 169
    :try_start_26
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->checkConnectivity()V
    :try_end_29
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_26 .. :try_end_29} :catch_2a
    .catchall {:try_start_26 .. :try_end_29} :catchall_85

    goto :goto_36

    :catch_2a
    move-exception v2

    .line 171
    :try_start_2b
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/fsck/FsckError;->getMissingObjects()Ljava/util/Set;

    move-result-object p2

    invoke-virtual {v2}, Lorg/eclipse/jgit/errors/MissingObjectException;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_36
    .catchall {:try_start_2b .. :try_end_36} :catchall_85

    .line 173
    :goto_36
    :try_start_36
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_8b

    .line 174
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    .line 148
    :cond_3d
    :try_start_3d
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/Ref;

    .line 149
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4
    :try_end_47
    .catchall {:try_start_3d .. :try_end_47} :catchall_85

    if-nez v4, :cond_4a

    goto :goto_20

    .line 156
    :cond_4a
    :try_start_4a
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v4

    .line 157
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v5

    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "refs/heads/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_74

    .line 158
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_74

    .line 160
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/fsck/FsckError;->getNonCommitHeads()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 162
    :cond_74
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_77
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_4a .. :try_end_77} :catch_78
    .catchall {:try_start_4a .. :try_end_77} :catchall_85

    goto :goto_20

    :catch_78
    move-exception v3

    .line 164
    :try_start_79
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/fsck/FsckError;->getMissingObjects()Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v3}, Lorg/eclipse/jgit/errors/MissingObjectException;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_84
    .catchall {:try_start_79 .. :try_end_84} :catchall_85

    goto :goto_20

    :catchall_85
    move-exception p1

    move-object v0, p1

    .line 173
    :try_start_87
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V

    throw v0
    :try_end_8b
    .catchall {:try_start_87 .. :try_end_8b} :catchall_8b

    :catchall_8b
    move-exception p1

    if-eqz v0, :cond_94

    if-eq v0, p1, :cond_93

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    move-object p1, v0

    :cond_94
    throw p1
.end method

.method private checkGitModules(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/internal/fsck/FsckError;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->validatingGitModules:Ljava/lang/String;

    .line 125
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->getGitsubmodules()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 124
    invoke-interface {p1, v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->getGitsubmodules()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_27

    .line 141
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    .line 126
    :cond_27
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/GitmoduleEntry;

    .line 127
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/GitmoduleEntry;->getBlobId()Lorg/eclipse/jgit/lib/AnyObjectId;

    move-result-object v1

    .line 128
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    const/4 v3, 0x3

    invoke-virtual {v2, v1, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v2

    .line 132
    :try_start_38
    new-instance v4, Ljava/lang/String;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectLoader;->getBytes()[B

    move-result-object v2

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 131
    invoke-static {v4}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator;->assertValidGitModulesFile(Ljava/lang/String;)V
    :try_end_46
    .catch Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException; {:try_start_38 .. :try_end_46} :catch_47

    goto :goto_5c

    :catch_47
    move-exception v2

    .line 134
    new-instance v4, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;

    .line 135
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 136
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;->getFsckMessageId()Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    move-result-object v2

    .line 134
    invoke-direct {v4, v1, v3, v2}, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;-><init>(Lorg/eclipse/jgit/lib/ObjectId;ILorg/eclipse/jgit/lib/ObjectChecker$ErrorType;)V

    .line 137
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/fsck/FsckError;->getCorruptObjects()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_5c
    const/4 v1, 0x1

    .line 139
    invoke-interface {p1, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_1d
.end method

.method private checkPacks(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/internal/fsck/FsckError;)V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    move-object v7, p0

    const/4 v8, 0x0

    .line 88
    :try_start_2
    iget-object v0, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object v9
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_8d

    .line 89
    :try_start_8
    iget-object v0, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPacks()[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    move-result-object v10

    array-length v11, v10
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_85

    const/4 v0, 0x0

    move v12, v0

    :goto_11
    if-lt v12, v11, :cond_1c

    if-eqz v9, :cond_18

    .line 105
    :try_start_15
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_8d

    .line 107
    :cond_18
    invoke-direct/range {p0 .. p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->checkGitModules(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/internal/fsck/FsckError;)V

    return-void

    .line 89
    :cond_1c
    :try_start_1c
    aget-object v13, v10, v12

    .line 90
    invoke-virtual {v13}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v0

    .line 91
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v1

    .line 92
    sget-object v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_85

    if-ne v1, v2, :cond_2b

    goto :goto_82

    .line 95
    :cond_2b
    :try_start_2b
    iget-object v1, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1, v0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->openFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v14
    :try_end_33
    .catchall {:try_start_2b .. :try_end_33} :catchall_4e

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v4, v9

    move-object v5, v13

    move-object v6, v14

    .line 96
    :try_start_3b
    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->verifyPack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/internal/fsck/FsckError;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_44

    if-eqz v14, :cond_82

    .line 97
    :try_start_40
    invoke-interface {v14}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_4e

    goto :goto_82

    :catchall_44
    move-exception v0

    move-object v1, v0

    if-eqz v14, :cond_4b

    :try_start_48
    invoke-interface {v14}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->close()V

    :cond_4b
    throw v1
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_4c

    :catchall_4c
    move-exception v0

    goto :goto_50

    :catchall_4e
    move-exception v0

    move-object v1, v8

    :goto_50
    if-eqz v1, :cond_58

    if-eq v1, v0, :cond_59

    :try_start_54
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_59

    :cond_58
    move-object v1, v0

    :cond_59
    :goto_59
    throw v1
    :try_end_5a
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_54 .. :try_end_5a} :catch_76
    .catch Lorg/eclipse/jgit/errors/CorruptPackIndexException; {:try_start_54 .. :try_end_5a} :catch_5a
    .catchall {:try_start_54 .. :try_end_5a} :catchall_85

    :catch_5a
    move-exception v0

    .line 100
    :try_start_5b
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/internal/fsck/FsckError;->getCorruptIndices()Ljava/util/Set;

    move-result-object v1

    new-instance v2, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptIndex;

    .line 101
    invoke-virtual {v13}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object v3

    .line 102
    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/CorruptPackIndexException;->getErrorType()Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptIndex;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;)V

    .line 100
    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_82

    :catch_76
    move-exception v0

    .line 98
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/internal/fsck/FsckError;->getMissingObjects()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/MissingObjectException;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_82
    .catchall {:try_start_5b .. :try_end_82} :catchall_85

    :cond_82
    :goto_82
    add-int/lit8 v12, v12, 0x1

    goto :goto_11

    :catchall_85
    move-exception v0

    move-object v8, v0

    if-eqz v9, :cond_8c

    .line 105
    :try_start_89
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    :cond_8c
    throw v8
    :try_end_8d
    .catchall {:try_start_89 .. :try_end_8d} :catchall_8d

    :catchall_8d
    move-exception v0

    if-eqz v8, :cond_96

    if-eq v8, v0, :cond_97

    invoke-virtual {v8, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_97

    :cond_96
    move-object v8, v0

    :cond_97
    :goto_97
    throw v8
.end method

.method private verifyPack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/internal/fsck/FsckError;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CorruptPackIndexException;
        }
    .end annotation

    .line 113
    new-instance v0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-direct {v0, v1, p5}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;-><init>(Lorg/eclipse/jgit/lib/ObjectDatabase;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)V

    .line 114
    iget-object p5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-virtual {v0, p5}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V

    .line 115
    invoke-virtual {p4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object p5

    invoke-virtual {p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getObjectCount()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->overwriteObjectCount(J)V

    .line 116
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->parse(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;

    .line 117
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/fsck/FsckError;->getCorruptObjects()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->getCorruptObjects()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 119
    invoke-virtual {p4, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->verifyIndex(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V

    return-void
.end method


# virtual methods
.method public check(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/fsck/FsckError;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_4

    .line 74
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 77
    :cond_4
    new-instance v0, Lorg/eclipse/jgit/internal/fsck/FsckError;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/fsck/FsckError;-><init>()V

    .line 78
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->connectivityOnly:Z

    if-nez v1, :cond_15

    .line 79
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->reset()V

    .line 80
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->checkPacks(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/internal/fsck/FsckError;)V

    .line 82
    :cond_15
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->checkConnectivity(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/internal/fsck/FsckError;)V

    return-object v0
.end method

.method public setConnectivityOnly(Z)V
    .registers 2

    .line 201
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->connectivityOnly:Z

    return-void
.end method

.method public setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V
    .registers 2

    .line 188
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsFsck;->objChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    return-void
.end method
