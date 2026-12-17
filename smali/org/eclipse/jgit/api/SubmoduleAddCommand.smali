###### Class org.eclipse.jgit.api.SubmoduleAddCommand (org.eclipse.jgit.api.SubmoduleAddCommand)
.class public Lorg/eclipse/jgit/api/SubmoduleAddCommand;
.super Lorg/eclipse/jgit/api/TransportCommand;
.source "SubmoduleAddCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/TransportCommand<",
        "Lorg/eclipse/jgit/api/SubmoduleAddCommand;",
        "Lorg/eclipse/jgit/lib/Repository;",
        ">;"
    }
.end annotation


# instance fields
.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private name:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 62
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/TransportCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->call()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/lib/Repository;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 140
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->checkCallable()V

    .line 141
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->path:Ljava/lang/String;

    if-eqz v0, :cond_153

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_153

    .line 143
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->uri:Ljava/lang/String;

    if-eqz v0, :cond_147

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_147

    .line 145
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->name:Ljava/lang/String;

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_25

    .line 147
    :cond_21
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->path:Ljava/lang/String;

    iput-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->name:Ljava/lang/String;

    .line 151
    :cond_25
    :try_start_25
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->name:Ljava/lang/String;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator;->assertValidSubmoduleName(Ljava/lang/String;)V

    .line 152
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->path:Ljava/lang/String;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator;->assertValidSubmodulePath(Ljava/lang/String;)V

    .line 153
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->uri:Ljava/lang/String;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator;->assertValidSubmoduleUri(Ljava/lang/String;)V
    :try_end_34
    .catch Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException; {:try_start_25 .. :try_end_34} :catch_13c

    .line 159
    :try_start_34
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->submoduleExists()Z

    move-result v0
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_38} :catch_131

    if-nez v0, :cond_119

    .line 168
    :try_start_3a
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->uri:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getSubmoduleRemoteUrl(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_42} :catch_10e

    .line 173
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->path:Ljava/lang/String;

    invoke-static {v1, v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getSubmoduleDirectory(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 174
    invoke-static {}, Lorg/eclipse/jgit/api/Git;->cloneRepository()Lorg/eclipse/jgit/api/CloneCommand;

    move-result-object v2

    .line 175
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->configure(Lorg/eclipse/jgit/api/TransportCommand;)Lorg/eclipse/jgit/api/GitCommand;

    .line 176
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/api/CloneCommand;->setDirectory(Ljava/io/File;)Lorg/eclipse/jgit/api/CloneCommand;

    .line 177
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v4

    const-string v5, "modules"

    .line 178
    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v4, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->path:Ljava/lang/String;

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 177
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/api/CloneCommand;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/api/CloneCommand;

    .line 179
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/api/CloneCommand;->setURI(Ljava/lang/String;)Lorg/eclipse/jgit/api/CloneCommand;

    .line 180
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    if-eqz v1, :cond_75

    .line 181
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/api/CloneCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/CloneCommand;

    :cond_75
    const/4 v1, 0x0

    .line 183
    :try_start_76
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/CloneCommand;->call()Lorg/eclipse/jgit/api/Git;

    move-result-object v2
    :try_end_7a
    .catchall {:try_start_76 .. :try_end_7a} :catchall_104

    .line 184
    :try_start_7a
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3

    .line 185
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->incrementOpen()V
    :try_end_81
    .catchall {:try_start_7a .. :try_end_81} :catchall_fc

    if-eqz v2, :cond_86

    .line 186
    :try_start_83
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_104

    .line 189
    :cond_86
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    .line 190
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->name:Ljava/lang/String;

    const-string v4, "submodule"

    const-string v5, "url"

    invoke-virtual {v1, v4, v2, v5, v0}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    :try_start_95
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_95 .. :try_end_98} :catch_f1

    .line 199
    new-instance v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    new-instance v1, Ljava/io/File;

    .line 200
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v2

    const-string v6, ".gitmodules"

    invoke-direct {v1, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v2

    .line 199
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    .line 202
    :try_start_b0
    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->load()V

    .line 204
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->name:Ljava/lang/String;

    const-string v2, "path"

    iget-object v7, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->path:Ljava/lang/String;

    .line 203
    invoke-virtual {v0, v4, v1, v2, v7}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->name:Ljava/lang/String;

    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->uri:Ljava/lang/String;

    .line 205
    invoke-virtual {v0, v4, v1, v5, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->save()V
    :try_end_c6
    .catch Ljava/io/IOException; {:try_start_b0 .. :try_end_c6} :catch_e6
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_b0 .. :try_end_c6} :catch_e4

    .line 212
    new-instance v0, Lorg/eclipse/jgit/api/AddCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/AddCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 214
    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/api/AddCommand;->addFilepattern(Ljava/lang/String;)Lorg/eclipse/jgit/api/AddCommand;

    .line 216
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/AddCommand;->addFilepattern(Ljava/lang/String;)Lorg/eclipse/jgit/api/AddCommand;

    .line 218
    :try_start_d5
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/AddCommand;->call()Lorg/eclipse/jgit/dircache/DirCache;
    :try_end_d8
    .catch Lorg/eclipse/jgit/api/errors/NoFilepatternException; {:try_start_d5 .. :try_end_d8} :catch_d9

    return-object v3

    :catch_d9
    move-exception v0

    .line 220
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/errors/NoFilepatternException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_e4
    move-exception v0

    goto :goto_e7

    :catch_e6
    move-exception v0

    .line 209
    :goto_e7
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_f1
    move-exception v0

    .line 195
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catchall_fc
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_103

    .line 186
    :try_start_100
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->close()V

    :cond_103
    throw v1
    :try_end_104
    .catchall {:try_start_100 .. :try_end_104} :catchall_104

    :catchall_104
    move-exception v0

    if-eqz v1, :cond_10d

    if-eq v1, v0, :cond_10c

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_10c
    move-object v0, v1

    :cond_10d
    throw v0

    :catch_10e
    move-exception v0

    .line 170
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 160
    :cond_119
    :try_start_119
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 161
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->submoduleExists:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->path:Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 160
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_131
    .catch Ljava/io/IOException; {:try_start_119 .. :try_end_131} :catch_131

    :catch_131
    move-exception v0

    .line 163
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_13c
    move-exception v0

    .line 155
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 144
    :cond_147
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->uriNotConfigured:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 142
    :cond_153
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->pathNotConfigured:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleAddCommand;
    .registers 2

    .line 73
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleAddCommand;
    .registers 2

    .line 85
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->path:Ljava/lang/String;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/SubmoduleAddCommand;
    .registers 2

    .line 111
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setURI(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleAddCommand;
    .registers 2

    .line 97
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->uri:Ljava/lang/String;

    return-object p0
.end method

.method protected submoduleExists()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->path:Ljava/lang/String;

    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v0

    const/4 v1, 0x0

    .line 123
    :try_start_7
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->forIndex(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object v2
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_23

    .line 124
    :try_start_d
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result v0
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_1b

    if-eqz v2, :cond_1a

    .line 125
    :try_start_17
    invoke-virtual {v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_1a
    return v0

    :catchall_1b
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_22
    throw v1
    :try_end_23
    .catchall {:try_start_17 .. :try_end_23} :catchall_23

    :catchall_23
    move-exception v0

    if-eqz v1, :cond_2c

    if-eq v1, v0, :cond_2b

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2b
    move-object v0, v1

    :cond_2c
    throw v0
.end method
