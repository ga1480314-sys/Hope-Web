###### Class org.eclipse.jgit.api.AddCommand (org.eclipse.jgit.api.AddCommand)
.class public Lorg/eclipse/jgit/api/AddCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "AddCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/dircache/DirCache;",
        ">;"
    }
.end annotation


# instance fields
.field private filepatterns:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private update:Z

.field private workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 p1, 0x0

    .line 59
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/AddCommand;->update:Z

    .line 69
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/AddCommand;->filepatterns:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method public addFilepattern(Ljava/lang/String;)Lorg/eclipse/jgit/api/AddCommand;
    .registers 3

    .line 85
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/AddCommand;->checkCallable()V

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/api/AddCommand;->filepatterns:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/AddCommand;->call()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/dircache/DirCache;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/NoFilepatternException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/api/AddCommand;->filepatterns:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1cb

    .line 115
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/AddCommand;->checkCallable()V

    .line 117
    iget-object v0, p0, Lorg/eclipse/jgit/api/AddCommand;->filepatterns:Ljava/util/Collection;

    const-string v1, "."

    invoke-interface {v0, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    .line 119
    :try_start_14
    iget-object v2, p0, Lorg/eclipse/jgit/api/AddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v2
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_19e

    .line 120
    :try_start_1a
    new-instance v3, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v4, p0, Lorg/eclipse/jgit/api/AddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_18a

    .line 121
    :try_start_21
    sget-object v4, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->setOperationType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)V

    .line 122
    iget-object v4, p0, Lorg/eclipse/jgit/api/AddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v4
    :try_end_2c
    .catchall {:try_start_21 .. :try_end_2c} :catchall_181

    .line 124
    :try_start_2c
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v5

    .line 125
    new-instance v6, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    invoke-direct {v6, v5}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCacheBuilder;)V

    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 126
    iget-object v6, p0, Lorg/eclipse/jgit/api/AddCommand;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-nez v6, :cond_45

    .line 127
    new-instance v6, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v7, p0, Lorg/eclipse/jgit/api/AddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v6, v7}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v6, p0, Lorg/eclipse/jgit/api/AddCommand;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 128
    :cond_45
    iget-object v6, p0, Lorg/eclipse/jgit/api/AddCommand;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    const/4 v7, 0x0

    invoke-virtual {v6, v3, v7}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    .line 129
    iget-object v6, p0, Lorg/eclipse/jgit/api/AddCommand;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    if-nez v0, :cond_5b

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/api/AddCommand;->filepatterns:Ljava/util/Collection;

    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    :cond_5b
    move-object v0, v1

    .line 135
    :cond_5c
    :goto_5c
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->next()Z

    move-result v6

    if-nez v6, :cond_79

    .line 218
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V

    .line 219
    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->commit()Z

    .line 220
    invoke-virtual {p0, v7}, Lorg/eclipse/jgit/api/AddCommand;->setCallable(Z)V
    :try_end_6b
    .catchall {:try_start_2c .. :try_end_6b} :catchall_17f

    .line 221
    :try_start_6b
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V
    :try_end_6e
    .catchall {:try_start_6b .. :try_end_6e} :catchall_188

    if-eqz v2, :cond_73

    :try_start_70
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_196

    :cond_73
    if-eqz v4, :cond_78

    .line 229
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    :cond_78
    return-object v4

    .line 136
    :cond_79
    :try_start_79
    const-class v6, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-virtual {v3, v7, v6}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 137
    const-class v8, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    const/4 v9, 0x1

    invoke-virtual {v3, v9, v8}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v8

    check-cast v8, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-nez v6, :cond_95

    if-eqz v8, :cond_95

    .line 138
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isEntryIgnored()Z

    move-result v9

    if-eqz v9, :cond_95

    goto :goto_5c

    :cond_95
    if-nez v6, :cond_9c

    .line 141
    iget-boolean v9, p0, Lorg/eclipse/jgit/api/AddCommand;->update:Z

    if-eqz v9, :cond_9c

    goto :goto_5c

    :cond_9c
    if-eqz v6, :cond_a3

    .line 146
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v9

    goto :goto_a4

    :cond_a3
    move-object v9, v1

    :goto_a4
    if-eqz v9, :cond_bd

    .line 147
    invoke-virtual {v9}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v10

    if-lez v10, :cond_bd

    if-eqz v0, :cond_bd

    .line 149
    array-length v10, v0

    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathLength()I

    move-result v11

    if-ne v10, v11, :cond_bd

    .line 150
    array-length v10, v0

    invoke-virtual {v3, v0, v10}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isPathPrefix([BI)I

    move-result v10

    if-nez v10, :cond_bd

    goto :goto_5c

    .line 158
    :cond_bd
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isSubtree()Z

    move-result v10

    if-eqz v10, :cond_cd

    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isDirectoryFileConflict()Z

    move-result v10

    if-nez v10, :cond_cd

    .line 159
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->enterSubtree()V

    goto :goto_5c

    :cond_cd
    if-nez v8, :cond_e2

    if-eqz v9, :cond_5c

    .line 165
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/AddCommand;->update:Z

    if-eqz v6, :cond_dd

    sget-object v6, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v9}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v8

    if-ne v6, v8, :cond_5c

    .line 166
    :cond_dd
    invoke-virtual {v5, v9}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    goto/16 :goto_5c

    :cond_e2
    if-eqz v9, :cond_ef

    .line 171
    invoke-virtual {v9}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isAssumeValid()Z

    move-result v10

    if-eqz v10, :cond_ef

    .line 175
    invoke-virtual {v5, v9}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    goto/16 :goto_5c

    .line 179
    :cond_ef
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryRawMode()I

    move-result v10

    const/16 v11, 0x4000

    if-ne v10, v11, :cond_ff

    .line 180
    invoke-virtual {v8, v6}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getIndexFileMode(Lorg/eclipse/jgit/dircache/DirCacheIterator;)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v10

    sget-object v11, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v10, v11, :cond_110

    .line 181
    :cond_ff
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryRawMode()I

    move-result v10

    const v11, 0xe000

    if-ne v10, v11, :cond_115

    .line 182
    invoke-virtual {v8, v6}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getIndexFileMode(Lorg/eclipse/jgit/dircache/DirCacheIterator;)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v10

    sget-object v11, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v10, v11, :cond_115

    .line 186
    :cond_110
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->enterSubtree()V

    goto/16 :goto_5c

    .line 190
    :cond_115
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v0

    if-eqz v9, :cond_121

    .line 191
    invoke-virtual {v9}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v10

    if-lez v10, :cond_126

    .line 192
    :cond_121
    new-instance v9, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-direct {v9, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([B)V

    .line 194
    :cond_126
    invoke-virtual {v8, v6}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getIndexFileMode(Lorg/eclipse/jgit/dircache/DirCacheIterator;)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v6

    .line 195
    invoke-virtual {v9, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 197
    sget-object v10, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-eq v10, v6, :cond_167

    .line 198
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryLength()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(J)V

    .line 199
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryLastModifiedInstant()Ljava/time/Instant;

    move-result-object v6

    invoke-virtual {v9, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    .line 200
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryContentLength()J

    move-result-wide v10
    :try_end_143
    .catchall {:try_start_79 .. :try_end_143} :catchall_17f

    .line 206
    :try_start_143
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->openEntryStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_147
    .catchall {:try_start_143 .. :try_end_147} :catchall_15d

    const/4 v8, 0x3

    .line 207
    :try_start_148
    invoke-virtual {v2, v8, v10, v11, v6}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    .line 208
    invoke-virtual {v9, v8}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    :try_end_14f
    .catchall {:try_start_148 .. :try_end_14f} :catchall_155

    if-eqz v6, :cond_17a

    .line 209
    :try_start_151
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    goto :goto_17a

    :catchall_155
    move-exception v0

    move-object v1, v0

    if-eqz v6, :cond_15c

    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    :cond_15c
    throw v1
    :try_end_15d
    .catchall {:try_start_151 .. :try_end_15d} :catchall_15d

    :catchall_15d
    move-exception v0

    if-eqz v1, :cond_166

    if-eq v1, v0, :cond_165

    :try_start_162
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_165
    move-object v0, v1

    :cond_166
    throw v0

    .line 211
    :cond_167
    invoke-virtual {v9, v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(I)V

    const-wide/16 v10, 0x0

    .line 212
    invoke-static {v10, v11}, Ljava/time/Instant;->ofEpochSecond(J)Ljava/time/Instant;

    move-result-object v6

    invoke-virtual {v9, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    .line 213
    invoke-virtual {v8}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v9, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 215
    :cond_17a
    :goto_17a
    invoke-virtual {v5, v9}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    :try_end_17d
    .catchall {:try_start_162 .. :try_end_17d} :catchall_17f

    goto/16 :goto_5c

    :catchall_17f
    move-exception v0

    goto :goto_183

    :catchall_181
    move-exception v0

    move-object v4, v1

    :goto_183
    move-object v1, v0

    .line 221
    :try_start_184
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V

    throw v1
    :try_end_188
    .catchall {:try_start_184 .. :try_end_188} :catchall_188

    :catchall_188
    move-exception v0

    goto :goto_18c

    :catchall_18a
    move-exception v0

    move-object v4, v1

    :goto_18c
    if-nez v1, :cond_190

    move-object v1, v0

    goto :goto_198

    :cond_190
    if-eq v1, v0, :cond_198

    :try_start_192
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_198

    :catchall_196
    move-exception v0

    goto :goto_1a0

    :cond_198
    :goto_198
    if-eqz v2, :cond_19d

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_19d
    throw v1
    :try_end_19e
    .catchall {:try_start_192 .. :try_end_19e} :catchall_196

    :catchall_19e
    move-exception v0

    move-object v4, v1

    :goto_1a0
    if-eqz v1, :cond_1a8

    if-eq v1, v0, :cond_1a7

    :try_start_1a4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1a7
    move-object v0, v1

    :cond_1a8
    throw v0
    :try_end_1a9
    .catch Ljava/io/IOException; {:try_start_1a4 .. :try_end_1a9} :catch_1ab
    .catchall {:try_start_1a4 .. :try_end_1a9} :catchall_1a9

    :catchall_1a9
    move-exception v0

    goto :goto_1c5

    :catch_1ab
    move-exception v0

    .line 222
    :try_start_1ac
    invoke-virtual {v0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1b9

    .line 223
    instance-of v2, v1, Lorg/eclipse/jgit/api/errors/FilterFailedException;

    if-eqz v2, :cond_1b9

    .line 224
    check-cast v1, Lorg/eclipse/jgit/api/errors/FilterFailedException;

    throw v1

    .line 225
    :cond_1b9
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 226
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfAddCommand:Ljava/lang/String;

    .line 225
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_1c5
    .catchall {:try_start_1ac .. :try_end_1c5} :catchall_1a9

    :goto_1c5
    if-eqz v4, :cond_1ca

    .line 229
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 230
    :cond_1ca
    throw v0

    .line 114
    :cond_1cb
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoFilepatternException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->atLeastOnePatternIsRequired:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoFilepatternException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isUpdate()Z
    .registers 2

    .line 261
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/AddCommand;->update:Z

    return v0
.end method

.method public setUpdate(Z)Lorg/eclipse/jgit/api/AddCommand;
    .registers 2

    .line 251
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/AddCommand;->update:Z

    return-object p0
.end method

.method public setWorkingTreeIterator(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)Lorg/eclipse/jgit/api/AddCommand;
    .registers 2

    .line 99
    iput-object p1, p0, Lorg/eclipse/jgit/api/AddCommand;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    return-object p0
.end method
