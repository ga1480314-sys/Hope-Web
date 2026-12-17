###### Class org.eclipse.jgit.merge.RecursiveMerger (org.eclipse.jgit.merge.RecursiveMerger)
.class public Lorg/eclipse/jgit/merge/RecursiveMerger;
.super Lorg/eclipse/jgit/merge/ResolveMerger;
.source "RecursiveMerger.java"


# instance fields
.field public final MAX_BASES:I


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)V
    .registers 3

    .line 95
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/merge/ResolveMerger;-><init>(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)V

    const/16 p1, 0xc8

    .line 61
    iput p1, p0, Lorg/eclipse/jgit/merge/RecursiveMerger;->MAX_BASES:I

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    const/4 v0, 0x0

    .line 82
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/merge/RecursiveMerger;-><init>(Lorg/eclipse/jgit/lib/Repository;Z)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Z)V
    .registers 3

    .line 73
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/merge/ResolveMerger;-><init>(Lorg/eclipse/jgit/lib/Repository;Z)V

    const/16 p1, 0xc8

    .line 61
    iput p1, p0, Lorg/eclipse/jgit/merge/RecursiveMerger;->MAX_BASES:I

    return-void
.end method

.method private createCommitForTree(Lorg/eclipse/jgit/lib/ObjectId;Ljava/util/List;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;)",
            "Lorg/eclipse/jgit/revwalk/RevCommit;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    new-instance v0, Lorg/eclipse/jgit/lib/CommitBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/CommitBuilder;-><init>()V

    .line 223
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/CommitBuilder;->setTreeId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 224
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/CommitBuilder;->setParentIds(Ljava/util/List;)V

    .line 225
    invoke-static {p2}, Lorg/eclipse/jgit/merge/RecursiveMerger;->mockAuthor(Ljava/util/List;)Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/CommitBuilder;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 226
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/CommitBuilder;->setCommitter(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 227
    iget-object p1, p0, Lorg/eclipse/jgit/merge/RecursiveMerger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/CommitBuilder;->build()[B

    move-result-object p2

    invoke-static {p1, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->parse(Lorg/eclipse/jgit/revwalk/RevWalk;[B)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1
.end method

.method private static mockAuthor(Ljava/util/List;)Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;)",
            "Lorg/eclipse/jgit/lib/PersonIdent;"
        }
    .end annotation

    .line 233
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_26

    .line 235
    new-instance p0, Lorg/eclipse/jgit/lib/PersonIdent;

    .line 237
    new-instance v1, Ljava/util/Date;

    add-int/lit8 v0, v0, 0x1

    int-to-long v2, v0

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    const-string v0, "GMT+0000"

    .line 238
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    const-string v2, "RecursiveMerger"

    const-string v3, "RecursiveMerger@JGit"

    .line 235
    invoke-direct {p0, v2, v3, v1, v0}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Date;Ljava/util/TimeZone;)V

    return-object p0

    .line 233
    :cond_26
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 234
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_5
.end method


# virtual methods
.method protected getBaseCommit(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 108
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/merge/RecursiveMerger;->getBaseCommit(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1
.end method

.method protected getBaseCommit(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;I)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 134
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 135
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    .line 136
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v3, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->MERGE_BASE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 137
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    move-object/from16 v3, p1

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 138
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    move-object/from16 v4, p2

    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 140
    :goto_21
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    if-nez v2, :cond_185

    .line 143
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v5, 0x0

    if-eqz v2, :cond_31

    return-object v5

    .line 145
    :cond_31
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v2, v7, :cond_40

    .line 146
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object v0

    .line 147
    :cond_40
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v10, 0x2

    const/16 v11, 0xc8

    if-ge v2, v11, :cond_150

    .line 159
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 160
    iget-object v12, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    .line 161
    iget-boolean v13, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->inCore:Z

    .line 162
    iget-object v14, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 163
    iput-object v5, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 165
    :try_start_57
    iget-object v5, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v15

    invoke-static {v5, v15}, Lorg/eclipse/jgit/dircache/DirCache;->read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v5

    iput-object v5, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    .line 166
    iput-boolean v7, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->inCore:Z

    .line 168
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 169
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v15, v7

    .line 170
    :goto_6e
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8
    :try_end_72
    .catchall {:try_start_57 .. :try_end_72} :catchall_12a

    if-lt v15, v8, :cond_99

    .line 195
    iput-boolean v13, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->inCore:Z

    .line 196
    iput-object v12, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    .line 197
    iput-object v14, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 198
    iget-object v0, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->toBeCheckedOut:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 199
    iget-object v0, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->toBeDeleted:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 200
    iget-object v0, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->modifiedFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 201
    iget-object v0, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->unmergedPaths:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 202
    iget-object v0, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->mergeResults:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 203
    iget-object v0, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->failingPaths:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-object v2

    .line 171
    :cond_99
    :try_start_99
    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-ge v15, v11, :cond_f5

    .line 179
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, p3, 0x1

    .line 180
    invoke-virtual {v1, v2, v8, v11}, Lorg/eclipse/jgit/merge/RecursiveMerger;->getBaseCommit(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v11

    if-nez v11, :cond_b2

    .line 182
    new-instance v11, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    invoke-direct {v11}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>()V

    goto :goto_ba

    .line 183
    :cond_b2
    invoke-virtual {v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v11

    invoke-virtual {v1, v11}, Lorg/eclipse/jgit/merge/RecursiveMerger;->openTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v11

    .line 184
    :goto_ba
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v9

    .line 185
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v6

    .line 184
    invoke-virtual {v1, v11, v9, v6, v7}, Lorg/eclipse/jgit/merge/RecursiveMerger;->mergeTrees(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/revwalk/RevTree;Lorg/eclipse/jgit/revwalk/RevTree;Z)Z

    move-result v6

    if-eqz v6, :cond_d4

    .line 186
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->resultTree:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-direct {v1, v2, v5}, Lorg/eclipse/jgit/merge/RecursiveMerger;->createCommitForTree(Lorg/eclipse/jgit/lib/ObjectId;Ljava/util/List;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    add-int/lit8 v15, v15, 0x1

    const/4 v6, 0x0

    const/16 v11, 0xc8

    goto :goto_6e

    .line 188
    :cond_d4
    new-instance v0, Lorg/eclipse/jgit/errors/NoMergeBaseException;

    .line 189
    sget-object v3, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->CONFLICTS_DURING_MERGE_BASE_CALCULATION:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    .line 191
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->mergeRecursiveConflictsWhenMergingCommonAncestors:Ljava/lang/String;

    new-array v5, v10, [Ljava/lang/Object;

    .line 192
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    aput-object v2, v5, v6

    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevCommit;->getName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v7

    .line 190
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 188
    invoke-direct {v0, v3, v2}, Lorg/eclipse/jgit/errors/NoMergeBaseException;-><init>(Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;Ljava/lang/String;)V

    throw v0

    .line 173
    :cond_f5
    new-instance v2, Lorg/eclipse/jgit/errors/NoMergeBaseException;

    .line 174
    sget-object v5, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->TOO_MANY_MERGE_BASES:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    .line 176
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->mergeRecursiveTooManyMergeBasesFor:Ljava/lang/String;

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    const/16 v9, 0xc8

    .line 177
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v11, 0x0

    aput-object v9, v8, v11

    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v8, v7

    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v8, v10

    .line 178
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x3

    aput-object v0, v8, v3

    .line 175
    invoke-static {v6, v8}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 173
    invoke-direct {v2, v5, v0}, Lorg/eclipse/jgit/errors/NoMergeBaseException;-><init>(Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;Ljava/lang/String;)V

    throw v2
    :try_end_12a
    .catchall {:try_start_99 .. :try_end_12a} :catchall_12a

    :catchall_12a
    move-exception v0

    .line 195
    iput-boolean v13, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->inCore:Z

    .line 196
    iput-object v12, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    .line 197
    iput-object v14, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 198
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->toBeCheckedOut:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 199
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->toBeDeleted:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 200
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->modifiedFiles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 201
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->unmergedPaths:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 202
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->mergeResults:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 203
    iget-object v2, v1, Lorg/eclipse/jgit/merge/RecursiveMerger;->failingPaths:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 204
    throw v0

    .line 148
    :cond_150
    new-instance v2, Lorg/eclipse/jgit/errors/NoMergeBaseException;

    sget-object v5, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->TOO_MANY_MERGE_BASES:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    .line 149
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->mergeRecursiveTooManyMergeBasesFor:Ljava/lang/String;

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    const/16 v9, 0xc8

    .line 150
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v11, 0x0

    aput-object v9, v8, v11

    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v8, v7

    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v8, v10

    .line 151
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x3

    aput-object v0, v8, v3

    .line 148
    invoke-static {v6, v8}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v5, v0}, Lorg/eclipse/jgit/errors/NoMergeBaseException;-><init>(Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;Ljava/lang/String;)V

    throw v2

    .line 141
    :cond_185
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_21
.end method
