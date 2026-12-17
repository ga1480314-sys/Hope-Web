###### Class org.eclipse.jgit.transport.SshTransport (org.eclipse.jgit.transport.SshTransport)
.class public abstract Lorg/eclipse/jgit/transport/SshTransport;
.super Lorg/eclipse/jgit/transport/TcpTransport;
.source "SshTransport.java"


# instance fields
.field private sch:Lorg/eclipse/jgit/transport/SshSessionFactory;

.field private sock:Lorg/eclipse/jgit/transport/RemoteSession;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 3

    .line 47
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/TcpTransport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    .line 48
    invoke-static {}, Lorg/eclipse/jgit/transport/SshSessionFactory;->getInstance()Lorg/eclipse/jgit/transport/SshSessionFactory;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/SshTransport;->sch:Lorg/eclipse/jgit/transport/SshSessionFactory;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 2

    .line 59
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TcpTransport;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    .line 60
    invoke-static {}, Lorg/eclipse/jgit/transport/SshSessionFactory;->getInstance()Lorg/eclipse/jgit/transport/SshSessionFactory;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/SshTransport;->sch:Lorg/eclipse/jgit/transport/SshSessionFactory;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 4

    .line 114
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SshTransport;->sock:Lorg/eclipse/jgit/transport/RemoteSession;

    if-eqz v0, :cond_11

    const/4 v1, 0x0

    .line 116
    :try_start_5
    iget-object v2, p0, Lorg/eclipse/jgit/transport/SshTransport;->sch:Lorg/eclipse/jgit/transport/SshSessionFactory;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/transport/SshSessionFactory;->releaseSession(Lorg/eclipse/jgit/transport/RemoteSession;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_d

    .line 118
    iput-object v1, p0, Lorg/eclipse/jgit/transport/SshTransport;->sock:Lorg/eclipse/jgit/transport/RemoteSession;

    goto :goto_11

    :catchall_d
    move-exception v0

    iput-object v1, p0, Lorg/eclipse/jgit/transport/SshTransport;->sock:Lorg/eclipse/jgit/transport/RemoteSession;

    .line 119
    throw v0

    :cond_11
    :goto_11
    return-void
.end method

.method protected getSession()Lorg/eclipse/jgit/transport/RemoteSession;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SshTransport;->sock:Lorg/eclipse/jgit/transport/RemoteSession;

    if-eqz v0, :cond_5

    return-object v0

    .line 102
    :cond_5
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/SshTransport;->getTimeout()I

    move-result v0

    if-lez v0, :cond_12

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/SshTransport;->getTimeout()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 104
    :goto_13
    iget-object v1, p0, Lorg/eclipse/jgit/transport/SshTransport;->local:Lorg/eclipse/jgit/lib/Repository;

    if-nez v1, :cond_1c

    invoke-static {}, Lorg/eclipse/jgit/util/FS;->detect()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    goto :goto_22

    :cond_1c
    iget-object v1, p0, Lorg/eclipse/jgit/transport/SshTransport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    .line 106
    :goto_22
    iget-object v2, p0, Lorg/eclipse/jgit/transport/SshTransport;->sch:Lorg/eclipse/jgit/transport/SshSessionFactory;

    .line 107
    iget-object v3, p0, Lorg/eclipse/jgit/transport/SshTransport;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/SshTransport;->getCredentialsProvider()Lorg/eclipse/jgit/transport/CredentialsProvider;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1, v0}, Lorg/eclipse/jgit/transport/SshSessionFactory;->getSession(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/transport/CredentialsProvider;Lorg/eclipse/jgit/util/FS;I)Lorg/eclipse/jgit/transport/RemoteSession;

    move-result-object v0

    .line 106
    iput-object v0, p0, Lorg/eclipse/jgit/transport/SshTransport;->sock:Lorg/eclipse/jgit/transport/RemoteSession;

    return-object v0
.end method

.method public getSshSessionFactory()Lorg/eclipse/jgit/transport/SshSessionFactory;
    .registers 2

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SshTransport;->sch:Lorg/eclipse/jgit/transport/SshSessionFactory;

    return-object v0
.end method

.method public setSshSessionFactory(Lorg/eclipse/jgit/transport/SshSessionFactory;)V
    .registers 3

    if-eqz p1, :cond_15

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SshTransport;->sock:Lorg/eclipse/jgit/transport/RemoteSession;

    if-nez v0, :cond_9

    .line 78
    iput-object p1, p0, Lorg/eclipse/jgit/transport/SshTransport;->sch:Lorg/eclipse/jgit/transport/SshSessionFactory;

    return-void

    .line 76
    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 77
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->anSSHSessionHasBeenAlreadyCreated:Ljava/lang/String;

    .line 76
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 74
    :cond_15
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->theFactoryMustNotBeNull:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
