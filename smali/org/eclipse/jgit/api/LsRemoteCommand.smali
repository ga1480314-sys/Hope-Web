###### Class org.eclipse.jgit.api.LsRemoteCommand (org.eclipse.jgit.api.LsRemoteCommand)
.class public Lorg/eclipse/jgit/api/LsRemoteCommand;
.super Lorg/eclipse/jgit/api/TransportCommand;
.source "LsRemoteCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/TransportCommand<",
        "Lorg/eclipse/jgit/api/LsRemoteCommand;",
        "Ljava/util/Collection<",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;>;"
    }
.end annotation


# instance fields
.field private heads:Z

.field private remote:Ljava/lang/String;

.field private tags:Z

.field private uploadPack:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 60
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/TransportCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p1, "origin"

    .line 44
    iput-object p1, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->remote:Ljava/lang/String;

    return-void
.end method

.method private execute()Ljava/util/Map;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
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

    .line 152
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LsRemoteCommand;->checkCallable()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 154
    :try_start_6
    iget-object v3, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v3, :cond_13

    .line 155
    iget-object v3, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v4, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->remote:Ljava/lang/String;

    invoke-static {v3, v4}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object v3

    goto :goto_1e

    .line 156
    :cond_13
    new-instance v3, Lorg/eclipse/jgit/transport/URIish;

    iget-object v4, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->remote:Ljava/lang/String;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object v3
    :try_end_1e
    .catchall {:try_start_6 .. :try_end_1e} :catchall_c8

    .line 157
    :goto_1e
    :try_start_1e
    iget-object v4, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->uploadPack:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/Transport;->setOptionUploadPack(Ljava/lang/String;)V

    .line 158
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/api/LsRemoteCommand;->configure(Lorg/eclipse/jgit/transport/Transport;)Lorg/eclipse/jgit/api/GitCommand;

    .line 159
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 160
    iget-boolean v5, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->tags:Z

    if-eqz v5, :cond_39

    .line 161
    new-instance v5, Lorg/eclipse/jgit/transport/RefSpec;

    const-string v6, "refs/tags/*:refs/remotes/origin/tags/*"

    .line 162
    invoke-direct {v5, v6}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;)V

    .line 161
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 163
    :cond_39
    iget-boolean v5, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->heads:Z

    if-eqz v5, :cond_47

    .line 164
    new-instance v5, Lorg/eclipse/jgit/transport/RefSpec;

    const-string v6, "refs/heads/*:refs/remotes/origin/*"

    invoke-direct {v5, v6}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 166
    :cond_47
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V
    :try_end_4c
    .catchall {:try_start_1e .. :try_end_4c} :catchall_c1

    :try_start_4c
    new-array v6, v0, [Ljava/lang/String;

    .line 167
    invoke-virtual {v3, v4, v6}, Lorg/eclipse/jgit/transport/Transport;->openFetch(Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;

    move-result-object v6
    :try_end_52
    .catchall {:try_start_4c .. :try_end_52} :catchall_b6

    .line 168
    :try_start_52
    invoke-interface {v6}, Lorg/eclipse/jgit/transport/FetchConnection;->getRefs()Ljava/util/Collection;

    move-result-object v7

    .line 169
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_75

    .line 170
    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_60
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_67

    goto :goto_7f

    :cond_67
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/lib/Ref;

    .line 171
    invoke-interface {v7}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_60

    .line 173
    :cond_75
    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_79
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8
    :try_end_7d
    .catchall {:try_start_52 .. :try_end_7d} :catchall_af

    if-nez v8, :cond_8a

    :goto_7f
    if-eqz v6, :cond_84

    .line 180
    :try_start_81
    invoke-interface {v6}, Lorg/eclipse/jgit/transport/FetchConnection;->close()V
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_b6

    :cond_84
    if-eqz v3, :cond_89

    .line 181
    :try_start_86
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/Transport;->close()V
    :try_end_89
    .catchall {:try_start_86 .. :try_end_89} :catchall_c8

    :cond_89
    return-object v5

    .line 173
    :cond_8a
    :try_start_8a
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/eclipse/jgit/lib/Ref;

    .line 174
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_94
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_9b

    goto :goto_79

    :cond_9b
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/eclipse/jgit/transport/RefSpec;

    .line 175
    invoke-virtual {v10, v8}, Lorg/eclipse/jgit/transport/RefSpec;->matchSource(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v10

    if-eqz v10, :cond_94

    .line 176
    invoke-interface {v8}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ae
    .catchall {:try_start_8a .. :try_end_ae} :catchall_af

    goto :goto_79

    :catchall_af
    move-exception v2

    if-eqz v6, :cond_b5

    .line 180
    :try_start_b2
    invoke-interface {v6}, Lorg/eclipse/jgit/transport/FetchConnection;->close()V

    :cond_b5
    throw v2
    :try_end_b6
    .catchall {:try_start_b2 .. :try_end_b6} :catchall_b6

    :catchall_b6
    move-exception v4

    if-eqz v2, :cond_bf

    if-eq v2, v4, :cond_c0

    :try_start_bb
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_c0

    :cond_bf
    move-object v2, v4

    :cond_c0
    :goto_c0
    throw v2
    :try_end_c1
    .catchall {:try_start_bb .. :try_end_c1} :catchall_c1

    :catchall_c1
    move-exception v2

    if-eqz v3, :cond_c7

    .line 181
    :try_start_c4
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/Transport;->close()V

    :cond_c7
    throw v2
    :try_end_c8
    .catchall {:try_start_c4 .. :try_end_c8} :catchall_c8

    :catchall_c8
    move-exception v3

    if-eqz v2, :cond_d1

    if-eq v2, v3, :cond_d2

    :try_start_cd
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_d2

    :cond_d1
    move-object v2, v3

    :cond_d2
    :goto_d2
    throw v2
    :try_end_d3
    .catch Ljava/net/URISyntaxException; {:try_start_cd .. :try_end_d3} :catch_eb
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_cd .. :try_end_d3} :catch_de
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_cd .. :try_end_d3} :catch_d3

    :catch_d3
    move-exception v0

    .line 189
    new-instance v1, Lorg/eclipse/jgit/api/errors/TransportException;

    .line 190
    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/TransportException;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 189
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_de
    move-exception v0

    .line 185
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 186
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfLsRemoteCommand:Ljava/lang/String;

    .line 185
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_eb
    move-exception v2

    .line 182
    new-instance v3, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;

    .line 183
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidRemote:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->remote:Ljava/lang/String;

    aput-object v5, v1, v0

    .line 182
    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0, v2}, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LsRemoteCommand;->call()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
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

    .line 128
    invoke-direct {p0}, Lorg/eclipse/jgit/api/LsRemoteCommand;->execute()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public callAsMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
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

    .line 146
    invoke-direct {p0}, Lorg/eclipse/jgit/api/LsRemoteCommand;->execute()Ljava/util/Map;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public setHeads(Z)Lorg/eclipse/jgit/api/LsRemoteCommand;
    .registers 2

    .line 87
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->heads:Z

    return-object p0
.end method

.method public setRemote(Ljava/lang/String;)Lorg/eclipse/jgit/api/LsRemoteCommand;
    .registers 2

    .line 74
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LsRemoteCommand;->checkCallable()V

    .line 75
    iput-object p1, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->remote:Ljava/lang/String;

    return-object p0
.end method

.method public setTags(Z)Lorg/eclipse/jgit/api/LsRemoteCommand;
    .registers 2

    .line 99
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->tags:Z

    return-object p0
.end method

.method public setUploadPack(Ljava/lang/String;)Lorg/eclipse/jgit/api/LsRemoteCommand;
    .registers 2

    .line 112
    iput-object p1, p0, Lorg/eclipse/jgit/api/LsRemoteCommand;->uploadPack:Ljava/lang/String;

    return-object p0
.end method
