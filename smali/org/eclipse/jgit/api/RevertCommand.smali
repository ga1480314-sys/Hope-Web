###### Class org.eclipse.jgit.api.RevertCommand (org.eclipse.jgit.api.RevertCommand)
.class public Lorg/eclipse/jgit/api/RevertCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "RevertCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">;"
    }
.end annotation


# instance fields
.field private commits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private failingResult:Lorg/eclipse/jgit/api/MergeResult;

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private ourCommitName:Ljava/lang/String;

.field private revertedRefs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

.field private unmergedPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 58
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/RevertCommand;->commits:Ljava/util/List;

    const/4 p1, 0x0

    .line 60
    iput-object p1, p0, Lorg/eclipse/jgit/api/RevertCommand;->ourCommitName:Ljava/lang/String;

    .line 62
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/RevertCommand;->revertedRefs:Ljava/util/List;

    .line 68
    sget-object p1, Lorg/eclipse/jgit/merge/MergeStrategy;->RECURSIVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    iput-object p1, p0, Lorg/eclipse/jgit/api/RevertCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 70
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/api/RevertCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-void
.end method

.method private calculateOurName(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;
    .registers 3

    .line 255
    iget-object v0, p0, Lorg/eclipse/jgit/api/RevertCommand;->ourCommitName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 258
    :cond_5
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    .line 259
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RevertCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/NoMessageException;,
            Lorg/eclipse/jgit/api/errors/UnmergedPathsException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 97
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/api/RevertCommand;->checkCallable()V

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 99
    :try_start_7
    new-instance v5, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v0, v1, Lorg/eclipse/jgit/api/RevertCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v5, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_257

    .line 102
    :try_start_e
    iget-object v0, v1, Lorg/eclipse/jgit/api/RevertCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v6, "HEAD"

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_243

    .line 106
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v6

    .line 111
    iget-object v7, v1, Lorg/eclipse/jgit/api/RevertCommand;->commits:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object v8, v6

    :goto_27
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9
    :try_end_2b
    .catchall {:try_start_e .. :try_end_2b} :catchall_24f

    if-nez v9, :cond_31

    .line 194
    :try_start_2d
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_257

    return-object v6

    .line 111
    :cond_31
    :try_start_31
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/lib/Ref;

    .line 114
    invoke-interface {v9}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    if-nez v10, :cond_41

    .line 116
    invoke-interface {v9}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    .line 117
    :cond_41
    invoke-virtual {v5, v10}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v10

    .line 120
    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v11

    if-ne v11, v3, :cond_220

    .line 127
    invoke-virtual {v10, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v11

    .line 128
    invoke-virtual {v5, v11}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 130
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/api/RevertCommand;->calculateOurName(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object v13

    .line 131
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v15

    const/4 v4, 0x7

    invoke-virtual {v15, v4}, Lorg/eclipse/jgit/lib/ObjectId;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v14, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    .line 132
    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 131
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 134
    iget-object v14, v1, Lorg/eclipse/jgit/api/RevertCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    iget-object v15, v1, Lorg/eclipse/jgit/api/RevertCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v14, v15}, Lorg/eclipse/jgit/merge/MergeStrategy;->newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/Merger;

    move-result-object v14

    check-cast v14, Lorg/eclipse/jgit/merge/ResolveMerger;

    .line 135
    new-instance v15, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v12, v1, Lorg/eclipse/jgit/api/RevertCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v15, v12}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v14, v15}, Lorg/eclipse/jgit/merge/ResolveMerger;->setWorkingTreeIterator(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    .line 136
    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v12

    invoke-virtual {v14, v12}, Lorg/eclipse/jgit/merge/ResolveMerger;->setBase(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 v12, 0x3

    new-array v12, v12, [Ljava/lang/String;

    const-string v15, "BASE"

    aput-object v15, v12, v2

    aput-object v13, v12, v3

    const/4 v13, 0x2

    aput-object v4, v12, v13

    .line 137
    invoke-virtual {v14, v12}, Lorg/eclipse/jgit/merge/ResolveMerger;->setCommitNames([Ljava/lang/String;)V

    .line 140
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v12, "Revert \""

    invoke-direct {v4, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v12, "\""

    .line 141
    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 140
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 142
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v13, "\n\n"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "This reverts commit "

    .line 143
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v13

    invoke-virtual {v13}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ".\n"

    .line 144
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 142
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x2

    new-array v15, v13, [Lorg/eclipse/jgit/lib/AnyObjectId;

    aput-object v8, v15, v2

    aput-object v11, v15, v3

    .line 145
    invoke-virtual {v14, v15}, Lorg/eclipse/jgit/merge/ResolveMerger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v13

    if-eqz v13, :cond_18d

    .line 146
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getModifiedFiles()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_112

    .line 147
    iget-object v10, v1, Lorg/eclipse/jgit/api/RevertCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v11, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 148
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getModifiedFiles()Ljava/util/List;

    move-result-object v13

    const/4 v15, 0x0

    invoke-direct {v11, v13, v15}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 147
    invoke-virtual {v10, v11}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 150
    :cond_112
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v10

    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevTree;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    .line 151
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v11

    .line 150
    invoke-static {v10, v11}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v10

    if-eqz v10, :cond_126

    goto/16 :goto_27

    .line 153
    :cond_126
    new-instance v6, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v10, v1, Lorg/eclipse/jgit/api/RevertCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 154
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v8

    iget-object v11, v1, Lorg/eclipse/jgit/api/RevertCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v11}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v11

    .line 155
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v13

    .line 153
    invoke-direct {v6, v10, v8, v11, v13}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 156
    invoke-virtual {v6, v3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 157
    iget-object v8, v1, Lorg/eclipse/jgit/api/RevertCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v6, v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 158
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z
    :try_end_146
    .catchall {:try_start_31 .. :try_end_146} :catchall_24f

    .line 159
    :try_start_146
    new-instance v6, Lorg/eclipse/jgit/api/Git;

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/api/RevertCommand;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v8

    invoke-direct {v6, v8}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_14f
    .catchall {:try_start_146 .. :try_end_14f} :catchall_181

    .line 160
    :try_start_14f
    invoke-virtual {v6}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v8

    invoke-virtual {v8, v12}, Lorg/eclipse/jgit/api/CommitCommand;->setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v8

    .line 161
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "revert: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Lorg/eclipse/jgit/api/CommitCommand;->setReflogComment(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v4

    .line 162
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v8
    :try_end_16e
    .catchall {:try_start_14f .. :try_end_16e} :catchall_179

    .line 163
    :try_start_16e
    invoke-virtual {v6}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_171
    .catchall {:try_start_16e .. :try_end_171} :catchall_181

    .line 164
    :try_start_171
    iget-object v4, v1, Lorg/eclipse/jgit/api/RevertCommand;->revertedRefs:Ljava/util/List;

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_176
    .catchall {:try_start_171 .. :try_end_176} :catchall_24f

    move-object v6, v8

    goto/16 :goto_27

    :catchall_179
    move-exception v0

    move-object v4, v0

    .line 163
    :try_start_17b
    invoke-virtual {v6}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v4
    :try_end_17f
    .catchall {:try_start_17b .. :try_end_17f} :catchall_17f

    :catchall_17f
    move-exception v0

    goto :goto_183

    :catchall_181
    move-exception v0

    const/4 v4, 0x0

    :goto_183
    if-eqz v4, :cond_18b

    if-eq v4, v0, :cond_18c

    :try_start_187
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_18c

    :cond_18b
    move-object v4, v0

    :cond_18c
    :goto_18c
    throw v4

    .line 167
    :cond_18d
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getUnmergedPaths()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lorg/eclipse/jgit/api/RevertCommand;->unmergedPaths:Ljava/util/List;

    .line 169
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getFailingPaths()Ljava/util/Map;

    move-result-object v23

    if-eqz v23, :cond_1c6

    .line 171
    new-instance v0, Lorg/eclipse/jgit/api/MergeResult;

    const/16 v17, 0x0

    .line 172
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getBaseCommitId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v18

    const/4 v4, 0x2

    new-array v4, v4, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 173
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    aput-object v6, v4, v2

    .line 174
    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    aput-object v6, v4, v3

    .line 175
    sget-object v20, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->FAILED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    iget-object v6, v1, Lorg/eclipse/jgit/api/RevertCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 176
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getMergeResults()Ljava/util/Map;

    move-result-object v22

    const/16 v24, 0x0

    move-object/from16 v16, v0

    move-object/from16 v19, v4

    move-object/from16 v21, v6

    invoke-direct/range {v16 .. v24}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)V

    .line 171
    iput-object v0, v1, Lorg/eclipse/jgit/api/RevertCommand;->failingResult:Lorg/eclipse/jgit/api/MergeResult;

    goto :goto_1f2

    .line 178
    :cond_1c6
    new-instance v0, Lorg/eclipse/jgit/api/MergeResult;

    const/16 v17, 0x0

    .line 179
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getBaseCommitId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v18

    const/4 v4, 0x2

    new-array v4, v4, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 180
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    aput-object v6, v4, v2

    .line 181
    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    aput-object v6, v4, v3

    .line 182
    sget-object v20, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->CONFLICTING:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    iget-object v6, v1, Lorg/eclipse/jgit/api/RevertCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 183
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getMergeResults()Ljava/util/Map;

    move-result-object v22

    const/16 v24, 0x0

    move-object/from16 v16, v0

    move-object/from16 v19, v4

    move-object/from16 v21, v6

    invoke-direct/range {v16 .. v24}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)V

    .line 178
    iput-object v0, v1, Lorg/eclipse/jgit/api/RevertCommand;->failingResult:Lorg/eclipse/jgit/api/MergeResult;

    .line 184
    :goto_1f2
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->failed()Z

    move-result v0

    if-nez v0, :cond_21b

    iget-object v0, v1, Lorg/eclipse/jgit/api/RevertCommand;->unmergedPaths:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_21b

    .line 185
    new-instance v0, Lorg/eclipse/jgit/merge/MergeMessageFormatter;

    invoke-direct {v0}, Lorg/eclipse/jgit/merge/MergeMessageFormatter;-><init>()V

    .line 187
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->getUnmergedPaths()Ljava/util/List;

    move-result-object v4

    .line 186
    invoke-virtual {v0, v12, v4}, Lorg/eclipse/jgit/merge/MergeMessageFormatter;->formatWithConflicts(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 188
    iget-object v4, v1, Lorg/eclipse/jgit/api/RevertCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/lib/Repository;->writeRevertHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 189
    iget-object v4, v1, Lorg/eclipse/jgit/api/RevertCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V
    :try_end_21b
    .catchall {:try_start_187 .. :try_end_21b} :catchall_24f

    .line 194
    :cond_21b
    :try_start_21b
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_21e
    .catchall {:try_start_21b .. :try_end_21e} :catchall_257

    const/4 v4, 0x0

    return-object v4

    .line 121
    :cond_220
    :try_start_220
    new-instance v0, Lorg/eclipse/jgit/api/errors/MultipleParentsNotAllowedException;

    .line 123
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->canOnlyRevertCommitsWithOneParent:Ljava/lang/String;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    .line 124
    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v2

    .line 125
    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v3

    .line 122
    invoke-static {v4, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 121
    invoke-direct {v0, v4}, Lorg/eclipse/jgit/api/errors/MultipleParentsNotAllowedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    :cond_243
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 105
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->commitOnRepoWithoutHEADCurrentlyNotSupported:Ljava/lang/String;

    .line 104
    invoke-direct {v0, v4}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_24f
    .catchall {:try_start_220 .. :try_end_24f} :catchall_24f

    :catchall_24f
    move-exception v0

    move-object v4, v0

    .line 194
    :try_start_251
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v4
    :try_end_255
    .catchall {:try_start_251 .. :try_end_255} :catchall_255

    :catchall_255
    move-exception v0

    goto :goto_259

    :catchall_257
    move-exception v0

    const/4 v4, 0x0

    :goto_259
    if-eqz v4, :cond_261

    if-eq v4, v0, :cond_262

    :try_start_25d
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_262

    :cond_261
    move-object v4, v0

    :cond_262
    :goto_262
    throw v4
    :try_end_263
    .catch Ljava/io/IOException; {:try_start_25d .. :try_end_263} :catch_263

    :catch_263
    move-exception v0

    .line 195
    new-instance v4, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 197
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfRevertCommand:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    .line 196
    invoke-static {v5, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 195
    invoke-direct {v4, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4
.end method

.method public getFailingResult()Lorg/eclipse/jgit/api/MergeResult;
    .registers 2

    .line 281
    iget-object v0, p0, Lorg/eclipse/jgit/api/RevertCommand;->failingResult:Lorg/eclipse/jgit/api/MergeResult;

    return-object v0
.end method

.method public getRevertedRefs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 271
    iget-object v0, p0, Lorg/eclipse/jgit/api/RevertCommand;->revertedRefs:Ljava/util/List;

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

    .line 290
    iget-object v0, p0, Lorg/eclipse/jgit/api/RevertCommand;->unmergedPaths:Ljava/util/List;

    return-object v0
.end method

.method public include(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/RevertCommand;
    .registers 5

    .line 237
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 238
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-direct {v0, v1, p1, p2}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 237
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/RevertCommand;->include(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/api/RevertCommand;

    move-result-object p1

    return-object p1
.end method

.method public include(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/RevertCommand;
    .registers 3

    .line 224
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/api/RevertCommand;->include(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/RevertCommand;

    move-result-object p1

    return-object p1
.end method

.method public include(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/api/RevertCommand;
    .registers 3

    .line 211
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RevertCommand;->checkCallable()V

    .line 212
    iget-object v0, p0, Lorg/eclipse/jgit/api/RevertCommand;->commits:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public setOurCommitName(Ljava/lang/String;)Lorg/eclipse/jgit/api/RevertCommand;
    .registers 2

    .line 250
    iput-object p1, p0, Lorg/eclipse/jgit/api/RevertCommand;->ourCommitName:Ljava/lang/String;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/RevertCommand;
    .registers 2

    if-nez p1, :cond_4

    .line 318
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 320
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/RevertCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/RevertCommand;
    .registers 2

    .line 302
    iput-object p1, p0, Lorg/eclipse/jgit/api/RevertCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    return-object p0
.end method
