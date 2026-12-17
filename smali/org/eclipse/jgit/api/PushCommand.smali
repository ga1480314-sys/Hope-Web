###### Class org.eclipse.jgit.api.PushCommand (org.eclipse.jgit.api.PushCommand)
.class public Lorg/eclipse/jgit/api/PushCommand;
.super Lorg/eclipse/jgit/api/TransportCommand;
.source "PushCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/TransportCommand<",
        "Lorg/eclipse/jgit/api/PushCommand;",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/transport/PushResult;",
        ">;>;"
    }
.end annotation


# instance fields
.field private atomic:Z

.field private dryRun:Z

.field private force:Z

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private out:Ljava/io/OutputStream;

.field private pushOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private receivePack:Ljava/lang/String;

.field private final refLeaseSpecs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RefLeaseSpec;",
            ">;"
        }
    .end annotation
.end field

.field private final refSpecs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation
.end field

.field private remote:Ljava/lang/String;

.field private thin:Z


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 83
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/TransportCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p1, "origin"

    .line 55
    iput-object p1, p0, Lorg/eclipse/jgit/api/PushCommand;->remote:Ljava/lang/String;

    .line 61
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/api/PushCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    const-string p1, "git-receive-pack"

    .line 63
    iput-object p1, p0, Lorg/eclipse/jgit/api/PushCommand;->receivePack:Ljava/lang/String;

    const/4 p1, 0x0

    .line 68
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/PushCommand;->thin:Z

    .line 84
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    .line 85
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/PushCommand;->refLeaseSpecs:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/String;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 4

    const/16 v0, 0x3a

    .line 380
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_13

    .line 381
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    new-instance v1, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 385
    :cond_13
    :try_start_13
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_19} :catch_1f

    if-eqz p1, :cond_1e

    .line 392
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/PushCommand;->add(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/api/PushCommand;

    :cond_1e
    :goto_1e
    return-object p0

    :catch_1f
    move-exception p1

    .line 387
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 388
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfPushCommand:Ljava/lang/String;

    .line 387
    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public add(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 4

    .line 366
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    new-instance v1, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public call()Ljava/lang/Iterable;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/transport/PushResult;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/InvalidRemoteException;,
            Lorg/eclipse/jgit/api/errors/TransportException;
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 105
    :try_start_b
    iget-object v3, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 106
    new-instance v3, Lorg/eclipse/jgit/transport/RemoteConfig;

    iget-object v4, p0, Lorg/eclipse/jgit/api/PushCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v4

    .line 107
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->getRemote()Ljava/lang/String;

    move-result-object v5

    .line 106
    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/transport/RemoteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    .line 108
    iget-object v4, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteConfig;->getPushRefSpecs()Ljava/util/List;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 110
    :cond_2b
    iget-object v3, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_55

    .line 111
    iget-object v3, p0, Lorg/eclipse/jgit/api/PushCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v4, "HEAD"

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    if-eqz v3, :cond_55

    .line 112
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v4

    if-eqz v4, :cond_55

    .line 113
    iget-object v4, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    new-instance v5, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    :cond_55
    iget-boolean v3, p0, Lorg/eclipse/jgit/api/PushCommand;->force:Z

    if-eqz v3, :cond_75

    move v3, v1

    .line 117
    :goto_5a
    iget-object v4, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_63

    goto :goto_75

    .line 118
    :cond_63
    iget-object v4, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-virtual {v5, v2}, Lorg/eclipse/jgit/transport/RefSpec;->setForceUpdate(Z)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_5a

    .line 122
    :cond_75
    :goto_75
    iget-object v3, p0, Lorg/eclipse/jgit/api/PushCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v4, p0, Lorg/eclipse/jgit/api/PushCommand;->remote:Ljava/lang/String;

    sget-object v5, Lorg/eclipse/jgit/transport/Transport$Operation;->PUSH:Lorg/eclipse/jgit/transport/Transport$Operation;

    invoke-static {v3, v4, v5}, Lorg/eclipse/jgit/transport/Transport;->openAll(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/transport/Transport$Operation;)Ljava/util/List;

    move-result-object v3

    .line 124
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_83
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_8a

    return-object v0

    :cond_8a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/transport/Transport;

    .line 125
    iget-boolean v5, p0, Lorg/eclipse/jgit/api/PushCommand;->thin:Z

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/Transport;->setPushThin(Z)V

    .line 126
    iget-boolean v5, p0, Lorg/eclipse/jgit/api/PushCommand;->atomic:Z

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/Transport;->setPushAtomic(Z)V

    .line 127
    iget-object v5, p0, Lorg/eclipse/jgit/api/PushCommand;->receivePack:Ljava/lang/String;

    if-eqz v5, :cond_a1

    .line 128
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/Transport;->setOptionReceivePack(Ljava/lang/String;)V

    .line 129
    :cond_a1
    iget-boolean v5, p0, Lorg/eclipse/jgit/api/PushCommand;->dryRun:Z

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/Transport;->setDryRun(Z)V

    .line 130
    iget-object v5, p0, Lorg/eclipse/jgit/api/PushCommand;->pushOptions:Ljava/util/List;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/Transport;->setPushOptions(Ljava/util/List;)V

    .line 131
    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/api/PushCommand;->configure(Lorg/eclipse/jgit/transport/Transport;)Lorg/eclipse/jgit/api/GitCommand;

    .line 134
    iget-object v5, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    iget-object v6, p0, Lorg/eclipse/jgit/api/PushCommand;->refLeaseSpecs:Ljava/util/Map;

    invoke-virtual {v4, v5, v6}, Lorg/eclipse/jgit/transport/Transport;->findRemoteRefUpdatesFor(Ljava/util/Collection;Ljava/util/Map;)Ljava/util/Collection;

    move-result-object v5
    :try_end_b6
    .catch Ljava/net/URISyntaxException; {:try_start_b .. :try_end_b6} :catch_111
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_b .. :try_end_b6} :catch_106
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_b .. :try_end_b6} :catch_f9
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b6} :catch_ec

    .line 137
    :try_start_b6
    iget-object v6, p0, Lorg/eclipse/jgit/api/PushCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    iget-object v7, p0, Lorg/eclipse/jgit/api/PushCommand;->out:Ljava/io/OutputStream;

    invoke-virtual {v4, v6, v5, v7}, Lorg/eclipse/jgit/transport/Transport;->push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/io/OutputStream;)Lorg/eclipse/jgit/transport/PushResult;

    move-result-object v5

    .line 138
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_c1
    .catch Lorg/eclipse/jgit/errors/TooLargePackException; {:try_start_b6 .. :try_end_c1} :catch_dd
    .catch Lorg/eclipse/jgit/errors/TooLargeObjectInPackException; {:try_start_b6 .. :try_end_c1} :catch_d2
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_b6 .. :try_end_c1} :catch_c7
    .catchall {:try_start_b6 .. :try_end_c1} :catchall_c5

    .line 150
    :try_start_c1
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/Transport;->close()V
    :try_end_c4
    .catch Ljava/net/URISyntaxException; {:try_start_c1 .. :try_end_c4} :catch_111
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_c1 .. :try_end_c4} :catch_106
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_c1 .. :try_end_c4} :catch_f9
    .catch Ljava/io/IOException; {:try_start_c1 .. :try_end_c4} :catch_ec

    goto :goto_83

    :catchall_c5
    move-exception v0

    goto :goto_e8

    :catch_c7
    move-exception v0

    .line 147
    :try_start_c8
    new-instance v3, Lorg/eclipse/jgit/api/errors/TransportException;

    .line 148
    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/TransportException;->getMessage()Ljava/lang/String;

    move-result-object v5

    .line 147
    invoke-direct {v3, v5, v0}, Lorg/eclipse/jgit/api/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :catch_d2
    move-exception v0

    .line 144
    new-instance v3, Lorg/eclipse/jgit/api/errors/TooLargeObjectInPackException;

    .line 145
    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/TooLargeObjectInPackException;->getMessage()Ljava/lang/String;

    move-result-object v5

    .line 144
    invoke-direct {v3, v5, v0}, Lorg/eclipse/jgit/api/errors/TooLargeObjectInPackException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :catch_dd
    move-exception v0

    .line 141
    new-instance v3, Lorg/eclipse/jgit/api/errors/TooLargePackException;

    .line 142
    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/TooLargePackException;->getMessage()Ljava/lang/String;

    move-result-object v5

    .line 141
    invoke-direct {v3, v5, v0}, Lorg/eclipse/jgit/api/errors/TooLargePackException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
    :try_end_e8
    .catchall {:try_start_c8 .. :try_end_e8} :catchall_c5

    .line 150
    :goto_e8
    :try_start_e8
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/Transport;->close()V

    .line 151
    throw v0
    :try_end_ec
    .catch Ljava/net/URISyntaxException; {:try_start_e8 .. :try_end_ec} :catch_111
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_e8 .. :try_end_ec} :catch_106
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_e8 .. :try_end_ec} :catch_f9
    .catch Ljava/io/IOException; {:try_start_e8 .. :try_end_ec} :catch_ec

    :catch_ec
    move-exception v0

    .line 166
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 167
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfPushCommand:Ljava/lang/String;

    .line 166
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_f9
    move-exception v0

    .line 162
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 163
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfPushCommand:Ljava/lang/String;

    .line 162
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_106
    move-exception v0

    .line 159
    new-instance v1, Lorg/eclipse/jgit/api/errors/TransportException;

    .line 160
    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/TransportException;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 159
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_111
    move-exception v0

    .line 155
    new-instance v3, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;

    .line 156
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidRemote:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/api/PushCommand;->remote:Ljava/lang/String;

    aput-object v5, v2, v1

    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 155
    invoke-direct {v3, v1, v0}, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->call()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public getProgressMonitor()Lorg/eclipse/jgit/lib/ProgressMonitor;
    .registers 2

    .line 240
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object v0
.end method

