###### Class org.eclipse.jgit.transport.TransportLocal (org.eclipse.jgit.transport.TransportLocal)
.class Lorg/eclipse/jgit/transport/TransportLocal;
.super Lorg/eclipse/jgit/transport/Transport;
.source "TransportLocal.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/PackTransport;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;,
        Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;
    }
.end annotation


# static fields
.field static final PROTO_LOCAL:Lorg/eclipse/jgit/transport/TransportProtocol;


# instance fields
.field private final remoteGitDir:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 65
    new-instance v0, Lorg/eclipse/jgit/transport/TransportLocal$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/TransportLocal$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/TransportLocal;->PROTO_LOCAL:Lorg/eclipse/jgit/transport/TransportProtocol;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/io/File;)V
    .registers 4

    .line 124
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/Transport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    .line 125
    iput-object p3, p0, Lorg/eclipse/jgit/transport/TransportLocal;->remoteGitDir:Ljava/io/File;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/URIish;Ljava/io/File;)V
    .registers 3

    .line 129
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/Transport;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    .line 130
    iput-object p2, p0, Lorg/eclipse/jgit/transport/TransportLocal;->remoteGitDir:Ljava/io/File;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/transport/TransportLocal;Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)Ljava/lang/Process;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 217
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/TransportLocal;->spawn(Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)Ljava/lang/Process;

    move-result-object p0

    return-object p0
.end method

.method private openRepo()Lorg/eclipse/jgit/lib/Repository;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 143
    :try_start_0
    new-instance v0, Lorg/eclipse/jgit/lib/RepositoryBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;-><init>()V

    .line 144
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal;->local:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v1, :cond_10

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    goto :goto_12

    :cond_10
    sget-object v1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    :goto_12
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setFS(Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/RepositoryBuilder;

    .line 145
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal;->remoteGitDir:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/RepositoryBuilder;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->build()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_24} :catch_25

    return-object v0

    :catch_25
    move-exception v0

    .line 147
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportLocal;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 148
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->notAGitDirectory:Ljava/lang/String;

    .line 147
    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    .line 149
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/errors/TransportException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 150
    throw v1
.end method

