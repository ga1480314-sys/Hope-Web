###### Class org.eclipse.jgit.api.InitCommand (org.eclipse.jgit.api.InitCommand)
.class public Lorg/eclipse/jgit/api/InitCommand;
.super Ljava/lang/Object;
.source "InitCommand.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lorg/eclipse/jgit/api/Git;",
        ">;"
    }
.end annotation


# instance fields
.field private bare:Z

.field private directory:Ljava/io/File;

.field private fs:Lorg/eclipse/jgit/util/FS;

.field private gitDir:Ljava/io/File;

.field private initialBranch:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static validateDirs(Ljava/io/File;Ljava/io/File;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    if-eqz p0, :cond_45

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz p2, :cond_26

    if-eqz p1, :cond_45

    .line 154
    invoke-virtual {p1, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_10

    goto :goto_45

    .line 155
    :cond_10
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 156
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->initFailedBareRepoDifferentDirs:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    aput-object p0, v2, v0

    .line 155
    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_26
    if-eqz p1, :cond_45

    .line 159
    invoke-virtual {p1, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2f

    goto :goto_45

    .line 160
    :cond_2f
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 161
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->initFailedNonBareRepoSameDirs:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    aput-object p0, v2, v0

    .line 160
    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_45
    :goto_45
    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/InitCommand;->call()Lorg/eclipse/jgit/api/Git;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/api/Git;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 58
    :try_start_0
    new-instance v0, Lorg/eclipse/jgit/lib/RepositoryBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;-><init>()V

    .line 59
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/InitCommand;->bare:Z

    if-eqz v1, :cond_c

    .line 60
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setBare()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 61
    :cond_c
    iget-object v1, p0, Lorg/eclipse/jgit/api/InitCommand;->fs:Lorg/eclipse/jgit/util/FS;

    if-eqz v1, :cond_13

    .line 62
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setFS(Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 64
    :cond_13
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->readEnvironment()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 65
    iget-object v1, p0, Lorg/eclipse/jgit/api/InitCommand;->gitDir:Ljava/io/File;

    if-eqz v1, :cond_1e

    .line 66
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    goto :goto_24

    .line 68
    :cond_1e
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/api/InitCommand;->gitDir:Ljava/io/File;

    .line 69
    :goto_24
    iget-object v1, p0, Lorg/eclipse/jgit/api/InitCommand;->directory:Ljava/io/File;
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_26} :catch_c0
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_0 .. :try_end_26} :catch_be

    const-string v2, ".git"

    if-eqz v1, :cond_44

    .line 70
    :try_start_2a
    iget-boolean v3, p0, Lorg/eclipse/jgit/api/InitCommand;->bare:Z

    if-eqz v3, :cond_32

    .line 71
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    goto :goto_85

    .line 73
    :cond_32
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setWorkTree(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 74
    iget-object v1, p0, Lorg/eclipse/jgit/api/InitCommand;->gitDir:Ljava/io/File;

    if-nez v1, :cond_85

    .line 75
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lorg/eclipse/jgit/api/InitCommand;->directory:Ljava/io/File;

    invoke-direct {v1, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    goto :goto_85

    .line 77
    :cond_44
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v1
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_48} :catch_c0
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_2a .. :try_end_48} :catch_be

    const-string v3, "."

    const-string v4, "user.dir"

    if-nez v1, :cond_6d

    .line 78
    :try_start_4e
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    .line 79
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/util/SystemReader;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_59

    goto :goto_5a

    :cond_59
    move-object v3, v1

    .line 82
    :goto_5a
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 83
    iget-boolean v3, p0, Lorg/eclipse/jgit/api/InitCommand;->bare:Z

    if-nez v3, :cond_69

    .line 84
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v3

    .line 85
    :cond_69
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    goto :goto_85

    .line 88
    :cond_6d
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/InitCommand;->bare:Z

    if-nez v1, :cond_85

    .line 89
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/util/SystemReader;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7c

    goto :goto_7d

    :cond_7c
    move-object v3, v1

    .line 93
    :goto_7d
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setWorkTree(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 96
    :cond_85
    :goto_85
    iget-object v1, p0, Lorg/eclipse/jgit/api/InitCommand;->initialBranch:Ljava/lang/String;

    invoke-static {v1}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9f

    .line 97
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/SystemReader;->getUserConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    const-string v2, "init"

    const-string v3, "defaultbranch"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_a1

    .line 100
    :cond_9f
    iget-object v1, p0, Lorg/eclipse/jgit/api/InitCommand;->initialBranch:Ljava/lang/String;

    .line 96
    :goto_a1
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setInitialBranch(Ljava/lang/String;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 101
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->build()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectDatabase;->exists()Z

    move-result v1

    if-nez v1, :cond_b7

    .line 103
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/InitCommand;->bare:Z

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->create(Z)V

    .line 104
    :cond_b7
    new-instance v1, Lorg/eclipse/jgit/api/Git;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;Z)V
    :try_end_bd
    .catch Ljava/io/IOException; {:try_start_4e .. :try_end_bd} :catch_c0
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_4e .. :try_end_bd} :catch_be

    return-object v1

    :catch_be
    move-exception v0

    goto :goto_c1

    :catch_c0
    move-exception v0

    .line 106
    :goto_c1
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setBare(Z)Lorg/eclipse/jgit/api/InitCommand;
    .registers 4

    .line 180
    iget-object v0, p0, Lorg/eclipse/jgit/api/InitCommand;->directory:Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/api/InitCommand;->gitDir:Ljava/io/File;

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/api/InitCommand;->validateDirs(Ljava/io/File;Ljava/io/File;Z)V

    .line 181
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/InitCommand;->bare:Z

    return-object p0
.end method

.method public setDirectory(Ljava/io/File;)Lorg/eclipse/jgit/api/InitCommand;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/api/InitCommand;->gitDir:Ljava/io/File;

    iget-boolean v1, p0, Lorg/eclipse/jgit/api/InitCommand;->bare:Z

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/api/InitCommand;->validateDirs(Ljava/io/File;Ljava/io/File;Z)V

    .line 126
    iput-object p1, p0, Lorg/eclipse/jgit/api/InitCommand;->directory:Ljava/io/File;

    return-object p0
.end method

.method public setFs(Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/api/InitCommand;
    .registers 2

    .line 195
    iput-object p1, p0, Lorg/eclipse/jgit/api/InitCommand;->fs:Lorg/eclipse/jgit/util/FS;

    return-object p0
.end method

.method public setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/api/InitCommand;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lorg/eclipse/jgit/api/InitCommand;->directory:Ljava/io/File;

    iget-boolean v1, p0, Lorg/eclipse/jgit/api/InitCommand;->bare:Z

    invoke-static {v0, p1, v1}, Lorg/eclipse/jgit/api/InitCommand;->validateDirs(Ljava/io/File;Ljava/io/File;Z)V

    .line 146
    iput-object p1, p0, Lorg/eclipse/jgit/api/InitCommand;->gitDir:Ljava/io/File;

    return-object p0
.end method

.method public setInitialBranch(Ljava/lang/String;)Lorg/eclipse/jgit/api/InitCommand;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/InvalidRefNameException;
        }
    .end annotation

    .line 214
    iput-object p1, p0, Lorg/eclipse/jgit/api/InitCommand;->initialBranch:Ljava/lang/String;

    return-object p0
.end method
