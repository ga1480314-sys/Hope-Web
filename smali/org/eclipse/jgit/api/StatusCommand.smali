###### Class org.eclipse.jgit.api.StatusCommand (org.eclipse.jgit.api.StatusCommand)
.class public Lorg/eclipse/jgit/api/StatusCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "StatusCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/api/Status;",
        ">;"
    }
.end annotation


# instance fields
.field private ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

.field private paths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private progressMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private workingTreeIt:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 p1, 0x0

    .line 40
    iput-object p1, p0, Lorg/eclipse/jgit/api/StatusCommand;->paths:Ljava/util/List;

    .line 41
    iput-object p1, p0, Lorg/eclipse/jgit/api/StatusCommand;->progressMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 43
    iput-object p1, p0, Lorg/eclipse/jgit/api/StatusCommand;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    return-void
.end method


# virtual methods
.method public addPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/StatusCommand;
    .registers 3

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/api/StatusCommand;->paths:Ljava/util/List;

    if-nez v0, :cond_b

    .line 86
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/StatusCommand;->paths:Ljava/util/List;

    .line 87
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/api/StatusCommand;->paths:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/StatusCommand;->call()Lorg/eclipse/jgit/api/Status;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/api/Status;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/errors/NoWorkTreeException;
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/api/StatusCommand;->workingTreeIt:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-nez v0, :cond_d

    .line 113
    new-instance v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v1, p0, Lorg/eclipse/jgit/api/StatusCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/StatusCommand;->workingTreeIt:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 116
    :cond_d
    :try_start_d
    new-instance v0, Lorg/eclipse/jgit/lib/IndexDiff;

    iget-object v1, p0, Lorg/eclipse/jgit/api/StatusCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v2, "HEAD"

    iget-object v3, p0, Lorg/eclipse/jgit/api/StatusCommand;->workingTreeIt:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/lib/IndexDiff;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    .line 117
    iget-object v1, p0, Lorg/eclipse/jgit/api/StatusCommand;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-eqz v1, :cond_1f

    .line 118
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/IndexDiff;->setIgnoreSubmoduleMode(Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;)V

    .line 119
    :cond_1f
    iget-object v1, p0, Lorg/eclipse/jgit/api/StatusCommand;->paths:Ljava/util/List;

    if-eqz v1, :cond_2a

    .line 120
    invoke-static {v1}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/IndexDiff;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 121
    :cond_2a
    iget-object v1, p0, Lorg/eclipse/jgit/api/StatusCommand;->progressMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    if-nez v1, :cond_32

    .line 122
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->diff()Z

    goto :goto_38

    :cond_32
    const-string v2, ""

    const/4 v3, 0x0

    .line 124
    invoke-virtual {v0, v1, v3, v3, v2}, Lorg/eclipse/jgit/lib/IndexDiff;->diff(Lorg/eclipse/jgit/lib/ProgressMonitor;IILjava/lang/String;)Z

    .line 126
    :goto_38
    new-instance v1, Lorg/eclipse/jgit/api/Status;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/api/Status;-><init>(Lorg/eclipse/jgit/lib/IndexDiff;)V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_3d} :catch_3e

    return-object v1

    :catch_3e
    move-exception v0

    .line 128
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getPaths()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lorg/eclipse/jgit/api/StatusCommand;->paths:Ljava/util/List;

    return-object v0
.end method

.method public setIgnoreSubmodules(Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;)Lorg/eclipse/jgit/api/StatusCommand;
    .registers 2

    .line 65
    iput-object p1, p0, Lorg/eclipse/jgit/api/StatusCommand;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/StatusCommand;
    .registers 2

    .line 156
    iput-object p1, p0, Lorg/eclipse/jgit/api/StatusCommand;->progressMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setWorkingTreeIt(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)Lorg/eclipse/jgit/api/StatusCommand;
    .registers 2

    .line 142
    iput-object p1, p0, Lorg/eclipse/jgit/api/StatusCommand;->workingTreeIt:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    return-object p0
.end method
