###### Class org.eclipse.jgit.transport.DaemonClient (org.eclipse.jgit.transport.DaemonClient)
.class public Lorg/eclipse/jgit/transport/DaemonClient;
.super Ljava/lang/Object;
.source "DaemonClient.java"


# instance fields
.field private final daemon:Lorg/eclipse/jgit/transport/Daemon;

.field private peer:Ljava/net/InetAddress;

.field private rawIn:Ljava/io/InputStream;

.field private rawOut:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/Daemon;)V
    .registers 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lorg/eclipse/jgit/transport/DaemonClient;->daemon:Lorg/eclipse/jgit/transport/Daemon;

    return-void
.end method


# virtual methods
.method execute(Ljava/net/Socket;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation

    .line 84
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/DaemonClient;->rawIn:Ljava/io/InputStream;

    .line 85
    new-instance v0, Ljava/io/BufferedOutputStream;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/DaemonClient;->rawOut:Ljava/io/OutputStream;

    .line 87
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonClient;->daemon:Lorg/eclipse/jgit/transport/Daemon;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/Daemon;->getTimeout()I

    move-result v0

    if-lez v0, :cond_29

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonClient;->daemon:Lorg/eclipse/jgit/transport/Daemon;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/Daemon;->getTimeout()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    invoke-virtual {p1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 89
    :cond_29
    new-instance v0, Lorg/eclipse/jgit/transport/PacketLineIn;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/DaemonClient;->rawIn:Ljava/io/InputStream;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/PacketLineIn;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readStringRaw()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u0000\u0000"

    .line 93
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_4e

    add-int/lit8 v1, v1, 0x2

    .line 95
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0000"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    goto :goto_4f

    :cond_4e
    const/4 v1, 0x0

    :goto_4f
    const/4 v2, 0x0

    .line 98
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ltz v3, :cond_5a

    .line 104
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 107
    :cond_5a
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/DaemonClient;->getDaemon()Lorg/eclipse/jgit/transport/Daemon;

    move-result-object v3

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/transport/Daemon;->matchService(Ljava/lang/String;)Lorg/eclipse/jgit/transport/DaemonService;

    move-result-object v3

    if-nez v3, :cond_65

    return-void

    .line 110
    :cond_65
    invoke-virtual {p1, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 111
    invoke-virtual {v3, p0, v0, v1}, Lorg/eclipse/jgit/transport/DaemonService;->execute(Lorg/eclipse/jgit/transport/DaemonClient;Ljava/lang/String;Ljava/util/Collection;)V

    return-void
.end method

.method public getDaemon()Lorg/eclipse/jgit/transport/Daemon;
    .registers 2

    .line 52
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonClient;->daemon:Lorg/eclipse/jgit/transport/Daemon;

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .registers 2

    .line 70
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonClient;->rawIn:Ljava/io/InputStream;

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .registers 2

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonClient;->rawOut:Ljava/io/OutputStream;

    return-object v0
.end method

.method public getRemoteAddress()Ljava/net/InetAddress;
    .registers 2

    .line 61
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonClient;->peer:Ljava/net/InetAddress;

    return-object v0
.end method

.method setRemoteAddress(Ljava/net/InetAddress;)V
    .registers 2

    .line 43
    iput-object p1, p0, Lorg/eclipse/jgit/transport/DaemonClient;->peer:Ljava/net/InetAddress;

    return-void
.end method
