###### Class org.eclipse.jgit.storage.file.FileRepositoryBuilder (org.eclipse.jgit.storage.file.FileRepositoryBuilder)
.class public Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;
.super Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
.source "FileRepositoryBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/lib/BaseRepositoryBuilder<",
        "Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;",
        "Lorg/eclipse/jgit/lib/Repository;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;-><init>()V

    return-void
.end method

.method public static create(Ljava/io/File;)Lorg/eclipse/jgit/lib/Repository;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    new-instance v0, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;-><init>()V

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;->readEnvironment()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;

    .line 75
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;->build()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public build()Lorg/eclipse/jgit/lib/Repository;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;->setup()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;-><init>(Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;)V

    .line 56
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;->isMustExist()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->exists()Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_24

    .line 57
    :cond_1a
    new-instance v0, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;-><init>(Ljava/io/File;)V

    throw v0

    :cond_24
    :goto_24
    return-object v0
.end method
