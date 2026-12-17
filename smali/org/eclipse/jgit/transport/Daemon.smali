###### Class org.eclipse.jgit.transport.Daemon (org.eclipse.jgit.transport.Daemon)
.class public Lorg/eclipse/jgit/transport/Daemon;
.super Ljava/lang/Object;
.source "Daemon.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/Daemon$Acceptor;
    }
.end annotation


# static fields
.field private static final BACKLOG:I = 0x5

.field public static final DEFAULT_PORT:I = 0x24ca


# instance fields
.field private acceptThread:Lorg/eclipse/jgit/transport/Daemon$Acceptor;

.field private myAddress:Ljava/net/InetSocketAddress;

.field private packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field private final processors:Ljava/lang/ThreadGroup;

.field volatile receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory<",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            ">;"
        }
    .end annotation
.end field

.field private volatile repositoryResolver:Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/transport/resolver/RepositoryResolver<",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            ">;"
        }
    .end annotation
.end field

.field private final services:[Lorg/eclipse/jgit/transport/DaemonService;

.field private timeout:I

.field volatile uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/transport/resolver/UploadPackFactory<",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 68
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/Daemon;-><init>(Ljava/net/InetSocketAddress;)V

    return-void
.end method

.method public constructor <init>(Ljava/net/InetSocketAddress;)V
    .registers 5

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->myAddress:Ljava/net/InetSocketAddress;

    .line 81
    new-instance p1, Ljava/lang/ThreadGroup;

    const-string v0, "Git-Daemon"

    invoke-direct {p1, v0}, Ljava/lang/ThreadGroup;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->processors:Ljava/lang/ThreadGroup;

    .line 83
    sget-object p1, Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;->NONE:Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->repositoryResolver:Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;

    .line 85
    new-instance p1, Lorg/eclipse/jgit/transport/Daemon$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/transport/Daemon$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/transport/Daemon;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;

    .line 92
    new-instance p1, Lorg/eclipse/jgit/transport/Daemon$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/transport/Daemon$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/transport/Daemon;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

    const/4 p1, 0x2

    new-array p1, p1, [Lorg/eclipse/jgit/transport/DaemonService;

    .line 108
    new-instance v0, Lorg/eclipse/jgit/transport/Daemon$1;

    const-string v1, "upload-pack"

    const-string v2, "uploadpack"

    invoke-direct {v0, p0, v1, v2}, Lorg/eclipse/jgit/transport/Daemon$1;-><init>(Lorg/eclipse/jgit/transport/Daemon;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    aput-object v0, p1, v1

    .line 128
    new-instance v0, Lorg/eclipse/jgit/transport/Daemon$2;

    const-string v1, "receive-pack"

    const-string v2, "receivepack"

    invoke-direct {v0, p0, v1, v2}, Lorg/eclipse/jgit/transport/Daemon$2;-><init>(Lorg/eclipse/jgit/transport/Daemon;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    aput-object v0, p1, v1

    .line 107
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->services:[Lorg/eclipse/jgit/transport/DaemonService;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/transport/Daemon;)V
    .registers 1

    .line 340
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/Daemon;->clearThread()V

    return-void
.end method

.method private declared-synchronized clearThread()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 341
    :try_start_2
    iput-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->acceptThread:Lorg/eclipse/jgit/transport/Daemon$Acceptor;
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 342
    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public declared-synchronized getAddress()Ljava/net/InetSocketAddress;
    .registers 2

    monitor-enter p0

    .line 154
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->myAddress:Ljava/net/InetSocketAddress;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getPackConfig()Lorg/eclipse/jgit/storage/pack/PackConfig;
    .registers 2

    .line 203
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-object v0
.end method

.method public getReceivePackFactory()Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory<",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            ">;"
        }
    .end annotation

    .line 248
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

    return-object v0
.end method

.method public declared-synchronized getService(Ljava/lang/String;)Lorg/eclipse/jgit/transport/DaemonService;
    .registers 7

    monitor-enter p0

    :try_start_1
    const-string v0, "git-"

    .line 167
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "git-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 169
    :cond_18
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->services:[Lorg/eclipse/jgit/transport/DaemonService;

    array-length v1, v0
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_32

    const/4 v2, 0x0

    :goto_1c
    if-lt v2, v1, :cond_21

    .line 173
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 169
    :cond_21
    :try_start_21
    aget-object v3, v0, v2

    .line 170
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/DaemonService;->getCommandName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_32

    if-eqz v4, :cond_2f

    .line 171
    monitor-exit p0

    return-object v3

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :catchall_32
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getTimeout()I
    .registers 2

    .line 182
    iget v0, p0, Lorg/eclipse/jgit/transport/Daemon;->timeout:I

    return v0
.end method

.method public declared-synchronized isRunning()Z
    .registers 2

    monitor-enter p0

    .line 350
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->acceptThread:Lorg/eclipse/jgit/transport/Daemon$Acceptor;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->isRunning()Z

    move-result v0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_11

    if-eqz v0, :cond_e

    monitor-exit p0

    const/4 v0, 0x1

    return v0

    :cond_e
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method synthetic lambda$0$org-eclipse-jgit-transport-Daemon(Lorg/eclipse/jgit/transport/DaemonClient;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation

    .line 86
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/UploadPack;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 87
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/Daemon;->getTimeout()I

    move-result p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/UploadPack;->setTimeout(I)V

    .line 88
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/Daemon;->getPackConfig()Lorg/eclipse/jgit/storage/pack/PackConfig;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/UploadPack;->setPackConfig(Lorg/eclipse/jgit/storage/pack/PackConfig;)V

    return-object p1
.end method

.method synthetic lambda$1$org-eclipse-jgit-transport-Daemon(Lorg/eclipse/jgit/transport/DaemonClient;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/ReceivePack;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation

    .line 93
    new-instance v0, Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-direct {v0, p2}, Lorg/eclipse/jgit/transport/ReceivePack;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 95
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/DaemonClient;->getRemoteAddress()Ljava/net/InetAddress;

    move-result-object p1

    .line 96
    invoke-virtual {p1}, Ljava/net/InetAddress;->getCanonicalHostName()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_13

    .line 98
    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p2

    .line 100
    :cond_13
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "anonymous@"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 101
    new-instance p2, Lorg/eclipse/jgit/lib/PersonIdent;

    const-string v1, "anonymous"

    invoke-direct {p2, v1, p1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/transport/ReceivePack;->setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 102
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/Daemon;->getTimeout()I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/ReceivePack;->setTimeout(I)V

    return-object v0
.end method

.method declared-synchronized matchService(Ljava/lang/String;)Lorg/eclipse/jgit/transport/DaemonService;
    .registers 7

    monitor-enter p0

    .line 415
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->services:[Lorg/eclipse/jgit/transport/DaemonService;

    array-length v1, v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_17

    const/4 v2, 0x0

    :goto_5
    if-lt v2, v1, :cond_a

    .line 419
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 415
    :cond_a
    :try_start_a
    aget-object v3, v0, v2

    .line 416
    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/transport/DaemonService;->handles(Ljava/lang/String;)Z

    move-result v4
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_17

    if-eqz v4, :cond_14

    .line 417
    monitor-exit p0

    return-object v3

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :catchall_17
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method openRepository(Lorg/eclipse/jgit/transport/DaemonClient;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    .line 427
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    const-string v0, "/"

    .line 431
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    return-object v1

    .line 435
    :cond_12
    :try_start_12
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->repositoryResolver:Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;

    const/4 v2, 0x1

    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;->open(Ljava/lang/Object;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p1
    :try_end_1d
    .catch Lorg/eclipse/jgit/errors/RepositoryNotFoundException; {:try_start_12 .. :try_end_1d} :catch_1e
    .catch Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException; {:try_start_12 .. :try_end_1d} :catch_1e
    .catch Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException; {:try_start_12 .. :try_end_1d} :catch_1e

    return-object p1

    :catch_1e
    return-object v1
.end method

.method public setPackConfig(Lorg/eclipse/jgit/storage/pack/PackConfig;)V
    .registers 2

    .line 214
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-void
.end method

.method public setReceivePackFactory(Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory<",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_5

    .line 260
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

    goto :goto_9

    .line 262
    :cond_5
    sget-object p1, Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;->DISABLED:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

    :goto_9
    return-void
.end method

.method public setRepositoryResolver(Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/resolver/RepositoryResolver<",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            ">;)V"
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->repositoryResolver:Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;

    return-void
.end method

.method public setTimeout(I)V
    .registers 2

    .line 194
    iput p1, p0, Lorg/eclipse/jgit/transport/Daemon;->timeout:I

    return-void
.end method

.method public setUploadPackFactory(Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/resolver/UploadPackFactory<",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_5

    .line 236
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;

    goto :goto_9

    .line 238
    :cond_5
    sget-object p1, Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;->DISABLED:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon;->uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;

    :goto_9
    return-void
.end method

.method public declared-synchronized start()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 324
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->acceptThread:Lorg/eclipse/jgit/transport/Daemon$Acceptor;

    if-nez v0, :cond_39

    .line 327
    new-instance v0, Ljava/net/ServerSocket;

    invoke-direct {v0}, Ljava/net/ServerSocket;-><init>()V

    const/4 v1, 0x1

    .line 328
    invoke-virtual {v0, v1}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 329
    iget-object v1, p0, Lorg/eclipse/jgit/transport/Daemon;->myAddress:Ljava/net/InetSocketAddress;

    const/4 v2, 0x5

    if-eqz v1, :cond_17

    .line 330
    invoke-virtual {v0, v1, v2}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;I)V

    goto :goto_21

    .line 332
    :cond_17
    new-instance v1, Ljava/net/InetSocketAddress;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v0, v1, v2}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;I)V

    .line 334
    :goto_21
    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalSocketAddress()Ljava/net/SocketAddress;

    move-result-object v1

    check-cast v1, Ljava/net/InetSocketAddress;

    iput-object v1, p0, Lorg/eclipse/jgit/transport/Daemon;->myAddress:Ljava/net/InetSocketAddress;

    .line 336
    new-instance v1, Lorg/eclipse/jgit/transport/Daemon$Acceptor;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/Daemon;->processors:Ljava/lang/ThreadGroup;

    const-string v3, "Git-Daemon-Accept"

    invoke-direct {v1, p0, v2, v3, v0}, Lorg/eclipse/jgit/transport/Daemon$Acceptor;-><init>(Lorg/eclipse/jgit/transport/Daemon;Ljava/lang/ThreadGroup;Ljava/lang/String;Ljava/net/ServerSocket;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/Daemon;->acceptThread:Lorg/eclipse/jgit/transport/Daemon$Acceptor;

    .line 337
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->start()V
    :try_end_37
    .catchall {:try_start_1 .. :try_end_37} :catchall_45

    .line 338
    monitor-exit p0

    return-void

    .line 325
    :cond_39
    :try_start_39
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->daemonAlreadyRunning:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_45
    .catchall {:try_start_39 .. :try_end_45} :catchall_45

    :catchall_45
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method startClient(Ljava/net/Socket;)V
    .registers 9

    .line 381
    new-instance v5, Lorg/eclipse/jgit/transport/DaemonClient;

    invoke-direct {v5, p0}, Lorg/eclipse/jgit/transport/DaemonClient;-><init>(Lorg/eclipse/jgit/transport/Daemon;)V

    .line 383
    invoke-virtual {p1}, Ljava/net/Socket;->getRemoteSocketAddress()Ljava/net/SocketAddress;

    move-result-object v0

    .line 384
    instance-of v1, v0, Ljava/net/InetSocketAddress;

    if-eqz v1, :cond_17

    .line 385
    move-object v1, v0

    check-cast v1, Ljava/net/InetSocketAddress;

    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/transport/DaemonClient;->setRemoteAddress(Ljava/net/InetAddress;)V

    .line 387
    :cond_17
    new-instance v6, Lorg/eclipse/jgit/transport/Daemon$3;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/Daemon;->processors:Ljava/lang/ThreadGroup;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Git-Daemon-Client "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/transport/Daemon$3;-><init>(Lorg/eclipse/jgit/transport/Daemon;Ljava/lang/ThreadGroup;Ljava/lang/String;Ljava/net/Socket;Lorg/eclipse/jgit/transport/DaemonClient;)V

    .line 411
    invoke-virtual {v6}, Lorg/eclipse/jgit/transport/Daemon$3;->start()V

    return-void
.end method

.method public declared-synchronized stop()V
    .registers 2

    monitor-enter p0

    .line 357
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->acceptThread:Lorg/eclipse/jgit/transport/Daemon$Acceptor;

    if-eqz v0, :cond_8

    .line 358
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->shutDown()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 360
    :cond_8
    monitor-exit p0

    return-void

    :catchall_a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public stopAndWait()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 371
    monitor-enter p0

    .line 372
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon;->acceptThread:Lorg/eclipse/jgit/transport/Daemon$Acceptor;

    .line 373
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/Daemon;->stop()V

    .line 371
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_d

    if-eqz v0, :cond_c

    .line 376
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V

    :cond_c
    return-void

    :catchall_d
    move-exception v0

    .line 371
    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw v0
.end method

###### Class org.eclipse.jgit.transport.Daemon.AnonymousClass1 (org.eclipse.jgit.transport.Daemon$1)
.class Lorg/eclipse/jgit/transport/Daemon$1;
.super Lorg/eclipse/jgit/transport/DaemonService;
.source "Daemon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/Daemon;-><init>(Ljava/net/InetSocketAddress;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/Daemon;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/Daemon;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 108
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon$1;->this$0:Lorg/eclipse/jgit/transport/Daemon;

    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/transport/DaemonService;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 110
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/Daemon$1;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method protected execute(Lorg/eclipse/jgit/transport/DaemonClient;Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;)V
    .registers 5
    .param p3    # Ljava/util/Collection;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$1;->this$0:Lorg/eclipse/jgit/transport/Daemon;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/Daemon;->uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;

    invoke-interface {v0, p1, p2}, Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;->create(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;

    move-result-object p2

    .line 121
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/DaemonClient;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 122
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/DaemonClient;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    if-eqz p3, :cond_15

    .line 124
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/transport/UploadPack;->setExtraParameters(Ljava/util/Collection;)V

    :cond_15
    const/4 p3, 0x0

    .line 126
    invoke-virtual {p2, v0, p1, p3}, Lorg/eclipse/jgit/transport/UploadPack;->upload(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.Daemon.AnonymousClass2 (org.eclipse.jgit.transport.Daemon$2)
.class Lorg/eclipse/jgit/transport/Daemon$2;
.super Lorg/eclipse/jgit/transport/DaemonService;
.source "Daemon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/Daemon;-><init>(Ljava/net/InetSocketAddress;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/Daemon;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/Daemon;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 128
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon$2;->this$0:Lorg/eclipse/jgit/transport/Daemon;

    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/transport/DaemonService;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 130
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/Daemon$2;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method protected execute(Lorg/eclipse/jgit/transport/DaemonClient;Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;)V
    .registers 5
    .param p3    # Ljava/util/Collection;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation

    .line 140
    iget-object p3, p0, Lorg/eclipse/jgit/transport/Daemon$2;->this$0:Lorg/eclipse/jgit/transport/Daemon;

    iget-object p3, p3, Lorg/eclipse/jgit/transport/Daemon;->receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

    invoke-interface {p3, p1, p2}, Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;->create(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/ReceivePack;

    move-result-object p2

    .line 141
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/DaemonClient;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    .line 142
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/DaemonClient;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    const/4 v0, 0x0

    .line 143
    invoke-virtual {p2, p3, p1, v0}, Lorg/eclipse/jgit/transport/ReceivePack;->receive(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.Daemon.AnonymousClass3 (org.eclipse.jgit.transport.Daemon$3)
.class Lorg/eclipse/jgit/transport/Daemon$3;
.super Ljava/lang/Thread;
.source "Daemon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/Daemon;->startClient(Ljava/net/Socket;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/Daemon;

.field private final synthetic val$dc:Lorg/eclipse/jgit/transport/DaemonClient;

.field private final synthetic val$s:Ljava/net/Socket;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/Daemon;Ljava/lang/ThreadGroup;Ljava/lang/String;Ljava/net/Socket;Lorg/eclipse/jgit/transport/DaemonClient;)V
    .registers 6

    .line 387
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon$3;->this$0:Lorg/eclipse/jgit/transport/Daemon;

    iput-object p4, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;

    iput-object p5, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$dc:Lorg/eclipse/jgit/transport/DaemonClient;

    invoke-direct {p0, p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 391
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$dc:Lorg/eclipse/jgit/transport/DaemonClient;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/DaemonClient;->execute(Ljava/net/Socket;)V
    :try_end_7
    .catch Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException; {:try_start_0 .. :try_end_7} :catch_46
    .catch Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException; {:try_start_0 .. :try_end_7} :catch_3a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_7} :catch_2e
    .catchall {:try_start_0 .. :try_end_7} :catchall_1a

    .line 400
    :try_start_7
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_10} :catch_10

    .line 405
    :catch_10
    :try_start_10
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;

    :goto_12
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_19} :catch_52

    goto :goto_52

    :catchall_1a
    move-exception v0

    .line 400
    :try_start_1b
    iget-object v1, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_24} :catch_24

    .line 405
    :catch_24
    :try_start_24
    iget-object v1, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_2d} :catch_2d

    .line 409
    :catch_2d
    throw v0

    .line 400
    :catch_2e
    :try_start_2e
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_37} :catch_37

    .line 405
    :catch_37
    :try_start_37
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_39} :catch_52

    goto :goto_12

    .line 400
    :catch_3a
    :try_start_3a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_43} :catch_43

    .line 405
    :catch_43
    :try_start_43
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;
    :try_end_45
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_45} :catch_52

    goto :goto_12

    .line 400
    :catch_46
    :try_start_46
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_4f} :catch_4f

    .line 405
    :catch_4f
    :try_start_4f
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$3;->val$s:Ljava/net/Socket;
    :try_end_51
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_51} :catch_52

    goto :goto_12

    :catch_52
    :goto_52
    return-void
.end method

###### Class org.eclipse.jgit.transport.Daemon.Acceptor (org.eclipse.jgit.transport.Daemon$Acceptor)
.class Lorg/eclipse/jgit/transport/Daemon$Acceptor;
.super Ljava/lang/Thread;
.source "Daemon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/Daemon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Acceptor"
.end annotation


# instance fields
.field private final listenSocket:Ljava/net/ServerSocket;

.field private final running:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/Daemon;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/transport/Daemon;Ljava/lang/ThreadGroup;Ljava/lang/String;Ljava/net/ServerSocket;)V
    .registers 5

    .line 271
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->this$0:Lorg/eclipse/jgit/transport/Daemon;

    .line 272
    invoke-direct {p0, p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;)V

    .line 269
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 273
    iput-object p4, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->listenSocket:Ljava/net/ServerSocket;

    return-void
.end method

.method private terminate()V
    .registers 3

    .line 294
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->shutDown()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_9

    .line 296
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->this$0:Lorg/eclipse/jgit/transport/Daemon;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/Daemon;->access$0(Lorg/eclipse/jgit/transport/Daemon;)V

    return-void

    :catchall_9
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->this$0:Lorg/eclipse/jgit/transport/Daemon;

    invoke-static {v1}, Lorg/eclipse/jgit/transport/Daemon;->access$0(Lorg/eclipse/jgit/transport/Daemon;)V

    .line 297
    throw v0
.end method


# virtual methods
.method public isRunning()Z
    .registers 2

    .line 301
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method synthetic lambda$0$org-eclipse-jgit-transport-Daemon$Acceptor(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 3

    .line 278
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->terminate()V

    return-void
.end method

.method public run()V
    .registers 3

    .line 278
    new-instance v0, Lorg/eclipse/jgit/transport/Daemon$Acceptor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/Daemon$Acceptor$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/transport/Daemon$Acceptor;)V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 279
    :catch_8
    :goto_8
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->isRunning()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_1b

    .line 281
    :cond_f
    :try_start_f
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->this$0:Lorg/eclipse/jgit/transport/Daemon;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->listenSocket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/Daemon;->startClient(Ljava/net/Socket;)V
    :try_end_1a
    .catch Ljava/net/SocketException; {:try_start_f .. :try_end_1a} :catch_8
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_1a} :catch_1b

    goto :goto_8

    .line 289
    :catch_1b
    :goto_1b
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->terminate()V

    return-void
.end method

.method public shutDown()V
    .registers 3

    .line 305
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 307
    :try_start_6
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->listenSocket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_b} :catch_b

    :catch_b
    return-void