.method public getPushOptions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 511
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->pushOptions:Ljava/util/List;

    return-object v0
.end method

.method public getReceivePack()Ljava/lang/String;
    .registers 2

    .line 222
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->receivePack:Ljava/lang/String;

    return-object v0
.end method

.method public getRefLeaseSpecs()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefLeaseSpec;",
            ">;"
        }
    .end annotation

    .line 268
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/api/PushCommand;->refLeaseSpecs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getRefSpecs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation

    .line 308
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    return-object v0
.end method

.method public getRemote()Ljava/lang/String;
    .registers 2

    .line 196
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->remote:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeout()I
    .registers 2

    .line 231
    iget v0, p0, Lorg/eclipse/jgit/api/PushCommand;->timeout:I

    return v0
.end method

.method public isAtomic()Z
    .registers 2

    .line 450
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/PushCommand;->atomic:Z

    return v0
.end method

.method public isDryRun()Z
    .registers 2

    .line 403
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/PushCommand;->dryRun:Z

    return v0
.end method

.method public isForce()Z
    .registers 2

    .line 475
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/PushCommand;->force:Z

    return v0
.end method

.method public isThin()Z
    .registers 2

    .line 424
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/PushCommand;->thin:Z

    return v0
.end method

.method public setAtomic(Z)Lorg/eclipse/jgit/api/PushCommand;
    .registers 2

    .line 464
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    .line 465
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/PushCommand;->atomic:Z

    return-object p0
