###### Class org.eclipse.jgit.api.BlameCommand (org.eclipse.jgit.api.BlameCommand)
.class public Lorg/eclipse/jgit/api/BlameCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "BlameCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/blame/BlameResult;",
        ">;"
    }
.end annotation


# instance fields
.field private diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

.field private followFileRenames:Ljava/lang/Boolean;

.field private path:Ljava/lang/String;

.field private reverseEndCommits:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private startCommit:Lorg/eclipse/jgit/lib/ObjectId;

.field private textComparator:Lorg/eclipse/jgit/diff/RawTextComparator;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/BlameCommand;->call()Lorg/eclipse/jgit/blame/BlameResult;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/blame/BlameResult;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 166
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/BlameCommand;->checkCallable()V

    const/4 v0, 0x0

    .line 167
    :try_start_4
    new-instance v1, Lorg/eclipse/jgit/blame/BlameGenerator;

    iget-object v2, p0, Lorg/eclipse/jgit/api/BlameCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v3, p0, Lorg/eclipse/jgit/api/BlameCommand;->path:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/blame/BlameGenerator;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_48

    .line 168
    :try_start_d
    iget-object v2, p0, Lorg/eclipse/jgit/api/BlameCommand;->diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    if-eqz v2, :cond_14

    .line 169
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/blame/BlameGenerator;->setDiffAlgorithm(Lorg/eclipse/jgit/diff/DiffAlgorithm;)Lorg/eclipse/jgit/blame/BlameGenerator;

    .line 170
    :cond_14
    iget-object v2, p0, Lorg/eclipse/jgit/api/BlameCommand;->textComparator:Lorg/eclipse/jgit/diff/RawTextComparator;

    if-eqz v2, :cond_1b

    .line 171
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/blame/BlameGenerator;->setTextComparator(Lorg/eclipse/jgit/diff/RawTextComparator;)Lorg/eclipse/jgit/blame/BlameGenerator;

    .line 172
    :cond_1b
    iget-object v2, p0, Lorg/eclipse/jgit/api/BlameCommand;->followFileRenames:Ljava/lang/Boolean;

    if-eqz v2, :cond_26

    .line 173
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/blame/BlameGenerator;->setFollowFileRenames(Z)Lorg/eclipse/jgit/blame/BlameGenerator;

    .line 175
    :cond_26
    iget-object v2, p0, Lorg/eclipse/jgit/api/BlameCommand;->reverseEndCommits:Ljava/util/Collection;

    if-eqz v2, :cond_30

    .line 176
    iget-object v3, p0, Lorg/eclipse/jgit/api/BlameCommand;->startCommit:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v1, v3, v2}, Lorg/eclipse/jgit/blame/BlameGenerator;->reverse(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Collection;)Lorg/eclipse/jgit/blame/BlameGenerator;

    goto :goto_3b

    .line 177
    :cond_30
    iget-object v2, p0, Lorg/eclipse/jgit/api/BlameCommand;->startCommit:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v2, :cond_38

    .line 178
    invoke-virtual {v1, v0, v2}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/blame/BlameGenerator;

    goto :goto_3b

    .line 180
    :cond_38
    invoke-virtual {v1}, Lorg/eclipse/jgit/blame/BlameGenerator;->prepareHead()Lorg/eclipse/jgit/blame/BlameGenerator;

    .line 182
    :goto_3b
    invoke-virtual {v1}, Lorg/eclipse/jgit/blame/BlameGenerator;->computeBlameResult()Lorg/eclipse/jgit/blame/BlameResult;

    move-result-object v2
    :try_end_3f
    .catchall {:try_start_d .. :try_end_3f} :catchall_43

    .line 183
    :try_start_3f
    invoke-virtual {v1}, Lorg/eclipse/jgit/blame/BlameGenerator;->close()V

    return-object v2

    :catchall_43
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/blame/BlameGenerator;->close()V

    throw v0
    :try_end_48
    .catchall {:try_start_3f .. :try_end_48} :catchall_48

    :catchall_48
    move-exception v1

    if-eqz v0, :cond_51

    if-eq v0, v1, :cond_52

    :try_start_4d
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_52

    :cond_51
    move-object v0, v1

    :cond_52
    :goto_52
    throw v0
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_4d .. :try_end_53} :catch_53

    :catch_53
    move-exception v0

    .line 184
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public reverse(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Collection;)Lorg/eclipse/jgit/api/BlameCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)",
            "Lorg/eclipse/jgit/api/BlameCommand;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/BlameCommand;->startCommit:Lorg/eclipse/jgit/lib/ObjectId;

    .line 154
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lorg/eclipse/jgit/api/BlameCommand;->reverseEndCommits:Ljava/util/Collection;

    return-object p0
.end method

.method public reverse(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/BlameCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/api/BlameCommand;->reverse(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Collection;)Lorg/eclipse/jgit/api/BlameCommand;

    move-result-object p1

    return-object p1
.end method

.method public setDiffAlgorithm(Lorg/eclipse/jgit/diff/DiffAlgorithm;)Lorg/eclipse/jgit/api/BlameCommand;
    .registers 2

    .line 75
    iput-object p1, p0, Lorg/eclipse/jgit/api/BlameCommand;->diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    return-object p0
.end method

.method public setFilePath(Ljava/lang/String;)Lorg/eclipse/jgit/api/BlameCommand;
    .registers 2

    .line 63
    iput-object p1, p0, Lorg/eclipse/jgit/api/BlameCommand;->path:Ljava/lang/String;

    return-object p0
.end method

.method public setFollowFileRenames(Z)Lorg/eclipse/jgit/api/BlameCommand;
    .registers 2

    .line 116
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/BlameCommand;->followFileRenames:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setStartCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/BlameCommand;
    .registers 2

    .line 99
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/BlameCommand;->startCommit:Lorg/eclipse/jgit/lib/ObjectId;

    return-object p0
.end method

.method public setTextComparator(Lorg/eclipse/jgit/diff/RawTextComparator;)Lorg/eclipse/jgit/api/BlameCommand;
    .registers 2

    .line 87
    iput-object p1, p0, Lorg/eclipse/jgit/api/BlameCommand;->textComparator:Lorg/eclipse/jgit/diff/RawTextComparator;

    return-object p0
.end method
