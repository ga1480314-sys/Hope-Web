###### Class org.eclipse.jgit.api.StashCreateCommand (org.eclipse.jgit.api.StashCreateCommand)
.class public Lorg/eclipse/jgit/api/StashCreateCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "StashCreateCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">;"
    }
.end annotation


# static fields
.field private static final MSG_INDEX:Ljava/lang/String; = "index on {0}: {1} {2}"

.field private static final MSG_UNTRACKED:Ljava/lang/String; = "untracked files on {0}: {1} {2}"

.field private static final MSG_WORKING_DIR:Ljava/lang/String; = "WIP on {0}: {1} {2}"


# instance fields
.field private includeUntracked:Z

.field private indexMessage:Ljava/lang/String;

.field private person:Lorg/eclipse/jgit/lib/PersonIdent;

.field private ref:Ljava/lang/String;

.field private workingDirectoryMessage:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 88
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string v0, "index on {0}: {1} {2}"

    .line 71
    iput-object v0, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->indexMessage:Ljava/lang/String;

    const-string v0, "WIP on {0}: {1} {2}"

    .line 73
    iput-object v0, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->workingDirectoryMessage:Ljava/lang/String;

    const-string v0, "refs/stash"

    .line 75
    iput-object v0, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->ref:Ljava/lang/String;

    .line 89
    new-instance v0, Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->person:Lorg/eclipse/jgit/lib/PersonIdent;

    return-void
.end method

.method private createBuilder()Lorg/eclipse/jgit/lib/CommitBuilder;
    .registers 4

    .line 171
    new-instance v0, Lorg/eclipse/jgit/lib/CommitBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/CommitBuilder;-><init>()V

    .line 172
    iget-object v1, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->person:Lorg/eclipse/jgit/lib/PersonIdent;

    if-nez v1, :cond_10

    .line 174
    new-instance v1, Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v2, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 175
    :cond_10
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/CommitBuilder;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 176
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/CommitBuilder;->setCommitter(Lorg/eclipse/jgit/lib/PersonIdent;)V

    return-object v0
.end method

