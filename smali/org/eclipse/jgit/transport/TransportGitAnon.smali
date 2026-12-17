###### Class org.eclipse.jgit.transport.TransportGitAnon (org.eclipse.jgit.transport.TransportGitAnon)
.class Lorg/eclipse/jgit/transport/TransportGitAnon;
.super Lorg/eclipse/jgit/transport/TcpTransport;
.source "TransportGitAnon.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/PackTransport;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;,
        Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;
    }
.end annotation


# static fields
.field static final GIT_PORT:I = 0x24ca

.field static final PROTO_GIT:Lorg/eclipse/jgit/transport/TransportProtocol;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitAnon$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/TransportGitAnon$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/TransportGitAnon;->PROTO_GIT:Lorg/eclipse/jgit/transport/TransportProtocol;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 3

    .line 85
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/TcpTransport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 2

    .line 89
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TcpTransport;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method openConnection()Ljava/net/Socket;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 118
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitAnon;->getTimeout()I

    move-result v0

    if-lez v0, :cond_d

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitAnon;->getTimeout()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    .line 119
    :goto_e
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v1

    if-lez v1, :cond_1d

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v1

    goto :goto_1f

    :cond_1d
    const/16 v1, 0x24ca

    .line 121
    :goto_1f
    new-instance v2, Ljava/net/Socket;

    invoke-direct {v2}, Ljava/net/Socket;-><init>()V

    .line 123
    :try_start_24
    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    .line 124
    new-instance v4, Ljava/net/InetSocketAddress;

    invoke-direct {v4, v3, v1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v2, v4, v0}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_36} :catch_37

    return-object v2

    :catch_37
    move-exception v0

    .line 127
    :try_start_38
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3b} :catch_3b

    .line 131
    :catch_3b
    instance-of v1, v0, Ljava/net/UnknownHostException;

    if-nez v1, :cond_5b

    .line 133
    instance-of v1, v0, Ljava/net/ConnectException;

    if-eqz v1, :cond_4f

    .line 134
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v1

    .line 135
    :cond_4f
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 132
    :cond_5b
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unknownHost:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v0
.end method

.method public openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 95
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;-><init>(Lorg/eclipse/jgit/transport/TransportGitAnon;)V

    return-object v0
.end method

