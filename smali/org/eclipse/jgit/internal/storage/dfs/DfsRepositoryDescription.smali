###### Class org.eclipse.jgit.internal.storage.dfs.DfsRepositoryDescription (org.eclipse.jgit.internal.storage.dfs.DfsRepositoryDescription)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;
.super Ljava/lang/Object;
.source "DfsRepositoryDescription.java"


# instance fields
.field private final repositoryName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->repositoryName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 56
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    .line 57
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->getRepositoryName()Ljava/lang/String;

    move-result-object v0

    .line 58
    move-object v2, p1

    check-cast v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->getRepositoryName()Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_17

    .line 59
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_1a

    :cond_17
    if-ne p0, p1, :cond_1a

    const/4 v1, 0x1

    :cond_1a
    :goto_1a
    return v1
.end method

.method public getRepositoryName()Ljava/lang/String;
    .registers 2

    .line 42
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->repositoryName:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 48
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->getRepositoryName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 49
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->getRepositoryName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0

    .line 50
    :cond_f
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DfsRepositoryDescription["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->getRepositoryName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