.method private getHead()Lorg/eclipse/jgit/lib/Ref;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 199
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "HEAD"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 200
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_11

    return-object v0

    .line 201
    :cond_11
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->headRequiredToStash:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1d} :catch_1d

    :catch_1d
    move-exception v0

    .line 204
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->stashFailed:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private parseCommit(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 165
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_13

    .line 166
    :try_start_6
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_e

    .line 167
    :try_start_a
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object p1

    :catchall_e
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_13

    :catchall_13
    move-exception p1

    if-eqz v0, :cond_1c

    if-eq v0, p1, :cond_1b

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1b
    move-object p1, v0

    :cond_1c
    throw p1
.end method

.method private updateStashRef(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->ref:Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 184
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v1, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->ref:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 185
    iget-object v1, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v2, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->ref:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v1

    .line 186
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 187
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V

    const/4 p1, 0x0

    .line 188
    invoke-virtual {v1, p3, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    const/4 p1, 0x1

    .line 189
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceRefLog(Z)V

    if-eqz v0, :cond_2d

    .line 191
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_34

    .line 193
    :cond_2d
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 194
    :goto_34
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/StashCreateCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 216
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/api/StashCreateCommand;->checkCallable()V

    .line 218
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 219
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/api/StashCreateCommand;->getHead()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v3, 0x0

    .line 220
    :try_start_f
    iget-object v4, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v4
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_3fa

    .line 221
    :try_start_15
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-direct {v1, v4, v5}, Lorg/eclipse/jgit/api/StashCreateCommand;->parseCommit(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5

    .line 222
    iget-object v6, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v6
    :try_end_23
    .catchall {:try_start_15 .. :try_end_23} :catchall_3ee

    .line 224
    :try_start_23
    iget-object v7, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v7
    :try_end_29
    .catchall {:try_start_23 .. :try_end_29} :catchall_3d9

    .line 225
    :try_start_29
    new-instance v8, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v9, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v8, v9, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_30
    .catchall {:try_start_29 .. :try_end_30} :catchall_3c3

    const/4 v9, 0x1

    .line 227
    :try_start_31
    invoke-virtual {v8, v9}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 228
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v10

    invoke-virtual {v8, v10}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    .line 229
    new-instance v10, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-direct {v10, v6}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v8, v10}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 230
    new-instance v10, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v11, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v10, v11}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v8, v10}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 231
    const-class v10, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    const/4 v11, 0x2

    invoke-virtual {v8, v11, v10}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v10

    check-cast v10, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    .line 232
    invoke-virtual {v10, v8, v9}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    .line 233
    new-instance v10, Lorg/eclipse/jgit/treewalk/filter/SkipWorkTreeFilter;

    .line 234
    invoke-direct {v10, v9}, Lorg/eclipse/jgit/treewalk/filter/SkipWorkTreeFilter;-><init>(I)V

    new-instance v12, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;

    invoke-direct {v12, v9, v11}, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;-><init>(II)V

    .line 233
    invoke-static {v10, v12}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v10

    invoke-virtual {v8, v10}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 237
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v10
    :try_end_6e
    .catchall {:try_start_31 .. :try_end_6e} :catchall_3b9

    if-nez v10, :cond_a4

    .line 362
    :try_start_70
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_9e

    if-eqz v7, :cond_7f

    :try_start_75
    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_79

    goto :goto_7f

    :catchall_79
    move-exception v0

    move-object v10, v4

    move-object v4, v3

    move-object v3, v2

    goto/16 :goto_3dd

    .line 363
    :cond_7f
    :goto_7f
    :try_start_7f
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_3ee

    if-eqz v4, :cond_8d

    .line 371
    :try_start_84
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_87
    .catchall {:try_start_84 .. :try_end_87} :catchall_88

    goto :goto_8d

    :catchall_88
    move-exception v0

    move-object v4, v3

    move-object v3, v2

    goto/16 :goto_3fd

    .line 374
    :cond_8d
    :goto_8d
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9d

    .line 375
    iget-object v0, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 376
    new-instance v4, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    invoke-direct {v4, v3, v2}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 375
    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    :cond_9d
    return-object v3

    :catchall_9e
    move-exception v0

    move-object v10, v4

    move-object v4, v3

    move-object v3, v2

    goto/16 :goto_3c7

    .line 240
    :cond_a4
    :try_start_a4
    new-instance v10, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v10}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    .line 241
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 242
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 243
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    const/4 v15, 0x0

    move/from16 v16, v15

    .line 247
    :goto_bb
    const-class v3, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 246
    invoke-virtual {v8, v15, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v3

    .line 249
    const-class v15, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 248
    invoke-virtual {v8, v9, v15}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v15

    check-cast v15, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 251
    const-class v9, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 250
    invoke-virtual {v8, v11, v9}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz v15, :cond_ed

    .line 253
    invoke-virtual {v15}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isMerged()Z

    move-result v19

    if-eqz v19, :cond_de

    goto :goto_ed

    .line 254
    :cond_de
    new-instance v0, Lorg/eclipse/jgit/api/errors/UnmergedPathsException;

    .line 255
    new-instance v3, Lorg/eclipse/jgit/errors/UnmergedPathException;

    .line 256
    invoke-virtual {v15}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v5

    .line 255
    invoke-direct {v3, v5}, Lorg/eclipse/jgit/errors/UnmergedPathException;-><init>(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 254
    invoke-direct {v0, v3}, Lorg/eclipse/jgit/api/errors/UnmergedPathsException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_ed
    :goto_ed
    if-eqz v9, :cond_18e

    if-nez v15, :cond_102

    if-nez v3, :cond_102

    .line 259
    iget-boolean v11, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->includeUntracked:Z

    if-nez v11, :cond_102

    move-object/from16 v22, v0

    move-object/from16 v21, v2

    move-object/from16 v20, v5

    move/from16 v0, v16

    move-object/from16 v16, v10

    goto :goto_11c

    :cond_102
    if-eqz v15, :cond_10b

    .line 262
    invoke-virtual {v9, v15}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v11

    if-eqz v11, :cond_10b

    goto :goto_113

    :cond_10b
    if-eqz v3, :cond_11f

    .line 264
    invoke-virtual {v9, v3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v11
    :try_end_111
    .catchall {:try_start_a4 .. :try_end_111} :catchall_3b9

    if-eqz v11, :cond_11f

    :goto_113
    move-object/from16 v22, v0

    move-object/from16 v21, v2

    move-object/from16 v20, v5

    move-object/from16 v16, v10

    const/4 v0, 0x1

    :goto_11c
    move-object v10, v4

    goto/16 :goto_1aa

    :cond_11f
    const/4 v11, 0x0

    .line 266
    :try_start_120
    invoke-virtual {v8, v10, v11}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V

    .line 267
    new-instance v11, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-object/from16 v16, v10

    .line 268
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawPath()[B

    move-result-object v10

    .line 267
    invoke-direct {v11, v10}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([B)V
    :try_end_12e
    .catchall {:try_start_120 .. :try_end_12e} :catchall_188

    move-object v10, v4

    move-object/from16 v20, v5

    .line 269
    :try_start_131
    invoke-virtual {v9}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryLength()J

    move-result-wide v4

    invoke-virtual {v11, v4, v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(J)V

    .line 271
    invoke-virtual {v9}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryLastModifiedInstant()Ljava/time/Instant;

    move-result-object v4

    .line 270
    invoke-virtual {v11, v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    .line 272
    invoke-virtual {v9}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v4

    invoke-virtual {v11, v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 273
    invoke-virtual {v9}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryContentLength()J

    move-result-wide v4
    :try_end_14a
    .catchall {:try_start_131 .. :try_end_14a} :catchall_186

    move-object/from16 v21, v2

    .line 274
    :try_start_14c
    invoke-virtual {v9}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->openEntryStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_150
    .catchall {:try_start_14c .. :try_end_150} :catchall_17a

    move-object/from16 v22, v0

    const/4 v0, 0x3

    .line 275
    :try_start_153
    invoke-virtual {v7, v0, v4, v5, v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v11, v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    :try_end_15a
    .catchall {:try_start_153 .. :try_end_15a} :catchall_170

    if-eqz v2, :cond_15f

    .line 277
    :try_start_15c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_15f
    .catchall {:try_start_15c .. :try_end_15f} :catchall_17a

    :cond_15f
    if-nez v15, :cond_167

    if-nez v3, :cond_167

    .line 280
    :try_start_163
    invoke-interface {v14, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_197

    .line 282
    :cond_167
    new-instance v0, Lorg/eclipse/jgit/api/StashCreateCommand$1;

    invoke-direct {v0, v1, v11, v11}, Lorg/eclipse/jgit/api/StashCreateCommand$1;-><init>(Lorg/eclipse/jgit/api/StashCreateCommand;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_16f
    .catchall {:try_start_163 .. :try_end_16f} :catchall_1a3

    goto :goto_197

    :catchall_170
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_177

    .line 277
    :try_start_174
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_177
    throw v3
    :try_end_178
    .catchall {:try_start_174 .. :try_end_178} :catchall_178

    :catchall_178
    move-exception v0

    goto :goto_17c

    :catchall_17a
    move-exception v0

    const/4 v3, 0x0

    :goto_17c
    if-eqz v3, :cond_184

    if-eq v3, v0, :cond_185

    :try_start_180
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_185

    :cond_184
    move-object v3, v0

    :cond_185
    :goto_185
    throw v3

    :catchall_186
    move-exception v0

    goto :goto_18a

    :catchall_188
    move-exception v0

    move-object v10, v4

    :goto_18a
    move-object v4, v0

    move-object v3, v2

    goto/16 :goto_3bd

    :cond_18e
    move-object/from16 v22, v0

    move-object/from16 v21, v2

    move-object/from16 v20, v5

    move-object/from16 v16, v10

    move-object v10, v4

    :goto_197
    if-nez v9, :cond_1a9

    if-eqz v3, :cond_1a9

    .line 291
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1a2
    .catchall {:try_start_180 .. :try_end_1a2} :catchall_1a3

    goto :goto_1a9

    :catchall_1a3
    move-exception v0

    move-object v4, v0

    move-object/from16 v3, v21

    goto/16 :goto_3bd

    :cond_1a9
    :goto_1a9
    const/4 v0, 0x1

    .line 292
    :goto_1aa
    :try_start_1aa
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v2
    :try_end_1ae
    .catchall {:try_start_1aa .. :try_end_1ae} :catchall_3b5

    if-nez v2, :cond_39c

    if-nez v0, :cond_1ee

    .line 362
    :try_start_1b2
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_1b5
    .catchall {:try_start_1b2 .. :try_end_1b5} :catchall_1e9

    if-eqz v7, :cond_1c0

    :try_start_1b7
    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_1ba
    .catchall {:try_start_1b7 .. :try_end_1ba} :catchall_1bb

    goto :goto_1c0

    :catchall_1bb
    move-exception v0

    move-object/from16 v3, v21

    goto/16 :goto_3dc

    .line 363
    :cond_1c0
    :goto_1c0
    :try_start_1c0
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V
    :try_end_1c3
    .catchall {:try_start_1c0 .. :try_end_1c3} :catchall_1e4

    if-eqz v10, :cond_1ce

    .line 371
    :try_start_1c5
    invoke-virtual {v10}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_1c8
    .catchall {:try_start_1c5 .. :try_end_1c8} :catchall_1c9

    goto :goto_1ce

    :catchall_1c9
    move-exception v0

    move-object/from16 v3, v21

    goto/16 :goto_3fc

    .line 374
    :cond_1ce
    :goto_1ce
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e2

    .line 375
    iget-object v0, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 376
    new-instance v2, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    move-object/from16 v3, v21

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 375
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    goto :goto_1e3

    :cond_1e2
    const/4 v4, 0x0

    :goto_1e3
    return-object v4

    :catchall_1e4
    move-exception v0

    move-object/from16 v3, v21

    goto/16 :goto_3f1

    :catchall_1e9
    move-exception v0

    move-object/from16 v3, v21

    goto/16 :goto_3c6

    :cond_1ee
    move-object/from16 v3, v21

    .line 297
    :try_start_1f0
    invoke-interface/range {v22 .. v22}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 298
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    .line 297
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 301
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/api/StashCreateCommand;->createBuilder()Lorg/eclipse/jgit/lib/CommitBuilder;

    move-result-object v2

    move-object/from16 v4, v20

    .line 302
    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/lib/CommitBuilder;->setParentId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 303
    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/dircache/DirCache;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/lib/CommitBuilder;->setTreeId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 304
    iget-object v5, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->indexMessage:Ljava/lang/String;

    const/4 v9, 0x3

    new-array v11, v9, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v11, v9

    const/4 v9, 0x7

    .line 305
    invoke-virtual {v4, v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v15

    invoke-virtual {v15}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x1

    aput-object v15, v11, v16

    .line 306
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x2

    aput-object v15, v11, v16

    .line 304
    invoke-static {v5, v11}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/lib/CommitBuilder;->setMessage(Ljava/lang/String;)V

    .line 307
    invoke-virtual {v7, v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(Lorg/eclipse/jgit/lib/CommitBuilder;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 311
    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_290

    .line 312
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache;->newInCore()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v11

    .line 314
    invoke-virtual {v11}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v15

    .line 315
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_246
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-nez v20, :cond_285

    .line 317
    invoke-virtual {v15}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->finish()V

    const/4 v15, 0x0

    new-array v9, v15, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 319
    invoke-virtual {v2, v9}, Lorg/eclipse/jgit/lib/CommitBuilder;->setParentIds([Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 320
    invoke-virtual {v11, v7}, Lorg/eclipse/jgit/dircache/DirCache;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    invoke-virtual {v2, v9}, Lorg/eclipse/jgit/lib/CommitBuilder;->setTreeId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const-string v9, "untracked files on {0}: {1} {2}"

    const/4 v11, 0x3

    new-array v15, v11, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v0, v15, v11

    const/4 v11, 0x7

    .line 322
    invoke-virtual {v4, v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v11

    const/16 v16, 0x1

    aput-object v11, v15, v16

    .line 323
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v11

    const/16 v16, 0x2

    aput-object v11, v15, v16

    .line 321
    invoke-static {v9, v15}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Lorg/eclipse/jgit/lib/CommitBuilder;->setMessage(Ljava/lang/String;)V

    .line 324
    invoke-virtual {v7, v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(Lorg/eclipse/jgit/lib/CommitBuilder;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    goto :goto_291

    .line 315
    :cond_285
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 316
    invoke-virtual {v15, v9}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    const/4 v9, 0x7

    goto :goto_246

    :cond_290
    const/4 v9, 0x0

    .line 328
    :goto_291
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_29d

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_2b8

    .line 329
    :cond_29d
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCache;->editor()Lorg/eclipse/jgit/dircache/DirCacheEditor;

    move-result-object v11

    .line 330
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2a5
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-nez v15, :cond_386

    .line 332
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2af
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_36c

    .line 334
    invoke-virtual {v11}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->finish()V

    .line 336
    :cond_2b8
    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/lib/CommitBuilder;->setParentId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 337
    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/lib/CommitBuilder;->addParentId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    if-eqz v9, :cond_2c3

    .line 339
    invoke-virtual {v2, v9}, Lorg/eclipse/jgit/lib/CommitBuilder;->addParentId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 341
    :cond_2c3
    iget-object v5, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->workingDirectoryMessage:Ljava/lang/String;

    const/4 v15, 0x3

    new-array v9, v15, [Ljava/lang/Object;

    const/16 v17, 0x0

    aput-object v0, v9, v17

    const/4 v13, 0x7

    .line 342
    invoke-virtual {v4, v13}, Lorg/eclipse/jgit/revwalk/RevCommit;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v0

    const/16 v18, 0x1

    aput-object v0, v9, v18

    .line 343
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v0

    const/16 v19, 0x2

    aput-object v0, v9, v19

    .line 340
    invoke-static {v5, v9}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/CommitBuilder;->setMessage(Ljava/lang/String;)V

    .line 344
    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/dircache/DirCache;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/CommitBuilder;->setTreeId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 345
    invoke-virtual {v7, v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(Lorg/eclipse/jgit/lib/CommitBuilder;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 346
    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V

    .line 348
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/CommitBuilder;->getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v4

    .line 349
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/CommitBuilder;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 348
    invoke-direct {v1, v0, v4, v2}, Lorg/eclipse/jgit/api/StashCreateCommand;->updateStashRef(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)V

    .line 352
    iget-boolean v2, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->includeUntracked:Z

    if-eqz v2, :cond_32c

    .line 353
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_309
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_310

    goto :goto_32c

    :cond_310
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 354
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v4

    .line 355
    new-instance v5, Ljava/io/File;

    iget-object v9, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v9

    invoke-direct {v5, v9, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 357
    invoke-static {v5}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    .line 358
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_32b
    .catchall {:try_start_1f0 .. :try_end_32b} :catchall_39a

    goto :goto_309

    .line 362
    :cond_32c
    :goto_32c
    :try_start_32c
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_32f
    .catchall {:try_start_32c .. :try_end_32f} :catchall_36a

    if-eqz v7, :cond_338

    :try_start_331
    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_334
    .catchall {:try_start_331 .. :try_end_334} :catchall_335

    goto :goto_338

    :catchall_335
    move-exception v0

    goto/16 :goto_3dc

    .line 363
    :cond_338
    :goto_338
    :try_start_338
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 367
    new-instance v2, Lorg/eclipse/jgit/api/ResetCommand;

    iget-object v4, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v4}, Lorg/eclipse/jgit/api/ResetCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    sget-object v4, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->HARD:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/api/ResetCommand;->setMode(Lorg/eclipse/jgit/api/ResetCommand$ResetType;)Lorg/eclipse/jgit/api/ResetCommand;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/api/ResetCommand;->call()Lorg/eclipse/jgit/lib/Ref;

    .line 370
    invoke-direct {v1, v10, v0}, Lorg/eclipse/jgit/api/StashCreateCommand;->parseCommit(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0
    :try_end_34f
    .catchall {:try_start_338 .. :try_end_34f} :catchall_3ec

    if-eqz v10, :cond_358

    .line 371
    :try_start_351
    invoke-virtual {v10}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_354
    .catchall {:try_start_351 .. :try_end_354} :catchall_355

    goto :goto_358

    :catchall_355
    move-exception v0

    goto/16 :goto_3fc

    .line 374
    :cond_358
    :goto_358
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_369

    .line 375
    iget-object v2, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 376
    new-instance v4, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v3}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 375
    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    :cond_369
    return-object v0

    :catchall_36a
    move-exception v0

    goto :goto_3c6

    :cond_36c
    const/4 v13, 0x7

    const/4 v15, 0x3

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x2

    .line 332
    :try_start_374
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v13, v16

    check-cast v13, Ljava/lang/String;

    .line 333
    new-instance v15, Lorg/eclipse/jgit/dircache/DirCacheEditor$DeletePath;

    invoke-direct {v15, v13}, Lorg/eclipse/jgit/dircache/DirCacheEditor$DeletePath;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v15}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->add(Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;)V

    goto/16 :goto_2af

    :cond_386
    const/4 v15, 0x7

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x2

    .line 330
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v15, v16

    check-cast v15, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;

    .line 331
    invoke-virtual {v11, v15}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->add(Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;)V
    :try_end_398
    .catchall {:try_start_374 .. :try_end_398} :catchall_39a

    goto/16 :goto_2a5

    :catchall_39a
    move-exception v0

    goto :goto_3bc

    :cond_39c
    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x2

    move-object v4, v10

    move-object/from16 v10, v16

    move/from16 v15, v17

    move/from16 v9, v18

    move/from16 v11, v19

    move-object/from16 v5, v20

    move-object/from16 v2, v21

    move/from16 v16, v0

    move-object/from16 v0, v22

    goto/16 :goto_bb

    :catchall_3b5
    move-exception v0

    move-object/from16 v3, v21

    goto :goto_3bc

    :catchall_3b9
    move-exception v0

    move-object v3, v2

    move-object v10, v4

    :goto_3bc
    move-object v4, v0

    .line 362
    :goto_3bd
    :try_start_3bd
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v4
    :try_end_3c1
    .catchall {:try_start_3bd .. :try_end_3c1} :catchall_3c1

    :catchall_3c1
    move-exception v0

    goto :goto_3c7

    :catchall_3c3
    move-exception v0

    move-object v3, v2

    move-object v10, v4

    :goto_3c6
    const/4 v4, 0x0

    :goto_3c7
    if-nez v4, :cond_3cb

    move-object v4, v0

    goto :goto_3d3

    :cond_3cb
    if-eq v4, v0, :cond_3d3

    :try_start_3cd
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3d3

    :catchall_3d1
    move-exception v0

    goto :goto_3dd

    :cond_3d3
    :goto_3d3
    if-eqz v7, :cond_3d8

    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_3d8
    throw v4
    :try_end_3d9
    .catchall {:try_start_3cd .. :try_end_3d9} :catchall_3d1

    :catchall_3d9
    move-exception v0

    move-object v3, v2

    move-object v10, v4

    :goto_3dc
    const/4 v4, 0x0

    :goto_3dd
    if-eqz v4, :cond_3e5

    if-eq v4, v0, :cond_3e6

    :try_start_3e1
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3e6

    :cond_3e5
    move-object v4, v0

    :cond_3e6
    :goto_3e6
    throw v4
    :try_end_3e7
    .catchall {:try_start_3e1 .. :try_end_3e7} :catchall_3e7

    :catchall_3e7
    move-exception v0

    .line 363
    :try_start_3e8
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 364
    throw v0
    :try_end_3ec
    .catchall {:try_start_3e8 .. :try_end_3ec} :catchall_3ec

    :catchall_3ec
    move-exception v0

    goto :goto_3f1

    :catchall_3ee
    move-exception v0

    move-object v3, v2

    move-object v10, v4

    :goto_3f1
    move-object v4, v0

    if-eqz v10, :cond_3f7

    .line 371
    :try_start_3f4
    invoke-virtual {v10}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_3f7
    throw v4
    :try_end_3f8
    .catchall {:try_start_3f4 .. :try_end_3f8} :catchall_3f8

    :catchall_3f8
    move-exception v0

    goto :goto_3fd

    :catchall_3fa
    move-exception v0

    move-object v3, v2

    :goto_3fc
    const/4 v4, 0x0

    :goto_3fd
    if-eqz v4, :cond_405

    if-eq v4, v0, :cond_406

    :try_start_401
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_406

    :cond_405
    move-object v4, v0

    :cond_406
    :goto_406
    throw v4
    :try_end_407
    .catch Ljava/io/IOException; {:try_start_401 .. :try_end_407} :catch_409
    .catchall {:try_start_401 .. :try_end_407} :catchall_407

    :catchall_407
    move-exception v0

    goto :goto_416

    :catch_409
    move-exception v0

    .line 372
    :try_start_40a
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->stashFailed:Ljava/lang/String;

    invoke-direct {v2, v4, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_416
    .catchall {:try_start_40a .. :try_end_416} :catchall_407

    .line 374
    :goto_416
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_427

    .line 375
    iget-object v2, v1, Lorg/eclipse/jgit/api/StashCreateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 376
    new-instance v4, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v3}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 375
    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 378
    :cond_427
    throw v0
.end method

.method public setIncludeUntracked(Z)Lorg/eclipse/jgit/api/StashCreateCommand;
    .registers 2

    .line 159
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->includeUntracked:Z

    return-object p0
.end method

.method public setIndexMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/StashCreateCommand;
    .registers 2

    .line 103
    iput-object p1, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->indexMessage:Ljava/lang/String;

    return-object p0
.end method

.method public setPerson(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/api/StashCreateCommand;
    .registers 2

    .line 131
    iput-object p1, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->person:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object p0
.end method

.method public setRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/StashCreateCommand;
    .registers 2

    .line 146
    iput-object p1, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->ref:Ljava/lang/String;

    return-object p0
.end method

.method public setWorkingDirectoryMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/StashCreateCommand;
    .registers 2

    .line 118
    iput-object p1, p0, Lorg/eclipse/jgit/api/StashCreateCommand;->workingDirectoryMessage:Ljava/lang/String;

    return-object p0
.end method

###### Class org.eclipse.jgit.api.StashCreateCommand.AnonymousClass1 (org.eclipse.jgit.api.StashCreateCommand$1)
.class Lorg/eclipse/jgit/api/StashCreateCommand$1;
.super Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;
.source "StashCreateCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/api/StashCreateCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/api/StashCreateCommand;

.field private final synthetic val$entry:Lorg/eclipse/jgit/dircache/DirCacheEntry;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/api/StashCreateCommand;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 4

    .line 282
    iput-object p1, p0, Lorg/eclipse/jgit/api/StashCreateCommand$1;->this$0:Lorg/eclipse/jgit/api/StashCreateCommand;

    iput-object p3, p0, Lorg/eclipse/jgit/api/StashCreateCommand$1;->val$entry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;-><init>(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    return-void
.end method


# virtual methods
.method public apply(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 3

    .line 285
    iget-object v0, p0, Lorg/eclipse/jgit/api/StashCreateCommand$1;->val$entry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->copyMetaData(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    return-void
.end method
