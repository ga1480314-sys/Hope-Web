###### Class org.eclipse.jgit.api.RemoteRemoveCommand (org.eclipse.jgit.api.RemoteRemoveCommand)
.class public Lorg/eclipse/jgit/api/RemoteRemoveCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "RemoteRemoveCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/transport/RemoteConfig;",
        ">;"
    }
.end annotation


# instance fields
.field private remoteName:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 46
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RemoteRemoveCommand;->call()Lorg/eclipse/jgit/transport/RemoteConfig;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/transport/RemoteConfig;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 82
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RemoteRemoveCommand;->checkCallable()V

    .line 85
    :try_start_3
    iget-object v0, p0, Lorg/eclipse/jgit/api/RemoteRemoveCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    .line 86
    new-instance v1, Lorg/eclipse/jgit/transport/RemoteConfig;

    iget-object v2, p0, Lorg/eclipse/jgit/api/RemoteRemoveCommand;->remoteName:Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    const-string v2, "remote"

    .line 87
    iget-object v3, p0, Lorg/eclipse/jgit/api/RemoteRemoveCommand;->remoteName:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->unsetSection(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_1a} :catch_1d
    .catch Ljava/net/URISyntaxException; {:try_start_3 .. :try_end_1a} :catch_1b

    return-object v1

    :catch_1b
    move-exception v0

    goto :goto_1e

    :catch_1d
    move-exception v0

    .line 91
    :goto_1e
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 58
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoteRemoveCommand;->remoteName:Ljava/lang/String;

    return-void
.end method

.method public setRemoteName(Ljava/lang/String;)Lorg/eclipse/jgit/api/RemoteRemoveCommand;
    .registers 2

    .line 70
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoteRemoveCommand;->remoteName:Ljava/lang/String;

    return-object p0
.end method
