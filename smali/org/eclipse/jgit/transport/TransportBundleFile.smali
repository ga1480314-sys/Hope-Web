###### Class org.eclipse.jgit.transport.TransportBundleFile (org.eclipse.jgit.transport.TransportBundleFile)
.class Lorg/eclipse/jgit/transport/TransportBundleFile;
.super Lorg/eclipse/jgit/transport/Transport;
.source "TransportBundleFile.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/TransportBundle;


# static fields
.field static final PROTO_BUNDLE:Lorg/eclipse/jgit/transport/TransportProtocol;


# instance fields
.field private final bundle:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    new-instance v0, Lorg/eclipse/jgit/transport/TransportBundleFile$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/TransportBundleFile$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/TransportBundleFile;->PROTO_BUNDLE:Lorg/eclipse/jgit/transport/TransportProtocol;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/io/File;)V
    .registers 4

    .line 91
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/Transport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    .line 92
    iput-object p3, p0, Lorg/eclipse/jgit/transport/TransportBundleFile;->bundle:Ljava/io/File;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/transport/URIish;Ljava/io/File;)V
    .registers 3

    .line 104
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/Transport;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    .line 105
    iput-object p2, p0, Lorg/eclipse/jgit/transport/TransportBundleFile;->bundle:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 114
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportBundleFile;->bundle:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_7} :catch_d

    .line 121
    new-instance v1, Lorg/eclipse/jgit/transport/BundleFetchConnection;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/transport/BundleFetchConnection;-><init>(Lorg/eclipse/jgit/transport/Transport;Ljava/io/InputStream;)V

    return-object v1

    :catch_d
    move-exception v0

    .line 116
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportBundleFile;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 117
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->notFound:Ljava/lang/String;

    .line 116
    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    .line 118
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/errors/TransportException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 119
    throw v1
.end method

.method public openPush()Lorg/eclipse/jgit/transport/PushConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 127
    new-instance v0, Lorg/eclipse/jgit/errors/NotSupportedException;

    .line 128
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->pushIsNotSupportedForBundleTransport:Ljava/lang/String;

    .line 127
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class org.eclipse.jgit.transport.TransportBundleFile.AnonymousClass1 (org.eclipse.jgit.transport.TransportBundleFile$1)
.class Lorg/eclipse/jgit/transport/TransportBundleFile$1;
.super Lorg/eclipse/jgit/transport/TransportProtocol;
.source "TransportBundleFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportBundleFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final schemeNames:[Ljava/lang/String;

.field private final schemeSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 3

    .line 32
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;-><init>()V

    const-string v0, "bundle"

    const-string v1, "file"

    .line 33
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportBundleFile$1;->schemeNames:[Ljava/lang/String;

    .line 36
    new-instance v1, Ljava/util/LinkedHashSet;

    .line 37
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 36
    invoke-direct {v1, v0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportBundleFile$1;->schemeSet:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public canHandle(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Z
    .registers 4

    .line 51
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_35

    .line 52
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result p2

    if-gtz p2, :cond_35

    .line 53
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_35

    .line 54
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_35

    .line 55
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_35

    .line 56
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_33

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportBundleFile$1;->getSchemes()Ljava/util/Set;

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

    .line 41
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportProtoBundleFile:Ljava/lang/String;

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

    .line 46
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportBundleFile$1;->schemeSet:Ljava/util/Set;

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

    const-string v0, "bundle"

    .line 80
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 81
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    new-instance v1, Ljava/io/File;

    const-string v2, "."

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 82
    new-instance v1, Lorg/eclipse/jgit/transport/TransportBundleFile;

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/transport/TransportBundleFile;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/io/File;)V

    return-object v1

    .line 84
    :cond_23
    sget-object v0, Lorg/eclipse/jgit/transport/TransportLocal;->PROTO_LOCAL:Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/TransportProtocol;->open(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p1

    return-object p1
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const-string v0, "bundle"

    .line 64
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 65
    sget-object p3, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    new-instance v0, Ljava/io/File;

    const-string v1, "."

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p3

    .line 66
    new-instance v0, Lorg/eclipse/jgit/transport/TransportBundleFile;

    invoke-direct {v0, p2, p1, p3}, Lorg/eclipse/jgit/transport/TransportBundleFile;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/io/File;)V

    return-object v0

    .line 74
    :cond_23
    sget-object v0, Lorg/eclipse/jgit/transport/TransportLocal;->PROTO_LOCAL:Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/transport/TransportProtocol;->open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p1

    return-object p1
.end method
