###### Class org.eclipse.jgit.api.DiffCommand (org.eclipse.jgit.api.DiffCommand)
.class public Lorg/eclipse/jgit/api/DiffCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "DiffCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/List<",
        "Lorg/eclipse/jgit/diff/DiffEntry;",
        ">;>;"
    }
.end annotation


# instance fields
.field private cached:Z

.field private contextLines:I

.field private destinationPrefix:Ljava/lang/String;

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private newTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

.field private oldTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

.field private out:Ljava/io/OutputStream;

.field private pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

.field private showNameAndStatusOnly:Z

.field private sourcePrefix:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 71
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 50
    sget-object p1, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    iput-object p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    const/4 p1, -0x1

    .line 56
    iput p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->contextLines:I

    .line 62
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-void
.end method

.method private getDiffFormatter()Lorg/eclipse/jgit/diff/DiffFormatter;
    .registers 4

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/api/DiffCommand;->out:Ljava/io/OutputStream;

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lorg/eclipse/jgit/api/DiffCommand;->showNameAndStatusOnly:Z

    if-nez v0, :cond_15

    .line 76
    new-instance v0, Lorg/eclipse/jgit/diff/DiffFormatter;

    new-instance v1, Ljava/io/BufferedOutputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->out:Ljava/io/OutputStream;

    invoke-direct {v1, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/diff/DiffFormatter;-><init>(Ljava/io/OutputStream;)V

    goto :goto_1c

    .line 77
    :cond_15
    new-instance v0, Lorg/eclipse/jgit/diff/DiffFormatter;

    sget-object v1, Lorg/eclipse/jgit/util/io/NullOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/NullOutputStream;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/diff/DiffFormatter;-><init>(Ljava/io/OutputStream;)V

    :goto_1c
    return-object v0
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/DiffCommand;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 90
    :try_start_1
    invoke-direct {p0}, Lorg/eclipse/jgit/api/DiffCommand;->getDiffFormatter()Lorg/eclipse/jgit/diff/DiffFormatter;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_c0

    .line 91
    :try_start_5
    iget-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/diff/DiffFormatter;->setRepository(Lorg/eclipse/jgit/lib/Repository;)V

    .line 92
    iget-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/diff/DiffFormatter;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 93
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->cached:Z

    if-eqz v2, :cond_63

    .line 94
    iget-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->oldTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-nez v2, :cond_55

    .line 95
    iget-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v3, "HEAD^{tree}"

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_49

    .line 98
    new-instance v3, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-direct {v3}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>()V
    :try_end_26
    .catchall {:try_start_5 .. :try_end_26} :catchall_b9

    .line 99
    :try_start_26
    iget-object v4, p0, Lorg/eclipse/jgit/api/DiffCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v4
    :try_end_2c
    .catchall {:try_start_26 .. :try_end_2c} :catchall_3e

    .line 100
    :try_start_2c
    invoke-virtual {v3, v4, v2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_37

    if-eqz v4, :cond_34

    .line 101
    :try_start_31
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3e

    .line 102
    :cond_34
    :try_start_34
    iput-object v3, p0, Lorg/eclipse/jgit/api/DiffCommand;->oldTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    :try_end_36
    .catchall {:try_start_34 .. :try_end_36} :catchall_b9

    goto :goto_55

    :catchall_37
    move-exception v0

    if-eqz v4, :cond_3d

    .line 101
    :try_start_3a
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_3d
    throw v0
    :try_end_3e
    .catchall {:try_start_3a .. :try_end_3e} :catchall_3e

    :catchall_3e
    move-exception v2

    if-eqz v0, :cond_47

    if-eq v0, v2, :cond_48

    :try_start_43
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_48

    :cond_47
    move-object v0, v2

    :cond_48
    :goto_48
    throw v0

    .line 97
    :cond_49
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotReadTree:Ljava/lang/String;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    :cond_55
    :goto_55
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    iget-object v3, p0, Lorg/eclipse/jgit/api/DiffCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    iput-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->newTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    goto :goto_81

    .line 106
    :cond_63
    iget-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->oldTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-nez v2, :cond_74

    .line 107
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    iget-object v3, p0, Lorg/eclipse/jgit/api/DiffCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    iput-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->oldTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 109
    :cond_74
    iget-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->newTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-nez v2, :cond_81

    .line 110
    new-instance v2, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v3, p0, Lorg/eclipse/jgit/api/DiffCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->newTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 114
    :cond_81
    :goto_81
    iget-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/diff/DiffFormatter;->setPathFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 116
    iget-object v2, p0, Lorg/eclipse/jgit/api/DiffCommand;->oldTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iget-object v3, p0, Lorg/eclipse/jgit/api/DiffCommand;->newTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/diff/DiffFormatter;->scan(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Ljava/util/List;

    move-result-object v2

    .line 117
    iget-boolean v3, p0, Lorg/eclipse/jgit/api/DiffCommand;->showNameAndStatusOnly:Z
    :try_end_90
    .catchall {:try_start_43 .. :try_end_90} :catchall_b9

    if-eqz v3, :cond_98

    if-eqz v1, :cond_97

    .line 132
    :try_start_94
    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->close()V
    :try_end_97
    .catchall {:try_start_94 .. :try_end_97} :catchall_c0

    :cond_97
    return-object v2

    .line 120
    :cond_98
    :try_start_98
    iget v3, p0, Lorg/eclipse/jgit/api/DiffCommand;->contextLines:I

    if-ltz v3, :cond_9f

    .line 121
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/diff/DiffFormatter;->setContext(I)V

    .line 123
    :cond_9f
    iget-object v3, p0, Lorg/eclipse/jgit/api/DiffCommand;->destinationPrefix:Ljava/lang/String;

    if-eqz v3, :cond_a6

    .line 124
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/diff/DiffFormatter;->setNewPrefix(Ljava/lang/String;)V

    .line 126
    :cond_a6
    iget-object v3, p0, Lorg/eclipse/jgit/api/DiffCommand;->sourcePrefix:Ljava/lang/String;

    if-eqz v3, :cond_ad

    .line 127
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/diff/DiffFormatter;->setOldPrefix(Ljava/lang/String;)V

    .line 129
    :cond_ad
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/diff/DiffFormatter;->format(Ljava/util/List;)V

    .line 130
    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->flush()V
    :try_end_b3
    .catchall {:try_start_98 .. :try_end_b3} :catchall_b9

    if-eqz v1, :cond_b8

    .line 132
    :try_start_b5
    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->close()V

    :cond_b8
    return-object v2

    :catchall_b9
    move-exception v0

    if-eqz v1, :cond_bf

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->close()V

    :cond_bf
    throw v0
    :try_end_c0
    .catchall {:try_start_b5 .. :try_end_c0} :catchall_c0

    :catchall_c0
    move-exception v1

    if-eqz v0, :cond_c9

    if-eq v0, v1, :cond_ca

    :try_start_c5
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_ca

    :cond_c9
    move-object v0, v1

    :cond_ca
    :goto_ca
    throw v0
    :try_end_cb
    .catch Ljava/io/IOException; {:try_start_c5 .. :try_end_cb} :catch_cb

    :catch_cb
    move-exception v0

    .line 133
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setCached(Z)Lorg/eclipse/jgit/api/DiffCommand;
    .registers 2

    .line 145
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->cached:Z

    return-object p0
.end method

.method public setContextLines(I)Lorg/eclipse/jgit/api/DiffCommand;
    .registers 2

    .line 217
    iput p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->contextLines:I

    return-object p0
.end method

.method public setDestinationPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/api/DiffCommand;
    .registers 2

    .line 241
    iput-object p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->destinationPrefix:Ljava/lang/String;

    return-object p0
.end method

.method public setNewTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/api/DiffCommand;
    .registers 2

    .line 181
    iput-object p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->newTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    return-object p0
.end method

.method public setOldTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/api/DiffCommand;
    .registers 2

    .line 169
    iput-object p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->oldTree:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    return-object p0
.end method

.method public setOutputStream(Ljava/io/OutputStream;)Lorg/eclipse/jgit/api/DiffCommand;
    .registers 2

    .line 205
    iput-object p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->out:Ljava/io/OutputStream;

    return-object p0
.end method

.method public setPathFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/api/DiffCommand;
    .registers 2

    .line 157
    iput-object p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/DiffCommand;
    .registers 2

    if-nez p1, :cond_4

    .line 256
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 258
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setShowNameAndStatusOnly(Z)Lorg/eclipse/jgit/api/DiffCommand;
    .registers 2

    .line 193
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->showNameAndStatusOnly:Z

    return-object p0
.end method

.method public setSourcePrefix(Ljava/lang/String;)Lorg/eclipse/jgit/api/DiffCommand;
    .registers 2

    .line 229
    iput-object p1, p0, Lorg/eclipse/jgit/api/DiffCommand;->sourcePrefix:Ljava/lang/String;

    return-object p0
.end method