.end method

.method public setDryRun(Z)Lorg/eclipse/jgit/api/PushCommand;
    .registers 2

    .line 413
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    .line 414
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/PushCommand;->dryRun:Z

    return-object p0
.end method

.method public setForce(Z)Lorg/eclipse/jgit/api/PushCommand;
    .registers 2

    .line 486
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    .line 487
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/PushCommand;->force:Z

    return-object p0
.end method

.method public setOutputStream(Ljava/io/OutputStream;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 2

    .line 500
    iput-object p1, p0, Lorg/eclipse/jgit/api/PushCommand;->out:Ljava/io/OutputStream;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 2

    .line 253
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    if-nez p1, :cond_7

    .line 255
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 257
    :cond_7
    iput-object p1, p0, Lorg/eclipse/jgit/api/PushCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setPushAll()Lorg/eclipse/jgit/api/PushCommand;
    .registers 3

    .line 344
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    sget-object v1, Lorg/eclipse/jgit/transport/Transport;->REFSPEC_PUSH_ALL:Lorg/eclipse/jgit/transport/RefSpec;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public setPushOptions(Ljava/util/List;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/api/PushCommand;"
        }
    .end annotation

    .line 523
    iput-object p1, p0, Lorg/eclipse/jgit/api/PushCommand;->pushOptions:Ljava/util/List;

    return-object p0
.end method

.method public setPushTags()Lorg/eclipse/jgit/api/PushCommand;
    .registers 3

    .line 354
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    sget-object v1, Lorg/eclipse/jgit/transport/Transport;->REFSPEC_TAGS:Lorg/eclipse/jgit/transport/RefSpec;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public setReceivePack(Ljava/lang/String;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 2

    .line 211
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    .line 212
    iput-object p1, p0, Lorg/eclipse/jgit/api/PushCommand;->receivePack:Ljava/lang/String;

    return-object p0
.end method

.method public setRefLeaseSpecs(Ljava/util/List;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefLeaseSpec;",
            ">;)",
            "Lorg/eclipse/jgit/api/PushCommand;"
        }
    .end annotation

    .line 294
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    .line 295
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->refLeaseSpecs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 296
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_13

    return-object p0

    :cond_13
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/RefLeaseSpec;

    .line 297
    iget-object v1, p0, Lorg/eclipse/jgit/api/PushCommand;->refLeaseSpecs:Ljava/util/Map;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RefLeaseSpec;->getRef()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c
.end method

.method public varargs setRefLeaseSpecs([Lorg/eclipse/jgit/transport/RefLeaseSpec;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 2

    .line 281
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/PushCommand;->setRefLeaseSpecs(Ljava/util/List;)Lorg/eclipse/jgit/api/PushCommand;

    move-result-object p1

    return-object p1
.end method

.method public setRefSpecs(Ljava/util/List;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)",
            "Lorg/eclipse/jgit/api/PushCommand;"
        }
    .end annotation

    .line 332
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    .line 333
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 334
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public varargs setRefSpecs([Lorg/eclipse/jgit/transport/RefSpec;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 3

    .line 318
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    .line 319
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 320
    iget-object v0, p0, Lorg/eclipse/jgit/api/PushCommand;->refSpecs:Ljava/util/List;

    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-object p0
.end method

.method public setRemote(Ljava/lang/String;)Lorg/eclipse/jgit/api/PushCommand;
    .registers 2

    .line 185
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    .line 186
    iput-object p1, p0, Lorg/eclipse/jgit/api/PushCommand;->remote:Ljava/lang/String;

    return-object p0
.end method

.method public setThin(Z)Lorg/eclipse/jgit/api/PushCommand;
    .registers 2

    .line 437
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PushCommand;->checkCallable()V

    .line 438
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/PushCommand;->thin:Z

    return-object p0
.end method
