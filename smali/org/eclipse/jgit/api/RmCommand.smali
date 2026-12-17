###### Class org.eclipse.jgit.api.RmCommand (org.eclipse.jgit.api.RmCommand)
.class public Lorg/eclipse/jgit/api/RmCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "RmCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/dircache/DirCache;",
        ">;"
    }
.end annotation


# instance fields
.field private cached:Z

.field private filepatterns:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 73
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 p1, 0x0

    .line 64
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/RmCommand;->cached:Z

    .line 74
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/RmCommand;->filepatterns:Ljava/util/Collection;

    return-void
.end method

.method private delete(Ljava/io/File;)Z
    .registers 4

    const/4 v0, 0x0

    :goto_1
    if-eqz p1, :cond_1c

    .line 170
    iget-object v1, p0, Lorg/eclipse/jgit/api/RmCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_16

    goto :goto_1c

    .line 172
    :cond_16
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1c
    :goto_1c
    return v0
.end method


# virtual methods
.method public addFilepattern(Ljava/lang/String;)Lorg/eclipse/jgit/api/RmCommand;
    .registers 3

    .line 86
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RmCommand;->checkCallable()V

    .line 87
    iget-object v0, p0, Lorg/eclipse/jgit/api/RmCommand;->filepatterns:Ljava/util/Collection;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RmCommand;->call()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/dircache/DirCache;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/NoFilepatternException;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/api/RmCommand;->filepatterns:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_ec

    .line 120
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RmCommand;->checkCallable()V

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 124
    :try_start_11
    new-instance v2, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/RmCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_a8

    .line 125
    :try_start_18
    iget-object v3, p0, Lorg/eclipse/jgit/api/RmCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v3
    :try_end_1e
    .catchall {:try_start_18 .. :try_end_1e} :catchall_a0

    .line 126
    :try_start_1e
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v4

    .line 127
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset()V

    const/4 v5, 0x1

    .line 128
    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 129
    iget-object v5, p0, Lorg/eclipse/jgit/api/RmCommand;->filepatterns:Ljava/util/Collection;

    invoke-static {v5}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 130
    new-instance v5, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    invoke-direct {v5, v4}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCacheBuilder;)V

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 132
    :cond_3a
    :goto_3a
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_76

    .line 147
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->commit()Z

    .line 148
    invoke-virtual {p0, v6}, Lorg/eclipse/jgit/api/RmCommand;->setCallable(Z)V
    :try_end_47
    .catchall {:try_start_1e .. :try_end_47} :catchall_9e

    .line 149
    :try_start_47
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_73

    if-eqz v3, :cond_62

    .line 155
    :try_start_4c
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_50

    goto :goto_62

    :catchall_50
    move-exception v2

    .line 158
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_61

    .line 159
    iget-object v3, p0, Lorg/eclipse/jgit/api/RmCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v4, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 160
    invoke-direct {v4, v1, v0}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 159
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 162
    :cond_61
    throw v2

    .line 158
    :cond_62
    :goto_62
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_72

    .line 159
    iget-object v2, p0, Lorg/eclipse/jgit/api/RmCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v4, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 160
    invoke-direct {v4, v1, v0}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 159
    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    :cond_72
    return-object v3

    :catchall_73
    move-exception v2

    move-object v4, v1

    goto :goto_ab

    .line 133
    :cond_76
    :try_start_76
    iget-boolean v5, p0, Lorg/eclipse/jgit/api/RmCommand;->cached:Z

    if-nez v5, :cond_3a

    .line 134
    invoke-virtual {v2, v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v5

    .line 135
    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/FileMode;->getObjectType()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_3a

    .line 136
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v5

    .line 137
    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lorg/eclipse/jgit/api/RmCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v7

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 141
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/api/RmCommand;->delete(Ljava/io/File;)Z

    move-result v6

    if-eqz v6, :cond_3a

    .line 142
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_9d
    .catchall {:try_start_76 .. :try_end_9d} :catchall_9e

    goto :goto_3a

    :catchall_9e
    move-exception v4

    goto :goto_a2

    :catchall_a0
    move-exception v4

    move-object v3, v1

    .line 149
    :goto_a2
    :try_start_a2
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v4
    :try_end_a6
    .catchall {:try_start_a2 .. :try_end_a6} :catchall_a6

    :catchall_a6
    move-exception v2

    goto :goto_ab

    :catchall_a8
    move-exception v2

    move-object v3, v1

    move-object v4, v3

    :goto_ab
    if-eqz v4, :cond_b3

    if-eq v4, v2, :cond_b2

    :try_start_af
    invoke-virtual {v4, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b2
    move-object v2, v4

    :cond_b3
    throw v2
    :try_end_b4
    .catch Ljava/io/IOException; {:try_start_af .. :try_end_b4} :catch_b6
    .catchall {:try_start_af .. :try_end_b4} :catchall_b4

    :catchall_b4
    move-exception v2

    goto :goto_c3

    :catch_b6
    move-exception v2

    .line 150
    :try_start_b7
    new-instance v4, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 151
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfRmCommand:Ljava/lang/String;

    .line 150
    invoke-direct {v4, v5, v2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4
    :try_end_c3
    .catchall {:try_start_b7 .. :try_end_c3} :catchall_b4

    :goto_c3
    if-eqz v3, :cond_db

    .line 155
    :try_start_c5
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V
    :try_end_c8
    .catchall {:try_start_c5 .. :try_end_c8} :catchall_c9

    goto :goto_db

    :catchall_c9
    move-exception v2

    .line 158
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_da

    .line 159
    iget-object v3, p0, Lorg/eclipse/jgit/api/RmCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v4, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 160
    invoke-direct {v4, v1, v0}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 159
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 162
    :cond_da
    throw v2

    .line 158
    :cond_db
    :goto_db
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_eb

    .line 159
    iget-object v3, p0, Lorg/eclipse/jgit/api/RmCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v4, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 160
    invoke-direct {v4, v1, v0}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 159
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 163
    :cond_eb
    throw v2

    .line 119
    :cond_ec
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoFilepatternException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->atLeastOnePatternIsRequired:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoFilepatternException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setCached(Z)Lorg/eclipse/jgit/api/RmCommand;
    .registers 2

    .line 102
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RmCommand;->checkCallable()V

    .line 103
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/RmCommand;->cached:Z

    return-object p0
.end method