.method private spawn(Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)Ljava/lang/Process;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    :try_start_0
    const-string v0, "."

    .line 221
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 222
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lorg/eclipse/jgit/util/FS;->runInShell(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object p1

    .line 223
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportLocal;->remoteGitDir:Ljava/io/File;

    invoke-virtual {p1, v0}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 226
    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v0

    const-string v1, "GIT_ALTERNATE_OBJECT_DIRECTORIES"

    .line 227
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "GIT_CONFIG"

    .line 228
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "GIT_CONFIG_PARAMETERS"

    .line 229
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "GIT_DIR"

    .line 230
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "GIT_WORK_TREE"

    .line 231
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "GIT_GRAFT_FILE"

    .line 232
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "GIT_INDEX_FILE"

    .line 233
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "GIT_NO_REPLACE_OBJECTS"

    .line 234
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    sget-object v1, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_50

    const-string p2, "GIT_PROTOCOL"

    const-string v1, "version=2"

    .line 236
    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    :cond_50
    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_54} :catch_55

    return-object p1

    :catch_55
    move-exception p1

    .line 241
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportLocal;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method createReceivePack(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/ReceivePack;
    .registers 3

    .line 138
    new-instance v0, Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/ReceivePack;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method createUploadPack(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;
    .registers 3

    .line 134
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method synthetic lambda$0$org-eclipse-jgit-transport-TransportLocal(Ljava/lang/Void;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation

    .line 169
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/transport/TransportLocal;->createUploadPack(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$1$org-eclipse-jgit-transport-TransportLocal(Ljava/lang/Void;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/ReceivePack;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation

    .line 182
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/transport/TransportLocal;->createReceivePack(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/ReceivePack;

    move-result-object p1

    return-object p1
.end method

.method public openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 157
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/TransportLocal;->openFetch(Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;

    move-result-object v0

    return-object v0
.end method

.method public varargs openFetch(Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 5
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
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 163
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportLocal;->getOptionUploadPack()Ljava/lang/String;

    move-result-object v0

    const-string v1, "git-upload-pack"

    .line 164
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "git upload-pack"

    .line 165
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 166
    new-instance v0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;-><init>(Lorg/eclipse/jgit/transport/TransportLocal;Ljava/util/Collection;[Ljava/lang/String;)V

    return-object v0

    .line 168
    :cond_1a
    new-instance p1, Lorg/eclipse/jgit/transport/TransportLocal$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/transport/TransportLocal$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/transport/TransportLocal;)V

    .line 170
    new-instance p2, Lorg/eclipse/jgit/transport/InternalFetchConnection;

    const/4 v0, 0x0

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportLocal;->openRepo()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    invoke-direct {p2, p0, p1, v0, v1}, Lorg/eclipse/jgit/transport/InternalFetchConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V

    return-object p2
.end method

.method public openPush()Lorg/eclipse/jgit/transport/PushConnection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 176
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportLocal;->getOptionReceivePack()Ljava/lang/String;

    move-result-object v0

    const-string v1, "git-receive-pack"

    .line 177
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "git receive-pack"

    .line 178
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 179
    new-instance v0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;-><init>(Lorg/eclipse/jgit/transport/TransportLocal;)V

    return-object v0

    .line 181
    :cond_1a
    new-instance v0, Lorg/eclipse/jgit/transport/TransportLocal$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/TransportLocal$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/transport/TransportLocal;)V

    .line 183
    new-instance v1, Lorg/eclipse/jgit/transport/InternalPushConnection;

    const/4 v2, 0x0

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportLocal;->openRepo()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3

    invoke-direct {v1, p0, v0, v2, v3}, Lorg/eclipse/jgit/transport/InternalPushConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V

    return-object v1
.end method

.method protected spawn(Ljava/lang/String;)Ljava/lang/Process;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 203
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/TransportLocal;->spawn(Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)Ljava/lang/Process;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.TransportLocal.AnonymousClass1 (org.eclipse.jgit.transport.TransportLocal$1)
.class Lorg/eclipse/jgit/transport/TransportLocal$1;
.super Lorg/eclipse/jgit/transport/TransportProtocol;
.source "TransportLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;-><init>()V

    return-void
.end method


# virtual methods
.method public canHandle(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Z
    .registers 4

    .line 78
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_35

    .line 79
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result p2

    if-gtz p2, :cond_35

    .line 80
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_35

    .line 81
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_35

    .line 82
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_35

    .line 83
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_33

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportLocal$1;->getSchemes()Ljava/util/Set;

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_33

    goto :goto_35

    :cond_33
    const/4 p1, 0x1

    return p1

    :cond_35
    :goto_35
    const/4 p1, 0x0

    return p1
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 68
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportProtoLocal:Ljava/lang/String;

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

    const-string v0, "file"

    .line 73
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 107
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    new-instance v1, Ljava/io/File;

    const-string v2, "."

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 111
    new-instance v1, Lorg/eclipse/jgit/transport/TransportBundleFile;

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/transport/TransportBundleFile;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/io/File;)V

    return-object v1

    .line 113
    :cond_1d
    sget-object v1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->resolve(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2b

    .line 117
    new-instance v1, Lorg/eclipse/jgit/transport/TransportLocal;

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/transport/TransportLocal;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/io/File;)V

    return-object v1

    .line 115
    :cond_2b
    new-instance v0, Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;

    .line 116
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->notFound:Ljava/lang/String;

    .line 115
    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;
        }
    .end annotation

    .line 91
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result p3

    if-eqz p3, :cond_b

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p3

    goto :goto_f

    :cond_b
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object p3

    .line 92
    :goto_f
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p3, v1}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p3

    .line 95
    invoke-virtual {p3}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 96
    new-instance v0, Lorg/eclipse/jgit/transport/TransportBundleFile;

    invoke-direct {v0, p2, p1, p3}, Lorg/eclipse/jgit/transport/TransportBundleFile;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/io/File;)V

    return-object v0

    .line 98
    :cond_27
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    invoke-static {p3, v0}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->resolve(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Ljava/io/File;

    move-result-object p3

    if-eqz p3, :cond_37

    .line 101
    new-instance v0, Lorg/eclipse/jgit/transport/TransportLocal;

    invoke-direct {v0, p2, p1, p3}, Lorg/eclipse/jgit/transport/TransportLocal;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/io/File;)V

    return-object v0

    .line 100
    :cond_37
    new-instance p2, Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->notFound:Ljava/lang/String;

    invoke-direct {p2, p1, p3}, Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p2
.end method

###### Class org.eclipse.jgit.transport.TransportLocal.ForkLocalFetchConnection (org.eclipse.jgit.transport.TransportLocal$ForkLocalFetchConnection)
.class Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;
.super Lorg/eclipse/jgit/transport/BasePackFetchConnection;
.source "TransportLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ForkLocalFetchConnection"
.end annotation


# instance fields
.field private errorReaderThread:Ljava/lang/Thread;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportLocal;

.field private uploadPack:Ljava/lang/Process;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportLocal;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 251
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;-><init>(Lorg/eclipse/jgit/transport/TransportLocal;Ljava/util/Collection;[Ljava/lang/String;)V

    return-void
.end method

.method varargs constructor <init>(Lorg/eclipse/jgit/transport/TransportLocal;Ljava/util/Collection;[Ljava/lang/String;)V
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

    .line 255
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->this$0:Lorg/eclipse/jgit/transport/TransportLocal;

    .line 256
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    .line 258
    new-instance v0, Lorg/eclipse/jgit/util/io/MessageWriter;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;-><init>()V

    .line 259
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->setMessageWriter(Ljava/io/Writer;)V

    .line 261
    iget-object v1, p1, Lorg/eclipse/jgit/transport/TransportLocal;->protocol:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    if-nez v1, :cond_13

    .line 263
    sget-object v1, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    .line 265
    :cond_13
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportLocal;->getOptionUploadPack()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, v1}, Lorg/eclipse/jgit/transport/TransportLocal;->access$0(Lorg/eclipse/jgit/transport/TransportLocal;Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)Ljava/lang/Process;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->uploadPack:Ljava/lang/Process;

    .line 267
    invoke-virtual {p1}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    .line 268
    new-instance v1, Lorg/eclipse/jgit/util/io/StreamCopyThread;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;->getRawStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/util/io/StreamCopyThread;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->errorReaderThread:Ljava/lang/Thread;

    .line 269
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 271
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->uploadPack:Ljava/lang/Process;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 272
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->uploadPack:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 274
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 275
    new-instance p1, Ljava/io/BufferedOutputStream;

    invoke-direct {p1, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 277
    invoke-virtual {p0, v1, p1}, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 278
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->readAdvertisedRefs()Z

    move-result p1

    if-nez p1, :cond_51

    .line 279
    invoke-virtual {p0, p2, p3}, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->lsRefs(Ljava/util/Collection;[Ljava/lang/String;)V

    :cond_51
    return-void
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 285
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->close()V

    .line 287
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->uploadPack:Ljava/lang/Process;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 289
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_b} :catch_10
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v0

    .line 293
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->uploadPack:Ljava/lang/Process;

    .line 294
    throw v0

    .line 293
    :catch_10
    :goto_10
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->uploadPack:Ljava/lang/Process;

    .line 297
    :cond_12
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->errorReaderThread:Ljava/lang/Thread;

    if-eqz v0, :cond_20

    .line 299
    :try_start_16
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_19
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_19} :catch_1e
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    goto :goto_1e

    :catchall_1a
    move-exception v0

    .line 303
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->errorReaderThread:Ljava/lang/Thread;

    .line 304
    throw v0

    .line 303
    :catch_1e
    :goto_1e
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalFetchConnection;->errorReaderThread:Ljava/lang/Thread;

    :cond_20
    return-void
.end method

###### Class org.eclipse.jgit.transport.TransportLocal.ForkLocalPushConnection (org.eclipse.jgit.transport.TransportLocal$ForkLocalPushConnection)
.class Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;
.super Lorg/eclipse/jgit/transport/BasePackPushConnection;
.source "TransportLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ForkLocalPushConnection"
.end annotation


# instance fields
.field private errorReaderThread:Ljava/lang/Thread;

.field private receivePack:Ljava/lang/Process;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportLocal;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportLocal;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 314
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->this$0:Lorg/eclipse/jgit/transport/TransportLocal;

    .line 315
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    .line 317
    new-instance v0, Lorg/eclipse/jgit/util/io/MessageWriter;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;-><init>()V

    .line 318
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->setMessageWriter(Ljava/io/Writer;)V

    .line 320
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportLocal;->getOptionReceivePack()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/TransportLocal;->spawn(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->receivePack:Ljava/lang/Process;

    .line 322
    invoke-virtual {p1}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    .line 323
    new-instance v1, Lorg/eclipse/jgit/util/io/StreamCopyThread;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;->getRawStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/util/io/StreamCopyThread;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->errorReaderThread:Ljava/lang/Thread;

    .line 324
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 326
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->receivePack:Ljava/lang/Process;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 327
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->receivePack:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 329
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 330
    new-instance p1, Ljava/io/BufferedOutputStream;

    invoke-direct {p1, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 332
    invoke-virtual {p0, v1, p1}, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 333
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->readAdvertisedRefs()Z

    return-void
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 338
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->close()V

    .line 340
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->receivePack:Ljava/lang/Process;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 342
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_b} :catch_10
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v0

    .line 346
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->receivePack:Ljava/lang/Process;

    .line 347
    throw v0

    .line 346
    :catch_10
    :goto_10
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->receivePack:Ljava/lang/Process;

    .line 350
    :cond_12
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->errorReaderThread:Ljava/lang/Thread;

    if-eqz v0, :cond_20

    .line 352
    :try_start_16
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_19
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_19} :catch_1e
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    goto :goto_1e

    :catchall_1a
    move-exception v0

    .line 356
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->errorReaderThread:Ljava/lang/Thread;

    .line 357
    throw v0

    .line 356
    :catch_1e
    :goto_1e
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportLocal$ForkLocalPushConnection;->errorReaderThread:Ljava/lang/Thread;

    :cond_20
    return-void
.end method

###### Class org.eclipse.jgit.transport.TransportLocal$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.TransportLocal$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/TransportLocal$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/TransportLocal;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/TransportLocal;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportLocal$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/TransportLocal;

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportLocal$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/TransportLocal;

    check-cast p1, Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/transport/TransportLocal;->lambda$0$org-eclipse-jgit-transport-TransportLocal(Ljava/lang/Void;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.TransportLocal$$ExternalSyntheticLambda1 (org.eclipse.jgit.transport.TransportLocal$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/transport/TransportLocal$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/TransportLocal;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/TransportLocal;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportLocal$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/transport/TransportLocal;

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/ReceivePack;
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportLocal$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/transport/TransportLocal;

    check-cast p1, Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/transport/TransportLocal;->lambda$1$org-eclipse-jgit-transport-TransportLocal(Ljava/lang/Void;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/ReceivePack;

    move-result-object p1

    return-object p1
.end method
