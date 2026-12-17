###### Class org.eclipse.jgit.api.CleanCommand (org.eclipse.jgit.api.CleanCommand)
.class public Lorg/eclipse/jgit/api/CleanCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "CleanCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/Set<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field private directories:Z

.field private dryRun:Z

.field private force:Z

.field private ignore:Z

.field private paths:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 55
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 38
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/CleanCommand;->paths:Ljava/util/Set;

    const/4 p1, 0x1

    .line 44
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CleanCommand;->ignore:Z

    const/4 p1, 0x0

    .line 46
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CleanCommand;->force:Z

    return-void
.end method

.method private cleanPath(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/api/CleanCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 136
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_61

    .line 137
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CleanCommand;->directories:Z

    if-eqz v1, :cond_6c

    .line 139
    new-instance v1, Ljava/io/File;

    const-string v2, ".git"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x5

    const-string v3, "/"

    if-eqz v1, :cond_45

    .line 140
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CleanCommand;->force:Z

    if-eqz v1, :cond_6c

    .line 141
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CleanCommand;->dryRun:Z

    if-nez v1, :cond_30

    .line 142
    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 145
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6c

    .line 148
    :cond_45
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CleanCommand;->dryRun:Z

    if-nez v1, :cond_4c

    .line 149
    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 152
    :cond_4c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6c

    .line 156
    :cond_61
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CleanCommand;->dryRun:Z

    if-nez v1, :cond_69

    const/4 v1, 0x4

    .line 157
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 159
    :cond_69
    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_6c
    :goto_6c
    return-object p2
.end method

.method private filterFolders(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 184
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0, p1}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    .line 185
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_10

    return-object v0

    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 186
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_21

    goto :goto_9

    :cond_21
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 187
    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1a

    .line 188
    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_9
.end method

.method private filterIgnorePaths(Ljava/util/Set;Ljava/util/Set;Z)Ljava/util/Set;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 167
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/CleanCommand;->ignore:Z

    if-eqz v0, :cond_40

    .line 168
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0, p1}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    .line 169
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_14

    return-object v0

    :cond_14
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    .line 170
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_26

    goto :goto_d

    :cond_26
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p3, :cond_34

    .line 171
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3c

    :cond_34
    if-nez p3, :cond_1f

    .line 172
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 173
    :cond_3c
    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_40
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CleanCommand;->call()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Set;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NoWorkTreeException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 68
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    const/4 v1, 0x0

    .line 70
    :try_start_6
    new-instance v2, Lorg/eclipse/jgit/api/StatusCommand;

    iget-object v3, p0, Lorg/eclipse/jgit/api/CleanCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/api/StatusCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 71
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/StatusCommand;->call()Lorg/eclipse/jgit/api/Status;

    move-result-object v2

    .line 73
    new-instance v3, Ljava/util/TreeSet;

    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Status;->getUntracked()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    .line 74
    new-instance v4, Ljava/util/TreeSet;

    .line 75
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Status;->getUntrackedFolders()Ljava/util/Set;

    move-result-object v5

    .line 74
    invoke-direct {v4, v5}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    .line 77
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CleanCommand;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v5

    .line 78
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Status;->getIgnoredNotInIndex()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_33
    :goto_33
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_ae

    .line 87
    invoke-direct {p0, v3, v4}, Lorg/eclipse/jgit/api/CleanCommand;->filterFolders(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 90
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Status;->getIgnoredNotInIndex()Ljava/util/Set;

    move-result-object v5

    const/4 v6, 0x1

    .line 89
    invoke-direct {p0, v3, v5, v6}, Lorg/eclipse/jgit/api/CleanCommand;->filterIgnorePaths(Ljava/util/Set;Ljava/util/Set;Z)Ljava/util/Set;

    move-result-object v3

    .line 92
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Status;->getIgnoredNotInIndex()Ljava/util/Set;

    move-result-object v2

    const/4 v5, 0x0

    .line 91
    invoke-direct {p0, v4, v2, v5}, Lorg/eclipse/jgit/api/CleanCommand;->filterIgnorePaths(Ljava/util/Set;Ljava/util/Set;Z)Ljava/util/Set;

    move-result-object v2

    .line 94
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_53
    :goto_53
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_93

    .line 99
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5d
    :goto_5d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_61} :catch_de
    .catchall {:try_start_6 .. :try_end_61} :catchall_dc

    if-nez v3, :cond_78

    .line 106
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/CleanCommand;->dryRun:Z

    if-nez v2, :cond_77

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_77

    .line 107
    iget-object v2, p0, Lorg/eclipse/jgit/api/CleanCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v3, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    invoke-direct {v3, v1, v0}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    :cond_77
    return-object v0

    .line 99
    :cond_78
    :try_start_78
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 100
    iget-object v4, p0, Lorg/eclipse/jgit/api/CleanCommand;->paths:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8e

    iget-object v4, p0, Lorg/eclipse/jgit/api/CleanCommand;->paths:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5d

    .line 101
    :cond_8e
    invoke-direct {p0, v3, v0}, Lorg/eclipse/jgit/api/CleanCommand;->cleanPath(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    goto :goto_5d

    .line 94
    :cond_93
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 95
    iget-object v5, p0, Lorg/eclipse/jgit/api/CleanCommand;->paths:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a9

    iget-object v5, p0, Lorg/eclipse/jgit/api/CleanCommand;->paths:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_53

    .line 96
    :cond_a9
    invoke-direct {p0, v4, v0}, Lorg/eclipse/jgit/api/CleanCommand;->cleanPath(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    goto :goto_53

    .line 78
    :cond_ae
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 79
    new-instance v8, Ljava/io/File;

    iget-object v9, p0, Lorg/eclipse/jgit/api/CleanCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v9

    invoke-direct {v8, v9, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 80
    invoke-virtual {v5, v8}, Lorg/eclipse/jgit/util/FS;->isFile(Ljava/io/File;)Z

    move-result v9

    if-nez v9, :cond_d7

    invoke-virtual {v5, v8}, Lorg/eclipse/jgit/util/FS;->isSymLink(Ljava/io/File;)Z

    move-result v9

    if-eqz v9, :cond_cc

    goto :goto_d7

    .line 82
    :cond_cc
    invoke-virtual {v5, v8}, Lorg/eclipse/jgit/util/FS;->isDirectory(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_33

    .line 83
    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_33

    .line 81
    :cond_d7
    :goto_d7
    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_da
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_da} :catch_de
    .catchall {:try_start_78 .. :try_end_da} :catchall_dc

    goto/16 :goto_33

    :catchall_dc
    move-exception v2

    goto :goto_e9

    :catch_de
    move-exception v2

    .line 104
    :try_start_df
    new-instance v3, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
    :try_end_e9
    .catchall {:try_start_df .. :try_end_e9} :catchall_dc

    .line 106
    :goto_e9
    iget-boolean v3, p0, Lorg/eclipse/jgit/api/CleanCommand;->dryRun:Z

    if-nez v3, :cond_fd

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_fd

    .line 107
    iget-object v3, p0, Lorg/eclipse/jgit/api/CleanCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v4, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    invoke-direct {v4, v1, v0}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 109
    :cond_fd
    throw v2
.end method

.method public setCleanDirectories(Z)Lorg/eclipse/jgit/api/CleanCommand;
    .registers 2

    .line 242
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CleanCommand;->directories:Z

    return-object p0
.end method

.method public setDryRun(Z)Lorg/eclipse/jgit/api/CleanCommand;
    .registers 2

    .line 216
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CleanCommand;->dryRun:Z

    return-object p0
.end method

.method public setForce(Z)Lorg/eclipse/jgit/api/CleanCommand;
    .registers 2

    .line 230
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CleanCommand;->force:Z

    return-object p0
.end method

.method public setIgnore(Z)Lorg/eclipse/jgit/api/CleanCommand;
    .registers 2

    .line 255
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CleanCommand;->ignore:Z

    return-object p0
.end method

.method public setPaths(Ljava/util/Set;)Lorg/eclipse/jgit/api/CleanCommand;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/api/CleanCommand;"
        }
    .end annotation

    .line 204
    iput-object p1, p0, Lorg/eclipse/jgit/api/CleanCommand;->paths:Ljava/util/Set;

    return-object p0
.end method
