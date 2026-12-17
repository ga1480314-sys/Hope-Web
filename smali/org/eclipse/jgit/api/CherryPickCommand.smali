###### Class org.eclipse.jgit.api.CherryPickCommand (org.eclipse.jgit.api.CherryPickCommand)
.class public Lorg/eclipse/jgit/api/CherryPickCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "CherryPickCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/api/CherryPickResult;",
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

.field private contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

.field private mainlineParentNumber:Ljava/lang/Integer;

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private noCommit:Z

.field private ourCommitName:Ljava/lang/String;

.field private reflogPrefix:Ljava/lang/String;

.field private strategy:Lorg/eclipse/jgit/merge/MergeStrategy;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 83
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p1, "cherry-pick:"

    .line 60
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->reflogPrefix:Ljava/lang/String;

    .line 62
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->commits:Ljava/util/List;

    const/4 p1, 0x0

    .line 64
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->ourCommitName:Ljava/lang/String;

    .line 66
    sget-object p1, Lorg/eclipse/jgit/merge/MergeStrategy;->RECURSIVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    const/4 p1, 0x0

    .line 72
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->noCommit:Z

    .line 74
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-void
.end method

.method private calculateOurName(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;
    .registers 3

    .line 381
    iget-object v0, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->ourCommitName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 384
    :cond_5
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    .line 385
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getParentCommit(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/MultipleParentsNotAllowedException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    iget-object v0, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->mainlineParentNumber:Ljava/lang/Integer;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_34

    .line 213
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v0

    if-ne v0, v3, :cond_12

    .line 219
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    goto :goto_49

    .line 214
    :cond_12
    new-instance p2, Lorg/eclipse/jgit/api/errors/MultipleParentsNotAllowedException;

    .line 216
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->canOnlyCherryPickCommitsWithOneParent:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 217
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    .line 218
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v3

    .line 215
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 214
    invoke-direct {p2, p1}, Lorg/eclipse/jgit/api/errors/MultipleParentsNotAllowedException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 221
    :cond_34
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v4

    if-gt v0, v4, :cond_4d

    .line 227
    iget-object v0, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->mainlineParentNumber:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    .line 230
    :goto_49
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    return-object p1

    .line 222
    :cond_4d
    new-instance p2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 223
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->commitDoesNotHaveGivenParent:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    .line 224
    iget-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->mainlineParentNumber:Ljava/lang/Integer;

    aput-object p1, v1, v3

    .line 222
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p2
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CherryPickCommand;->call()Lorg/eclipse/jgit/api/CherryPickResult;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/api/CherryPickResult;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/NoMessageException;,
            Lorg/eclipse/jgit/api/errors/UnmergedPathsException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, " "

    .line 99
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 100
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/api/CherryPickCommand;->checkCallable()V

    const/4 v3, 0x0

    .line 102
    :try_start_d
    new-instance v6, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v7, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v6, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_1f4

    .line 105
    :try_start_14
    iget-object v7, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v8, "HEAD"

    invoke-virtual {v7, v8}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v7

    if-eqz v7, :cond_1e0

    .line 111
    invoke-interface {v7}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    invoke-virtual {v6, v8}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v8

    .line 114
    iget-object v9, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->commits:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2c
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10
    :try_end_30
    .catchall {:try_start_14 .. :try_end_30} :catchall_1ec

    if-nez v10, :cond_3f

    .line 199
    :try_start_32
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_3b

    .line 205
    new-instance v0, Lorg/eclipse/jgit/api/CherryPickResult;

    invoke-direct {v0, v8, v2}, Lorg/eclipse/jgit/api/CherryPickResult;-><init>(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/List;)V

    return-object v0

    :catchall_3b
    move-exception v0

    const/4 v5, 0x0

    goto/16 :goto_1f7

    .line 114
    :cond_3f
    :try_start_3f
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/eclipse/jgit/lib/Ref;

    .line 117
    invoke-interface {v10}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v11

    if-nez v11, :cond_4f

    .line 119
    invoke-interface {v10}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v11

    .line 121
    :cond_4f
    invoke-virtual {v6, v11}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v11

    .line 124
    invoke-direct {v1, v11, v6}, Lorg/eclipse/jgit/api/CherryPickCommand;->getParentCommit(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v12

    .line 126
    invoke-direct {v1, v7}, Lorg/eclipse/jgit/api/CherryPickCommand;->calculateOurName(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object v13

    .line 127
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v15

    const/4 v5, 0x7

    invoke-virtual {v15, v5}, Lorg/eclipse/jgit/lib/ObjectId;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v14, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 128
    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 127
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 130
    iget-object v14, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    iget-object v15, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v14, v15}, Lorg/eclipse/jgit/merge/MergeStrategy;->newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/Merger;

    move-result-object v14

    .line 131
    iget-object v15, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v14, v15}, Lorg/eclipse/jgit/merge/Merger;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 135
    instance-of v15, v14, Lorg/eclipse/jgit/merge/ResolveMerger;

    if-eqz v15, :cond_f2

    .line 136
    move-object v15, v14

    check-cast v15, Lorg/eclipse/jgit/merge/ResolveMerger;

    .line 137
    iget-object v4, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v15, v4}, Lorg/eclipse/jgit/merge/ResolveMerger;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)V

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    const-string v17, "BASE"

    aput-object v17, v4, v3

    const/16 v16, 0x1

    aput-object v13, v4, v16

    const/4 v13, 0x2

    aput-object v5, v4, v13

    .line 138
    invoke-virtual {v15, v4}, Lorg/eclipse/jgit/merge/ResolveMerger;->setCommitNames([Ljava/lang/String;)V

    .line 141
    new-instance v4, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v5, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v15, v4}, Lorg/eclipse/jgit/merge/ResolveMerger;->setWorkingTreeIterator(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    .line 142
    invoke-virtual {v12}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v4

    invoke-virtual {v15, v4}, Lorg/eclipse/jgit/merge/ResolveMerger;->setBase(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 v4, 0x2

    new-array v4, v4, [Lorg/eclipse/jgit/lib/AnyObjectId;

    aput-object v8, v4, v3

    const/4 v5, 0x1

    aput-object v11, v4, v5

    .line 143
    invoke-virtual {v14, v4}, Lorg/eclipse/jgit/merge/Merger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    .line 144
    invoke-virtual {v15}, Lorg/eclipse/jgit/merge/ResolveMerger;->getFailingPaths()Ljava/util/Map;

    move-result-object v5

    .line 145
    invoke-virtual {v15}, Lorg/eclipse/jgit/merge/ResolveMerger;->getUnmergedPaths()Ljava/util/List;

    move-result-object v12

    .line 146
    invoke-virtual {v15}, Lorg/eclipse/jgit/merge/ResolveMerger;->getModifiedFiles()Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_ec

    .line 147
    iget-object v13, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v3, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 148
    invoke-virtual {v15}, Lorg/eclipse/jgit/merge/ResolveMerger;->getModifiedFiles()Ljava/util/List;

    move-result-object v15

    move/from16 v17, v4

    const/4 v4, 0x0

    invoke-direct {v3, v15, v4}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 147
    invoke-virtual {v13, v3}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    goto :goto_ef

    :cond_ec
    move/from16 v17, v4

    const/4 v4, 0x0

    :goto_ef
    move/from16 v3, v17

    goto :goto_102

    :cond_f2
    const/4 v3, 0x2

    const/4 v4, 0x0

    new-array v3, v3, [Lorg/eclipse/jgit/lib/AnyObjectId;

    const/4 v5, 0x0

    aput-object v8, v3, v5

    const/4 v5, 0x1

    aput-object v11, v3, v5

    .line 151
    invoke-virtual {v14, v3}, Lorg/eclipse/jgit/merge/Merger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    move-object v5, v4

    move-object v12, v5

    :goto_102
    if-eqz v3, :cond_1a1

    .line 154
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevTree;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 155
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/Merger;->getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 154
    invoke-static {v3, v5}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_119

    :goto_116
    const/4 v3, 0x0

    goto/16 :goto_2c

    .line 158
    :cond_119
    new-instance v3, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v5, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 159
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v12

    iget-object v13, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v13}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v13

    .line 160
    invoke-virtual {v14}, Lorg/eclipse/jgit/merge/Merger;->getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v14

    .line 158
    invoke-direct {v3, v5, v12, v13, v14}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    const/4 v5, 0x1

    .line 161
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 162
    iget-object v5, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 163
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z

    .line 164
    iget-boolean v3, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->noCommit:Z
    :try_end_13c
    .catchall {:try_start_3f .. :try_end_13c} :catchall_1ec

    if-nez v3, :cond_19c

    .line 165
    :try_start_13e
    new-instance v3, Lorg/eclipse/jgit/api/Git;

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/api/CherryPickCommand;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v5

    invoke-direct {v3, v5}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_147
    .catchall {:try_start_13e .. :try_end_147} :catchall_190

    .line 166
    :try_start_147
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v5

    .line 167
    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Lorg/eclipse/jgit/api/CommitCommand;->setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v5

    .line 168
    new-instance v8, Ljava/lang/StringBuilder;

    iget-object v12, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->reflogPrefix:Ljava/lang/String;

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 169
    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 168
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Lorg/eclipse/jgit/api/CommitCommand;->setReflogComment(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v5

    .line 170
    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getAuthorIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v8

    invoke-virtual {v5, v8}, Lorg/eclipse/jgit/api/CommitCommand;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v5

    const/4 v8, 0x1

    .line 171
    invoke-virtual {v5, v8}, Lorg/eclipse/jgit/api/CommitCommand;->setNoVerify(Z)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5
    :try_end_183
    .catchall {:try_start_147 .. :try_end_183} :catchall_188

    .line 172
    :try_start_183
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_186
    .catchall {:try_start_183 .. :try_end_186} :catchall_190

    move-object v8, v5

    goto :goto_19c

    :catchall_188
    move-exception v0

    move-object v5, v0

    :try_start_18a
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v5
    :try_end_18e
    .catchall {:try_start_18a .. :try_end_18e} :catchall_18e

    :catchall_18e
    move-exception v0

    goto :goto_192

    :catchall_190
    move-exception v0

    move-object v5, v4

    :goto_192
    if-eqz v5, :cond_19a

    if-eq v5, v0, :cond_19b

    :try_start_196
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_19b

    :cond_19a
    move-object v5, v0

    :cond_19b
    :goto_19b
    throw v5

    .line 174
    :cond_19c
    :goto_19c
    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_116

    :cond_1a1
    if-eqz v5, :cond_1b4

    .line 176
    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b4

    .line 177
    new-instance v0, Lorg/eclipse/jgit/api/CherryPickResult;

    invoke-direct {v0, v5}, Lorg/eclipse/jgit/api/CherryPickResult;-><init>(Ljava/util/Map;)V
    :try_end_1ae
    .catchall {:try_start_196 .. :try_end_1ae} :catchall_1ec

    .line 199
    :try_start_1ae
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_1b1
    .catchall {:try_start_1ae .. :try_end_1b1} :catchall_1b2

    return-object v0

    :catchall_1b2
    move-exception v0

    goto :goto_1f6

    :cond_1b4
    if-eqz v12, :cond_1c4

    .line 184
    :try_start_1b6
    new-instance v0, Lorg/eclipse/jgit/merge/MergeMessageFormatter;

    invoke-direct {v0}, Lorg/eclipse/jgit/merge/MergeMessageFormatter;-><init>()V

    .line 185
    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v12}, Lorg/eclipse/jgit/merge/MergeMessageFormatter;->formatWithConflicts(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1c8

    .line 188
    :cond_1c4
    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object v0

    .line 191
    :goto_1c8
    iget-boolean v2, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->noCommit:Z

    if-nez v2, :cond_1d5

    .line 192
    iget-object v2, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->writeCherryPickHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 194
    :cond_1d5
    iget-object v2, v1, Lorg/eclipse/jgit/api/CherryPickCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    .line 196
    sget-object v0, Lorg/eclipse/jgit/api/CherryPickResult;->CONFLICT:Lorg/eclipse/jgit/api/CherryPickResult;
    :try_end_1dc
    .catchall {:try_start_1b6 .. :try_end_1dc} :catchall_1ec

    .line 199
    :try_start_1dc
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_1df
    .catchall {:try_start_1dc .. :try_end_1df} :catchall_1b2

    return-object v0

    .line 107
    :cond_1e0
    :try_start_1e0
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 108
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->commitOnRepoWithoutHEADCurrentlyNotSupported:Ljava/lang/String;

    .line 107
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1ec
    .catchall {:try_start_1e0 .. :try_end_1ec} :catchall_1ec

    :catchall_1ec
    move-exception v0

    move-object v5, v0

    .line 199
    :try_start_1ee
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v5
    :try_end_1f2
    .catchall {:try_start_1ee .. :try_end_1f2} :catchall_1f2

    :catchall_1f2
    move-exception v0

    goto :goto_1f7

    :catchall_1f4
    move-exception v0

    const/4 v4, 0x0

    :goto_1f6
    move-object v5, v4

    :goto_1f7
    if-eqz v5, :cond_1ff

    if-eq v5, v0, :cond_200

    :try_start_1fb
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_200

    :cond_1ff
    move-object v5, v0

    :cond_200
    :goto_200
    throw v5
    :try_end_201
    .catch Ljava/io/IOException; {:try_start_1fb .. :try_end_201} :catch_201

    :catch_201
    move-exception v0

    .line 200
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 202
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfCherryPickCommand:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    .line 201
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 200
    invoke-direct {v2, v3, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public include(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 5

    .line 269
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 270
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-direct {v0, v1, p1, p2}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 269
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/CherryPickCommand;->include(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object p1

    return-object p1
.end method

.method public include(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 3

    .line 256
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/api/CherryPickCommand;->include(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object p1

    return-object p1
.end method

.method public include(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 3

    .line 243
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CherryPickCommand;->checkCallable()V

    .line 244
    iget-object v0, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->commits:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 2

    .line 327
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-object p0
.end method

.method public setMainlineParentNumber(I)Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 2

    .line 341
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->mainlineParentNumber:Ljava/lang/Integer;

    return-object p0
.end method

.method public setNoCommit(Z)Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 2

    .line 358
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->noCommit:Z

    return-object p0
.end method

.method public setOurCommitName(Ljava/lang/String;)Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 2

    .line 282
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->ourCommitName:Ljava/lang/String;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 2

    if-nez p1, :cond_4

    .line 374
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 376
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setReflogPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 2

    .line 298
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->reflogPrefix:Ljava/lang/String;

    return-object p0
.end method

.method public setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 2

    .line 311
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 393
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CherryPickCommand [repo="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\ncommits="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->commits:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\nmainlineParentNumber="

    .line 394
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->mainlineParentNumber:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", noCommit="

    .line 395
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->noCommit:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ourCommitName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->ourCommitName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", reflogPrefix="

    .line 396
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->reflogPrefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", strategy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/api/CherryPickCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    .line 397
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 393
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