.end method

###### Class org.eclipse.jgit.transport.Daemon$Acceptor$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.Daemon$Acceptor$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/Daemon$Acceptor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/Daemon$Acceptor;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/Daemon$Acceptor;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/Daemon$Acceptor;

    return-void
.end method


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$Acceptor$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/Daemon$Acceptor;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/transport/Daemon$Acceptor;->lambda$0$org-eclipse-jgit-transport-Daemon$Acceptor(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.Daemon$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.Daemon$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/Daemon$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/Daemon;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/Daemon;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/Daemon;

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/Daemon;

    check-cast p1, Lorg/eclipse/jgit/transport/DaemonClient;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/transport/Daemon;->lambda$0$org-eclipse-jgit-transport-Daemon(Lorg/eclipse/jgit/transport/DaemonClient;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.Daemon$$ExternalSyntheticLambda1 (org.eclipse.jgit.transport.Daemon$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/transport/Daemon$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/Daemon;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/Daemon;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Daemon$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/transport/Daemon;

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/ReceivePack;
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/transport/Daemon$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/transport/Daemon;

    check-cast p1, Lorg/eclipse/jgit/transport/DaemonClient;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/transport/Daemon;->lambda$1$org-eclipse-jgit-transport-Daemon(Lorg/eclipse/jgit/transport/DaemonClient;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/ReceivePack;

    move-result-object p1

    return-object p1
.end method