.method public varargs openFetch(Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;[",
            "Ljava/lang/String;",
            ")",
            "Lorg/eclipse/jgit/transport/FetchConnection;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 102
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;-><init>(Lorg/eclipse/jgit/transport/TransportGitAnon;Ljava/util/Collection;[Ljava/lang/String;)V

    return-object v0
.end method

.method public openPush()Lorg/eclipse/jgit/transport/PushConnection;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 108
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;-><init>(Lorg/eclipse/jgit/transport/TransportGitAnon;)V

    return-object v0
.end method

.method service(Ljava/lang/String;Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 144
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x20

    .line 145
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 146
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u0000host="

    .line 147
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result p1

    if-lez p1, :cond_44

    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result p1

    const/16 v1, 0x24ca

    if-eq p1, v1, :cond_44

    const-string p1, ":"

    .line 151
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_44
    const/4 p1, 0x0

    .line 154
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 155
    sget-object p1, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_55

    const-string p1, "\u0000version=2\u0000"

    .line 156
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    :cond_55
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 161
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/PacketLineOut;->flush()V

    return-void
.end method

###### Class org.eclipse.jgit.transport.TransportGitAnon.AnonymousClass1 (org.eclipse.jgit.transport.TransportGitAnon$1)
.class Lorg/eclipse/jgit/transport/TransportGitAnon$1;
.super Lorg/eclipse/jgit/transport/TransportProtocol;
.source "TransportGitAnon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportGitAnon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefaultPort()I
    .registers 2

    const/16 v0, 0x24ca

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 48
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportProtoGitAnon:Ljava/lang/String;

    return-object v0
.end method

.method public getOptionalFields()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 64
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PORT:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-static {v0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getRequiredFields()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 58
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 59
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 58
    invoke-static {v0, v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getSchemes()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "git"

    .line 53
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 80
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitAnon;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/TransportGitAnon;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 75
    new-instance p3, Lorg/eclipse/jgit/transport/TransportGitAnon;

    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/transport/TransportGitAnon;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    return-object p3
.end method

###### Class org.eclipse.jgit.transport.TransportGitAnon.TcpFetchConnection (org.eclipse.jgit.transport.TransportGitAnon$TcpFetchConnection)
.class Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;
.super Lorg/eclipse/jgit/transport/BasePackFetchConnection;
.source "TransportGitAnon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportGitAnon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TcpFetchConnection"
.end annotation


# instance fields
.field private sock:Ljava/net/Socket;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportGitAnon;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportGitAnon;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 168
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;-><init>(Lorg/eclipse/jgit/transport/TransportGitAnon;Ljava/util/Collection;[Ljava/lang/String;)V

    return-void
.end method

.method varargs constructor <init>(Lorg/eclipse/jgit/transport/TransportGitAnon;Ljava/util/Collection;[Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 172
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->this$0:Lorg/eclipse/jgit/transport/TransportGitAnon;

    .line 173
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    .line 174
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitAnon;->openConnection()Ljava/net/Socket;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->sock:Ljava/net/Socket;

    .line 176
    :try_start_b
    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 177
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->sock:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 179
    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 180
    new-instance v0, Ljava/io/BufferedOutputStream;

    invoke-direct {v0, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 182
    invoke-virtual {p0, v2, v0}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 183
    iget-object v0, p1, Lorg/eclipse/jgit/transport/TransportGitAnon;->protocol:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    if-nez v0, :cond_28

    .line 185
    sget-object v0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    :cond_28
    const-string v1, "git-upload-pack"

    .line 187
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {p1, v1, v2, v0}, Lorg/eclipse/jgit/transport/TransportGitAnon;->service(Ljava/lang/String;Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_2f} :catch_39

    .line 193
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->readAdvertisedRefs()Z

    move-result p1

    if-nez p1, :cond_38

    .line 194
    invoke-virtual {p0, p2, p3}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->lsRefs(Ljava/util/Collection;[Ljava/lang/String;)V

    :cond_38
    return-void

    :catch_39
    move-exception p1

    .line 189
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->close()V

    .line 190
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 191
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->remoteHungUpUnexpectedly:Ljava/lang/String;

    .line 190
    invoke-direct {p2, p3, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 200
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->close()V

    .line 202
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->sock:Ljava/net/Socket;

    if-eqz v0, :cond_12

    const/4 v1, 0x0

    .line 204
    :try_start_8
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_10
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v0

    .line 208
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->sock:Ljava/net/Socket;

    .line 209
    throw v0

    .line 208
    :catch_10
    :goto_10
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpFetchConnection;->sock:Ljava/net/Socket;

    :cond_12
    return-void
.end method

###### Class org.eclipse.jgit.transport.TransportGitAnon.TcpPushConnection (org.eclipse.jgit.transport.TransportGitAnon$TcpPushConnection)
.class Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;
.super Lorg/eclipse/jgit/transport/BasePackPushConnection;
.source "TransportGitAnon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportGitAnon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TcpPushConnection"
.end annotation


# instance fields
.field private sock:Ljava/net/Socket;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportGitAnon;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportGitAnon;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 217
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->this$0:Lorg/eclipse/jgit/transport/TransportGitAnon;

    .line 218
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    .line 219
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitAnon;->openConnection()Ljava/net/Socket;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->sock:Ljava/net/Socket;

    .line 221
    :try_start_b
    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 222
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->sock:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 224
    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 225
    new-instance v0, Ljava/io/BufferedOutputStream;

    invoke-direct {v0, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 227
    invoke-virtual {p0, v2, v0}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    const-string v0, "git-receive-pack"

    .line 228
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lorg/eclipse/jgit/transport/TransportGitAnon;->service(Ljava/lang/String;Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_2a} :catch_2e

    .line 234
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->readAdvertisedRefs()Z

    return-void

    :catch_2e
    move-exception p1

    .line 230
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->close()V

    .line 231
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 232
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->remoteHungUpUnexpectedly:Ljava/lang/String;

    .line 231
    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 239
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->close()V

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->sock:Ljava/net/Socket;

    if-eqz v0, :cond_12

    const/4 v1, 0x0

    .line 243
    :try_start_8
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_10
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v0

    .line 247
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->sock:Ljava/net/Socket;

    .line 248
    throw v0

    .line 247
    :catch_10
    :goto_10
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitAnon$TcpPushConnection;->sock:Ljava/net/Socket;

    :cond_12
    return-void
.end method
