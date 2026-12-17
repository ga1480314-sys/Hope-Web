###### Class org.eclipse.jgit.api.RemoteAddCommand (org.eclipse.jgit.api.RemoteAddCommand)
.class public Lorg/eclipse/jgit/api/RemoteAddCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "RemoteAddCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/transport/RemoteConfig;",
        ">;"
    }
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field private uri:Lorg/eclipse/jgit/transport/URIish;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 48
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RemoteAddCommand;->call()Lorg/eclipse/jgit/transport/RemoteConfig;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/transport/RemoteConfig;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RemoteAddCommand;->checkCallable()V

    .line 88
    :try_start_3
    iget-object v0, p0, Lorg/eclipse/jgit/api/RemoteAddCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    .line 89
    new-instance v1, Lorg/eclipse/jgit/transport/RemoteConfig;

    iget-object v2, p0, Lorg/eclipse/jgit/api/RemoteAddCommand;->name:Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    .line 91
    new-instance v2, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v2}, Lorg/eclipse/jgit/transport/RefSpec;-><init>()V

    const/4 v3, 0x1

    .line 92
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/transport/RefSpec;->setForceUpdate(Z)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v2

    const-string v3, "refs/heads/*"

    .line 94
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "refs/remotes/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lorg/eclipse/jgit/api/RemoteAddCommand;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/*"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 93
    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/transport/RefSpec;->setSourceDestination(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v2

    .line 95
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;->addFetchRefSpec(Lorg/eclipse/jgit/transport/RefSpec;)Z

    .line 97
    iget-object v2, p0, Lorg/eclipse/jgit/api/RemoteAddCommand;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;->addURI(Lorg/eclipse/jgit/transport/URIish;)Z

    .line 99
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/transport/RemoteConfig;->update(Lorg/eclipse/jgit/lib/Config;)V

    .line 100
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V
    :try_end_45
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_45} :catch_48
    .catch Ljava/net/URISyntaxException; {:try_start_3 .. :try_end_45} :catch_46

    return-object v1

    :catch_46
    move-exception v0

    goto :goto_49

    :catch_48
    move-exception v0

    .line 103
    :goto_49
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/RemoteAddCommand;
    .registers 2

    .line 60
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoteAddCommand;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setUri(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/api/RemoteAddCommand;
    .registers 2

    .line 73
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoteAddCommand;->uri:Lorg/eclipse/jgit/transport/URIish;

    return-object p0
.end method
