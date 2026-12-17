###### Class org.eclipse.jgit.internal.storage.dfs.DfsRepositoryBuilder (org.eclipse.jgit.internal.storage.dfs.DfsRepositoryBuilder)
.class public abstract Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;
.super Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
.source "DfsRepositoryBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<B:",
        "Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;",
        "R:",
        "Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;",
        ">",
        "Lorg/eclipse/jgit/lib/BaseRepositoryBuilder<",
        "TB;TR;>;"
    }
.end annotation


# instance fields
.field private readerOptions:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

.field private repoDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public addAlternateObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    .line 119
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 120
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unsupportedAlternates:Ljava/lang/String;

    .line 119
    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic addAlternateObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->addAlternateObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public abstract build()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public bridge synthetic build()Lorg/eclipse/jgit/lib/Repository;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->build()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v0

    return-object v0
.end method

.method public getReaderOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;
    .registers 2

    .line 39
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->readerOptions:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    return-object v0
.end method

.method public getRepositoryDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;
    .registers 2

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->repoDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    return-object v0
.end method

.method public setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    if-nez p1, :cond_9

    .line 105
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    return-object p1

    .line 104
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public bridge synthetic setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setIndexFile(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    if-nez p1, :cond_9

    .line 136
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    return-object p1

    .line 135
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public bridge synthetic setIndexFile(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->setIndexFile(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    if-nez p1, :cond_9

    .line 113
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    return-object p1

    .line 112
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public bridge synthetic setObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->setObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setReaderOptions(Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;",
            ")TB;"
        }
    .end annotation

    .line 50
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->readerOptions:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    .line 51
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    return-object p1
.end method

.method public setRepositoryDescription(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;",
            ")TB;"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->repoDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    .line 72
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    return-object p1
.end method

.method public setWorkTree(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    if-nez p1, :cond_9

    .line 128
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    return-object p1

    .line 127
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public bridge synthetic setWorkTree(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->setWorkTree(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setup()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-super {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setup()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 79
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->getReaderOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    move-result-object v0

    if-nez v0, :cond_11

    .line 80
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;-><init>()V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->setReaderOptions(Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    .line 81
    :cond_11
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->getRepositoryDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    move-result-object v0

    if-nez v0, :cond_1f

    .line 82
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;-><init>()V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->setRepositoryDescription(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    .line 83
    :cond_1f
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    return-object v0
.end method

.method public bridge synthetic setup()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->setup()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    move-result-object v0

    return-object v0
.end method
