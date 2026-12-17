###### Class org.eclipse.jgit.transport.TransportHttp (org.eclipse.jgit.transport.TransportHttp)
.class public Lorg/eclipse/jgit/transport/TransportHttp;
.super Lorg/eclipse/jgit/transport/HttpTransport;
.source "TransportHttp.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/WalkTransport;
.implements Lorg/eclipse/jgit/transport/PackTransport;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;,
        Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;,
        Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;,
        Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;,
        Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;,
        Lorg/eclipse/jgit/transport/TransportHttp$Service;,
        Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;,
        Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;
    }
.end annotation


# static fields
.field private static final LOG:Lorg/slf4j/Logger;

.field static final PROTO_FTP:Lorg/eclipse/jgit/transport/TransportProtocol;

.field static final PROTO_HTTP:Lorg/eclipse/jgit/transport/TransportProtocol;

.field private static final SVC_RECEIVE_PACK:Ljava/lang/String; = "git-receive-pack"

.field private static final SVC_UPLOAD_PACK:Ljava/lang/String; = "git-upload-pack"

.field private static final VERSION:[B


# instance fields
.field private authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

.field private baseUrl:Ljava/net/URL;

.field private final cookieFile:Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

.field private currentUri:Lorg/eclipse/jgit/transport/URIish;

.field private factory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

.field private factoryUsed:Z

.field private gitSession:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;

.field private headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final http:Lorg/eclipse/jgit/transport/HttpConfig;

.field private objectsUrl:Ljava/net/URL;

.field private final proxySelector:Ljava/net/ProxySelector;

.field private final relevantCookies:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation
.end field

.field private sslFailure:Z

.field private sslVerify:Z

.field private useSmartHttp:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 135
    const-class v0, Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 134
    sput-object v0, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    const-string v0, "version"

    .line 142
    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 141
    sput-object v0, Lorg/eclipse/jgit/transport/TransportHttp;->VERSION:[B

    .line 163
    new-instance v0, Lorg/eclipse/jgit/transport/TransportHttp$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/TransportHttp$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/TransportHttp;->PROTO_HTTP:Lorg/eclipse/jgit/transport/TransportProtocol;

    .line 209
    new-instance v0, Lorg/eclipse/jgit/transport/TransportHttp$2;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/TransportHttp$2;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/TransportHttp;->PROTO_FTP:Lorg/eclipse/jgit/transport/TransportProtocol;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 290
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/HttpTransport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    const/4 v0, 0x1

    .line 259
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->useSmartHttp:Z

    .line 261
    sget-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    const/4 v0, 0x0

    .line 267
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->sslFailure:Z

    .line 291
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/transport/TransportHttp;->setURI(Lorg/eclipse/jgit/transport/URIish;)V

    .line 292
    new-instance v0, Lorg/eclipse/jgit/transport/HttpConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/transport/HttpConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/transport/URIish;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->http:Lorg/eclipse/jgit/transport/HttpConfig;

    .line 293
    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->proxySelector:Ljava/net/ProxySelector;

    .line 294
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/HttpConfig;->isSslVerify()Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->sslVerify:Z

    .line 295
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/TransportHttp;->getCookieFileFromConfig(Lorg/eclipse/jgit/transport/HttpConfig;)Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->cookieFile:Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    .line 296
    iget-object p2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/TransportHttp;->filterCookies(Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;Ljava/net/URL;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->relevantCookies:Ljava/util/Set;

    .line 297
    invoke-static {}, Lorg/eclipse/jgit/transport/HttpTransport;->getConnectionFactory()Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->factory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 333
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/HttpTransport;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    const/4 v0, 0x1

    .line 259
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->useSmartHttp:Z

    .line 261
    sget-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    const/4 v0, 0x0

    .line 267
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->sslFailure:Z

    .line 334
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->setURI(Lorg/eclipse/jgit/transport/URIish;)V

    .line 335
    new-instance v0, Lorg/eclipse/jgit/transport/HttpConfig;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/HttpConfig;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->http:Lorg/eclipse/jgit/transport/HttpConfig;

    .line 336
    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->proxySelector:Ljava/net/ProxySelector;

    .line 337
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/HttpConfig;->isSslVerify()Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->sslVerify:Z

    .line 338
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/TransportHttp;->getCookieFileFromConfig(Lorg/eclipse/jgit/transport/HttpConfig;)Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->cookieFile:Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    .line 339
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/transport/TransportHttp;->filterCookies(Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;Ljava/net/URL;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->relevantCookies:Ljava/util/Set;

    .line 340
    invoke-static {}, Lorg/eclipse/jgit/transport/HttpTransport;->getConnectionFactory()Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->factory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/http/HttpConnection;)Z
    .registers 2

    .line 1319
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->isGzipContent(Lorg/eclipse/jgit/transport/http/HttpConnection;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/HttpConfig;
    .registers 1

    .line 255
    iget-object p0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->http:Lorg/eclipse/jgit/transport/HttpConfig;

    return-object p0
.end method

.method static synthetic access$10(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/HttpAuthMethod;
    .registers 1

    .line 261
    iget-object p0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    return-object p0
.end method

.method static synthetic access$11(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/lang/Throwable;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 829
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->handleSslFailure(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/transport/TransportHttp;)Ljava/net/URL;
    .registers 1

    .line 251
    iget-object p0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    return-object p0
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/URIish;Ljava/net/URL;Ljava/lang/String;)Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;
    .registers 4

    .line 591
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/TransportHttp;->createNotFoundException(Lorg/eclipse/jgit/transport/URIish;Ljava/net/URL;Ljava/lang/String;)Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;I)Lorg/eclipse/jgit/transport/URIish;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 927
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/transport/TransportHttp;->redirect(Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;I)Lorg/eclipse/jgit/transport/URIish;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 2

    .line 249
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->currentUri:Lorg/eclipse/jgit/transport/URIish;

    return-void
.end method

.method static synthetic access$6(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/URIish;
    .registers 1

    .line 249
    iget-object p0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->currentUri:Lorg/eclipse/jgit/transport/URIish;

    return-object p0
.end method

.method static synthetic access$7(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/URIish;)Ljava/net/URL;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    .line 300
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->toURL(Lorg/eclipse/jgit/transport/URIish;)Ljava/net/URL;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$8(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/net/URL;)V
    .registers 2

    .line 251
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    return-void
.end method

.method static synthetic access$9(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/HttpAuthMethod;)V
    .registers 2

    .line 261
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    return-void
.end method

.method static addHeaders(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/http/HttpConnection;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1106
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/16 v1, 0x3a

    .line 1109
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_23

    .line 1112
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    goto :goto_24

    :cond_23
    const/4 v3, 0x0

    :goto_24
    const/4 v4, 0x1

    if-eqz v3, :cond_7a

    .line 1114
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2e

    goto :goto_7a

    .line 1117
    :cond_2e
    invoke-static {v3, v2}, Lorg/eclipse/jgit/util/HttpSupport;->scanToken(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-eq v5, v6, :cond_4c

    .line 1118
    sget-object v1, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->invalidHeaderKey:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v2

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    goto :goto_4

    :cond_4c
    add-int/lit8 v1, v1, 0x1

    .line 1121
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1122
    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v5}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/nio/charset/CharsetEncoder;->canEncode(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_76

    .line 1123
    sget-object v1, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    .line 1124
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->invalidHeaderValue:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v2

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1123
    invoke-interface {v1, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    goto :goto_4

    .line 1126
    :cond_76
    invoke-interface {p0, v3, v1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1115
    :cond_7a
    :goto_7a
    sget-object v1, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    .line 1116
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->invalidHeaderFormat:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v2

    .line 1115
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    goto/16 :goto_4
.end method

.method private authFromUri(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/HttpAuthMethod;
    .registers 8

    const-string v0, "%2B"

    const-string v1, "+"

    .line 604
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v2

    .line 605
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v2, :cond_42

    if-eqz v3, :cond_42

    .line 610
    :try_start_11
    invoke-virtual {v2, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 611
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v5

    .line 610
    invoke-static {v2, v5}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 612
    invoke-virtual {v3, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 613
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    .line 612
    invoke-static {v0, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 614
    sget-object v1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->BASIC:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v1

    .line 615
    invoke-virtual {v1, v2, v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->authorize(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_36
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11 .. :try_end_36} :catch_37
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_11 .. :try_end_36} :catch_37

    return-object v1

    .line 619
    :catch_37
    sget-object v0, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->httpUserInfoDecodeError:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Object;)V

    .line 622
    :cond_42
    sget-object p1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object p1

    return-object p1
.end method

.method private connect(Ljava/lang/String;)Lorg/eclipse/jgit/transport/http/HttpConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;,
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 627
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/TransportHttp;->connect(Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)Lorg/eclipse/jgit/transport/http/HttpConnection;

    move-result-object p1

    return-object p1
.end method

.method private connect(Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)Lorg/eclipse/jgit/transport/http/HttpConnection;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;,
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 633
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->getServiceURL(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    .line 634
    sget-object v1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 635
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->currentUri:Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/TransportHttp;->authFromUri(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    :cond_1a
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v4, v1

    move v5, v2

    :goto_1f
    move v6, v3

    :goto_20
    :try_start_20
    const-string v7, "GET"

    .line 642
    sget-object v8, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;->GZIP:Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    invoke-virtual {p0, v7, v0, v8}, Lorg/eclipse/jgit/transport/TransportHttp;->httpOpen(Ljava/lang/String;Ljava/net/URL;Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;)Lorg/eclipse/jgit/transport/http/HttpConnection;

    move-result-object v7

    .line 643
    iget-boolean v8, p0, Lorg/eclipse/jgit/transport/TransportHttp;->useSmartHttp:Z
    :try_end_2a
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_20 .. :try_end_2a} :catch_204
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_20 .. :try_end_2a} :catch_202
    .catch Ljava/io/InterruptedIOException; {:try_start_20 .. :try_end_2a} :catch_1e7
    .catch Ljava/net/SocketException; {:try_start_20 .. :try_end_2a} :catch_1d8
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_20 .. :try_end_2a} :catch_1d2
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_2a} :catch_197

    const-string v9, "Accept"

    if-eqz v8, :cond_5a

    .line 644
    :try_start_2e
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "application/x-"

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "-advertisement"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 645
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v10, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, ", */*"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v9, v8}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5f

    :cond_5a
    const-string v8, "*/*"

    .line 647
    invoke-interface {v7, v9, v8}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 649
    :goto_5f
    sget-object v8, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    invoke-virtual {v8, p2}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6e

    const-string v8, "Git-Protocol"

    const-string v9, "version=2"

    .line 650
    invoke-interface {v7, v8, v9}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 654
    :cond_6e
    invoke-static {v7}, Lorg/eclipse/jgit/util/HttpSupport;->response(Lorg/eclipse/jgit/transport/http/HttpConnection;)I

    move-result v8

    .line 655
    invoke-virtual {p0, v7}, Lorg/eclipse/jgit/transport/TransportHttp;->processResponseCookies(Lorg/eclipse/jgit/transport/http/HttpConnection;)V

    const/16 v9, 0xc8

    if-eq v8, v9, :cond_17e

    const/16 v9, 0x191

    if-eq v8, v9, :cond_11e

    const/16 v9, 0x133

    if-eq v8, v9, :cond_d9

    const/16 v9, 0x134

    if-eq v8, v9, :cond_d9

    const/16 v9, 0x193

    if-eq v8, v9, :cond_be

    const/16 v9, 0x194

    if-eq v8, v9, :cond_b3

    packed-switch v8, :pswitch_data_206

    .line 718
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, " "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v7}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 719
    new-instance v8, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v8, v9, v7}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v8

    .line 668
    :cond_b3
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 669
    invoke-interface {v7}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v7

    .line 668
    invoke-direct {p0, v8, v0, v7}, Lorg/eclipse/jgit/transport/TransportHttp;->createNotFoundException(Lorg/eclipse/jgit/transport/URIish;Ljava/net/URL;Ljava/lang/String;)Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;

    move-result-object v7

    throw v7

    .line 692
    :cond_be
    new-instance v7, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 693
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v9

    iget-object v9, v9, Lorg/eclipse/jgit/internal/JGitText;->serviceNotPermitted:Ljava/lang/String;

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    iget-object v11, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    aput-object v11, v10, v2

    aput-object p1, v10, v3

    .line 692
    invoke-static {v9, v10}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v7

    .line 704
    :cond_d9
    :pswitch_d9
    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp;->http:Lorg/eclipse/jgit/transport/HttpConfig;

    invoke-virtual {v9}, Lorg/eclipse/jgit/transport/HttpConfig;->getFollowRedirects()Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    move-result-object v9

    sget-object v10, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->FALSE:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    if-eq v9, v10, :cond_104

    const-string v8, "Location"

    .line 711
    invoke-interface {v7, v8}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "info/refs"
    :try_end_eb
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_2e .. :try_end_eb} :catch_204
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_2e .. :try_end_eb} :catch_202
    .catch Ljava/io/InterruptedIOException; {:try_start_2e .. :try_end_eb} :catch_1e7
    .catch Ljava/net/SocketException; {:try_start_2e .. :try_end_eb} :catch_1d8
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_2e .. :try_end_eb} :catch_1d2
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_eb} :catch_197

    add-int/lit8 v9, v5, 0x1

    .line 710
    :try_start_ed
    invoke-direct {p0, v0, v7, v8, v5}, Lorg/eclipse/jgit/transport/TransportHttp;->redirect(Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;I)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v5

    .line 713
    invoke-virtual {p0, v5}, Lorg/eclipse/jgit/transport/TransportHttp;->setURI(Lorg/eclipse/jgit/transport/URIish;)V

    .line 714
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->getServiceURL(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0
    :try_end_f8
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_ed .. :try_end_f8} :catch_204
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_ed .. :try_end_f8} :catch_202
    .catch Ljava/io/InterruptedIOException; {:try_start_ed .. :try_end_f8} :catch_1e7
    .catch Ljava/net/SocketException; {:try_start_ed .. :try_end_f8} :catch_1d8
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_ed .. :try_end_f8} :catch_100
    .catch Ljava/io/IOException; {:try_start_ed .. :try_end_f8} :catch_fc

    move v6, v3

    move v5, v9

    goto/16 :goto_20

    :catch_fc
    move-exception v6

    move v5, v9

    goto/16 :goto_198

    :catch_100
    move-exception v7

    move v5, v9

    goto/16 :goto_1d3

    .line 705
    :cond_104
    :try_start_104
    new-instance v7, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 707
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v10

    iget-object v10, v10, Lorg/eclipse/jgit/internal/JGitText;->redirectsOff:Ljava/lang/String;

    new-array v11, v3, [Ljava/lang/Object;

    .line 708
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v11, v2

    .line 706
    invoke-static {v10, v11}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 705
    invoke-direct {v7, v9, v8}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v7

    .line 672
    :cond_11e
    invoke-static {v7, v4}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->scanResponse(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/util/Collection;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v7

    iput-object v7, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    .line 673
    invoke-virtual {v7}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v7

    sget-object v8, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    if-eq v7, v8, :cond_166

    .line 676
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp;->getCredentialsProvider()Lorg/eclipse/jgit/transport/CredentialsProvider;

    move-result-object v7

    if-eqz v7, :cond_158

    if-le v6, v3, :cond_139

    .line 681
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp;->currentUri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v7, v8}, Lorg/eclipse/jgit/transport/CredentialsProvider;->reset(Lorg/eclipse/jgit/transport/URIish;)V

    :cond_139
    const/4 v8, 0x3

    if-lt v8, v6, :cond_14a

    .line 683
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp;->currentUri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v8, v9, v7}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->authorize(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/transport/CredentialsProvider;)Z

    move-result v7

    if-eqz v7, :cond_14a

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_20

    .line 685
    :cond_14a
    new-instance v7, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 686
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v9

    iget-object v9, v9, Lorg/eclipse/jgit/internal/JGitText;->notAuthorized:Ljava/lang/String;

    .line 685
    invoke-direct {v7, v8, v9}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v7

    .line 678
    :cond_158
    new-instance v7, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 679
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v9

    iget-object v9, v9, Lorg/eclipse/jgit/internal/JGitText;->noCredentialsProvider:Ljava/lang/String;

    .line 678
    invoke-direct {v7, v8, v9}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v7

    .line 674
    :cond_166
    new-instance v7, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 675
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v9

    iget-object v9, v9, Lorg/eclipse/jgit/internal/JGitText;->authenticationNotSupported:Ljava/lang/String;

    new-array v10, v3, [Ljava/lang/Object;

    iget-object v11, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    aput-object v11, v10, v2

    .line 674
    invoke-static {v9, v10}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v7

    .line 662
    :cond_17e
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v8

    sget-object v9, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    if-ne v8, v9, :cond_196

    const-string v8, "WWW-Authenticate"

    .line 663
    invoke-interface {v7, v8}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_196

    .line 664
    invoke-static {v7, v4}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->scanResponse(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/util/Collection;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v8

    iput-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;
    :try_end_196
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_104 .. :try_end_196} :catch_204
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_104 .. :try_end_196} :catch_202
    .catch Ljava/io/InterruptedIOException; {:try_start_104 .. :try_end_196} :catch_1e7
    .catch Ljava/net/SocketException; {:try_start_104 .. :try_end_196} :catch_1d8
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_104 .. :try_end_196} :catch_1d2
    .catch Ljava/io/IOException; {:try_start_104 .. :try_end_196} :catch_197

    :cond_196
    return-object v7

    :catch_197
    move-exception v6

    .line 735
    :goto_198
    iget-object v7, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    invoke-virtual {v7}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v7

    sget-object v8, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    if-eq v7, v8, :cond_1bc

    if-nez v4, :cond_1a9

    .line 737
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 740
    :cond_1a9
    iget-object v6, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    invoke-virtual {v6}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 743
    sget-object v6, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {v6, v1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v6

    iput-object v6, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    goto/16 :goto_1f

    .line 749
    :cond_1bc
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotOpenService:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, v0, p1, v6}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_1d2
    move-exception v7

    .line 732
    :goto_1d3
    invoke-direct {p0, v7}, Lorg/eclipse/jgit/transport/TransportHttp;->handleSslFailure(Ljava/lang/Throwable;)V

    goto/16 :goto_20

    :catch_1d8
    move-exception p1

    .line 729
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 730
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->connectionFailed:Ljava/lang/String;

    .line 729
    invoke-direct {p2, v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_1e7
    move-exception p1

    .line 725
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 726
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->connectionTimeOut:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v2

    .line 725
    invoke-static {v4, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v1, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_202
    move-exception p1

    goto :goto_205

    :catch_204
    move-exception p1

    .line 722
    :goto_205
    throw p1

    :pswitch_data_206
    .packed-switch 0x12d
        :pswitch_d9
        :pswitch_d9
        :pswitch_d9
    .end packed-switch
.end method

.method private constructSslTrustItems(Ljava/lang/Throwable;)Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;
    .registers 8

    .line 875
    new-instance v0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;-><init>(Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;)V

    .line 876
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->sslFailureInfo:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    .line 877
    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportHttp;->currentUri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/transport/URIish;->setPass(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v1

    const/4 v5, 0x0

    aput-object v1, v4, v5

    .line 876
    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 878
    invoke-virtual {p1}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_26

    .line 880
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    .line 882
    :cond_26
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->sslFailureCause:Ljava/lang/String;

    new-array v4, v3, [Ljava/lang/Object;

    aput-object v2, v4, v5

    invoke-static {p1, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 884
    new-instance v2, Lorg/eclipse/jgit/transport/CredentialItem$InformationalMessage;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0xa

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 885
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 886
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->sslFailureTrustExplanation:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lorg/eclipse/jgit/transport/CredentialItem$InformationalMessage;-><init>(Ljava/lang/String;)V

    .line 884
    iput-object v2, v0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->message:Lorg/eclipse/jgit/transport/CredentialItem$InformationalMessage;

    .line 887
    new-instance p1, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->sslTrustNow:Ljava/lang/String;

    invoke-direct {p1, v1}, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;-><init>(Ljava/lang/String;)V

    iput-object p1, v0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->now:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    .line 888
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->local:Lorg/eclipse/jgit/lib/Repository;

    if-eqz p1, :cond_8c

    .line 889
    new-instance p1, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    .line 890
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->sslTrustForRepo:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Object;

    .line 891
    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportHttp;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v3

    aput-object v3, v2, v5

    .line 890
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;-><init>(Ljava/lang/String;)V

    .line 889
    iput-object p1, v0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->forRepo:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    .line 893
    :cond_8c
    new-instance p1, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    .line 894
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->sslTrustAlways:Ljava/lang/String;

    invoke-direct {p1, v1}, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;-><init>(Ljava/lang/String;)V

    .line 893
    iput-object p1, v0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->always:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    return-object v0
.end method

.method private createNotFoundException(Lorg/eclipse/jgit/transport/URIish;Ljava/net/URL;Ljava/lang/String;)Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p3, :cond_1c

    .line 594
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1c

    .line 595
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->uriNotFoundWithMessage:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p2, v3, v0

    aput-object p3, v3, v1

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_2a

    .line 598
    :cond_1c
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->uriNotFound:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, v0

    invoke-static {p3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 600
    :goto_2a
    new-instance p3, Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;

    invoke-direct {p3, p1, p2}, Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    return-object p3
.end method

.method private extractCookies(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation

    .line 788
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 789
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_37

    .line 796
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_1a

    return-object v0

    :cond_1a
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/net/HttpCookie;

    .line 797
    invoke-virtual {p1}, Ljava/net/HttpCookie;->getDomain()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_13

    const-string v2, "."

    .line 798
    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 v2, 0x1

    .line 799
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/net/HttpCookie;->setDomain(Ljava/lang/String;)V

    goto :goto_13

    .line 789
    :cond_37
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 791
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/net/HttpCookie;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_9
.end method

.method private static filterCookies(Ljava/util/Set;Ljava/net/URL;)Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/net/HttpCookie;",
            ">;",
            "Ljava/net/URL;",
            ")",
            "Ljava/util/Set<",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation

    .line 1207
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1208
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_10

    return-object v0

    :cond_10
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/HttpCookie;

    .line 1209
    invoke-virtual {v1}, Ljava/net/HttpCookie;->hasExpired()Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_9

    .line 1212
    :cond_1d
    invoke-virtual {p1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/net/HttpCookie;->getDomain()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/eclipse/jgit/transport/TransportHttp;->matchesCookieDomain(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2c

    goto :goto_9

    .line 1215
    :cond_2c
    invoke-virtual {p1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/net/HttpCookie;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/eclipse/jgit/transport/TransportHttp;->matchesCookiePath(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3b

    goto :goto_9

    .line 1218
    :cond_3b
    invoke-virtual {v1}, Ljava/net/HttpCookie;->getSecure()Z

    move-result v2

    if-eqz v2, :cond_4e

    const-string v2, "https"

    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4e

    goto :goto_9

    .line 1221
    :cond_4e
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9
.end method

.method private static filterCookies(Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;Ljava/net/URL;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;",
            "Ljava/net/URL;",
            ")",
            "Ljava/util/Set<",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_c

    const/4 v0, 0x1

    .line 1190
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->getCookies(Z)Ljava/util/Set;

    move-result-object p0

    invoke-static {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->filterCookies(Ljava/util/Set;Ljava/net/URL;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 1192
    :cond_c
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method private varargs getConnection(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/io/InputStream;Ljava/lang/String;Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/http/HttpConnection;",
            "Ljava/io/InputStream;",
            "Ljava/lang/String;",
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
            Ljava/io/IOException;
        }
    .end annotation

    .line 362
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/transport/TransportHttp;->isSmartHttp(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 363
    invoke-virtual {p2}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_13

    .line 364
    :cond_d
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    move-object p2, v0

    .line 365
    :goto_13
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/transport/TransportHttp;->readSmartHeaders(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 366
    new-instance p3, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;

    invoke-direct {p3, p0, p2, p4, p5}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;-><init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/io/InputStream;Ljava/util/Collection;[Ljava/lang/String;)V

    goto :goto_20

    .line 371
    :cond_1c
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/TransportHttp;->newDumbConnection(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/WalkFetchConnection;

    move-result-object p3

    :goto_20
    const-string p2, "Server"

    .line 373
    invoke-interface {p1, p2}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/transport/BaseConnection;->setPeerUserAgent(Ljava/lang/String;)V

    .line 374
    check-cast p3, Lorg/eclipse/jgit/transport/FetchConnection;

    return-object p3
.end method

.method private getCookieFileFromConfig(Lorg/eclipse/jgit/transport/HttpConfig;)Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;
    .registers 10

    .line 1162
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/HttpConfig;->getCookieFile()Ljava/lang/String;

    move-result-object v0

    .line 1163
    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_75

    const/4 v1, 0x0

    const/4 v3, 0x1

    .line 1165
    :try_start_d
    iget-object v4, p0, Lorg/eclipse/jgit/transport/TransportHttp;->local:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v4, :cond_18

    iget-object v4, p0, Lorg/eclipse/jgit/transport/TransportHttp;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v4

    goto :goto_1a

    :cond_18
    sget-object v4, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    :goto_1a
    const-string v5, "~/"

    .line 1167
    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_30

    .line 1168
    invoke-virtual {v4}, Lorg/eclipse/jgit/util/FS;->userHome()Ljava/io/File;

    move-result-object v5

    const/4 v6, 0x2

    invoke-virtual {v0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    goto :goto_54

    .line 1170
    :cond_30
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1171
    invoke-virtual {v5}, Ljava/io/File;->isAbsolute()Z

    move-result v6

    if-nez v6, :cond_53

    .line 1172
    invoke-virtual {v4, v2, v0}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 1173
    sget-object v5, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    .line 1174
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->cookieFilePathRelative:Ljava/lang/String;

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v4, v7, v1

    .line 1173
    invoke-static {v6, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    goto :goto_54

    :cond_53
    move-object v4, v5

    .line 1177
    :goto_54
    invoke-static {p1}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;->getInstance(Lorg/eclipse/jgit/transport/HttpConfig;)Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;

    move-result-object p1

    .line 1178
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;->getEntry(Ljava/nio/file/Path;)Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    move-result-object p1
    :try_end_60
    .catch Ljava/nio/file/InvalidPathException; {:try_start_d .. :try_end_60} :catch_61

    return-object p1

    :catch_61
    move-exception p1

    .line 1180
    sget-object v4, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    .line 1181
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->couldNotReadCookieFile:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v1

    .line 1180
    invoke-static {v5, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_75
    return-object v2
.end method

.method private getServiceURL(Ljava/lang/String;)Ljava/net/URL;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 1004
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1005
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1007
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_1b

    .line 1008
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1b
    const-string v2, "info/refs"

    .line 1010
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1012
    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->useSmartHttp:Z

    if-eqz v2, :cond_3c

    const-string v2, "?"

    .line 1013
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_2f

    const/16 v2, 0x3f

    goto :goto_31

    :cond_2f
    const/16 v2, 0x26

    :goto_31
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, "service="

    .line 1014
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1015
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1018
    :cond_3c
    new-instance p1, Ljava/net/URL;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_45
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_45} :catch_46

    return-object p1

    :catch_46
    move-exception p1

    .line 1020
    new-instance v1, Lorg/eclipse/jgit/errors/NotSupportedException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidURL:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    aput-object v4, v0, v3

    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private handleSslFailure(Ljava/lang/Throwable;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 830
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->sslFailure:Z

    const/4 v1, 0x1

    if-nez v0, :cond_12

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/TransportHttp;->trustInsecureSslConnection(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 837
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->sslFailure:Z

    return-void

    .line 831
    :cond_12
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 833
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->sslFailureExceptionMessage:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 834
    iget-object v4, p0, Lorg/eclipse/jgit/transport/TransportHttp;->currentUri:Lorg/eclipse/jgit/transport/URIish;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/URIish;->setPass(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v1, v5

    .line 832
    invoke-static {v3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 831
    invoke-direct {v0, v2, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private isGzipContent(Lorg/eclipse/jgit/transport/http/HttpConnection;)Z
    .registers 5

    const-string v0, "Content-Encoding"

    .line 1320
    invoke-interface {p1, v0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "gzip"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    const-string v1, "x-gzip"

    .line 1321
    invoke-interface {p1, v0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const/4 p1, 0x0

    return p1

    :cond_1c
    const/4 p1, 0x1

    return p1
.end method

.method private isSmartHttp(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/lang/String;)Z
    .registers 5

    .line 1314
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "application/x-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "-advertisement"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1315
    invoke-interface {p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getContentType()Ljava/lang/String;

    move-result-object p1

    .line 1316
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private isValidRedirect(Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 978
    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "://"

    .line 979
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_14

    return v1

    .line 983
    :cond_14
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 984
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 985
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    const-string p1, "https"

    .line 986
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v1

    .line 992
    :cond_2d
    invoke-virtual {p2, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_34

    return v1

    :cond_34
    const/4 p1, 0x1

    return p1
.end method

.method static matchesCookieDomain(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 1269
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 1270
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1271
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    return v1

    .line 1274
    :cond_14
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1c

    return v2

    .line 1277
    :cond_1c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr v0, p1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 p1, 0x2e

    if-ne p0, p1, :cond_2f

    return v1

    :cond_2f
    return v2
.end method

.method static matchesCookiePath(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 1304
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const-string v0, "/"

    .line 1307
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_21

    .line 1308
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1310
    :cond_21
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private newDumbConnection(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/WalkFetchConnection;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    .line 479
    new-instance v0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->objectsUrl:Ljava/net/URL;

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;-><init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/net/URL;)V

    const/4 v1, 0x0

    .line 481
    :try_start_8
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->toBufferedReader(Ljava/io/InputStream;)Ljava/io/BufferedReader;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_d6

    .line 482
    :try_start_c
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->readAdvertisedImpl(Ljava/io/BufferedReader;)Ljava/util/Map;

    move-result-object v2
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_cf

    if-eqz p1, :cond_15

    .line 483
    :try_start_12
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_d6

    :cond_15
    const-string p1, "HEAD"

    .line 485
    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c6

    .line 492
    new-instance v3, Ljava/net/URL;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    invoke-direct {v3, v4, p1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 493
    sget-object v4, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;->GZIP:Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    const-string v5, "GET"

    .line 490
    invoke-virtual {p0, v5, v3, v4}, Lorg/eclipse/jgit/transport/TransportHttp;->httpOpen(Ljava/lang/String;Ljava/net/URL;Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;)Lorg/eclipse/jgit/transport/http/HttpConnection;

    move-result-object v3

    .line 494
    invoke-static {v3}, Lorg/eclipse/jgit/util/HttpSupport;->response(Lorg/eclipse/jgit/transport/http/HttpConnection;)I

    move-result v4

    const/16 v5, 0xc8

    if-eq v4, v5, :cond_5d

    const/16 p1, 0x194

    if-ne v4, p1, :cond_3a

    goto/16 :goto_c6

    .line 520
    :cond_3a
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 521
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotReadHEAD:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v5

    const/4 v4, 0x1

    .line 522
    invoke-interface {v3}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    .line 520
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    .line 498
    :cond_5d
    :try_start_5d
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/transport/TransportHttp;->openInputStream(Lorg/eclipse/jgit/transport/http/HttpConnection;)Ljava/io/InputStream;

    move-result-object v3

    .line 497
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/transport/TransportHttp;->toBufferedReader(Ljava/io/InputStream;)Ljava/io/BufferedReader;

    move-result-object v3
    :try_end_65
    .catchall {:try_start_5d .. :try_end_65} :catchall_bc

    .line 499
    :try_start_65
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_94

    const-string v5, "ref: "

    .line 500
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_94

    const/4 v5, 0x5

    .line 501
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 502
    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/Ref;

    if-nez v5, :cond_87

    .line 504
    new-instance v5, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v6, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v5, v6, v4, v1}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 505
    :cond_87
    new-instance v4, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-direct {v4, p1, v5}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    .line 506
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ae

    :cond_94
    if-eqz v4, :cond_ae

    .line 507
    invoke-static {v4}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_ae

    .line 508
    new-instance v5, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v6, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 509
    invoke-static {v4}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 508
    invoke-direct {v5, v6, p1, v4}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 510
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ae
    .catchall {:try_start_65 .. :try_end_ae} :catchall_b4

    :cond_ae
    :goto_ae
    if-eqz v3, :cond_c6

    .line 512
    :try_start_b0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    goto :goto_c6

    :catchall_b4
    move-exception p1

    move-object v1, p1

    if-eqz v3, :cond_bb

    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    :cond_bb
    throw v1
    :try_end_bc
    .catchall {:try_start_b0 .. :try_end_bc} :catchall_bc

    :catchall_bc
    move-exception p1

    if-eqz v1, :cond_c5

    if-eq v1, p1, :cond_c4

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c4
    move-object p1, v1

    :cond_c5
    throw p1

    .line 526
    :cond_c6
    :goto_c6
    new-instance p1, Lorg/eclipse/jgit/transport/WalkFetchConnection;

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/transport/WalkFetchConnection;-><init>(Lorg/eclipse/jgit/transport/WalkTransport;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;)V

    .line 527
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->available(Ljava/util/Map;)V

    return-object p1

    :catchall_cf
    move-exception v1

    if-eqz p1, :cond_d5

    .line 483
    :try_start_d2
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    :cond_d5
    throw v1
    :try_end_d6
    .catchall {:try_start_d2 .. :try_end_d6} :catchall_d6

    :catchall_d6
    move-exception p1

    if-eqz v1, :cond_df

    if-eq v1, p1, :cond_de

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_de
    move-object p1, v1

    :cond_df
    throw p1
.end method

.method private readSmartHeaders(Ljava/io/InputStream;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xe

    new-array v1, v0, [B

    .line 1336
    invoke-virtual {p1}, Ljava/io/InputStream;->markSupported()Z

    move-result v2

    if-eqz v2, :cond_96

    .line 1340
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->mark(I)V

    const/4 v2, 0x0

    .line 1341
    invoke-static {p1, v1, v2, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    const/16 v0, 0xb

    const/4 v3, 0x4

    .line 1344
    invoke-static {v1, v3, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    sget-object v4, Lorg/eclipse/jgit/transport/TransportHttp;->VERSION:[B

    invoke-static {v0, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_30

    const/16 v0, 0xc

    aget-byte v0, v1, v0

    const/16 v4, 0x31

    if-lt v0, v4, :cond_30

    const/16 v4, 0x39

    if-gt v0, v4, :cond_30

    .line 1348
    invoke-virtual {p1}, Ljava/io/InputStream;->reset()V

    return-void

    :cond_30
    aget-byte v0, v1, v3

    const/16 v3, 0x23

    const/4 v4, 0x1

    if-ne v0, v3, :cond_7c

    .line 1355
    invoke-virtual {p1}, Ljava/io/InputStream;->reset()V

    .line 1356
    new-instance v0, Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/PacketLineIn;-><init>(Ljava/io/InputStream;)V

    .line 1357
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "# service="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1358
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object p2

    .line 1359
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_63

    .line 1364
    :cond_58
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_58

    return-void

    .line 1360
    :cond_63
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 1361
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->expectedGot:Ljava/lang/String;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p1, v5, v2

    aput-object p2, v5, v4

    .line 1360
    invoke-static {v3, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v0

    .line 1352
    :cond_7c
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 1353
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->expectedPktLineWithService:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v2

    .line 1352
    invoke-static {v0, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    .line 1337
    :cond_96
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 1338
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->inputStreamMustSupportMark:Ljava/lang/String;

    .line 1337
    invoke-direct {p1, p2, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1
.end method

.method private redirect(Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;I)Lorg/eclipse/jgit/transport/URIish;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_ed

    .line 930
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_ed

    .line 935
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->http:Lorg/eclipse/jgit/transport/HttpConfig;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/HttpConfig;->getMaxRedirects()I

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x2

    if-ge p4, v2, :cond_c7

    .line 942
    :try_start_14
    new-instance v2, Ljava/net/URI;

    invoke-direct {v2, p2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 946
    invoke-virtual {v2}, Ljava/net/URI;->getUserInfo()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_25

    move v5, v1

    goto :goto_26

    :cond_25
    move v5, v0

    .line 947
    :goto_26
    invoke-virtual {p1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v6

    .line 948
    invoke-virtual {p1}, Ljava/net/URL;->toURI()Ljava/net/URI;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/net/URI;->resolve(Ljava/net/URI;)Ljava/net/URI;

    move-result-object p1

    if-nez v5, :cond_40

    .line 949
    invoke-virtual {p1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    move v2, v1

    goto :goto_41

    :cond_40
    move v2, v0

    .line 950
    :goto_41
    invoke-virtual {p1}, Ljava/net/URI;->toASCIIString()Ljava/lang/String;

    move-result-object p1

    .line 951
    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    invoke-direct {p0, v5, p1, p3}, Lorg/eclipse/jgit/transport/TransportHttp;->isValidRedirect(Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_92

    .line 956
    invoke-virtual {p1, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p1, v1, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 957
    new-instance p3, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {p3, p1}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    if-eqz v2, :cond_65

    .line 959
    sget-object v2, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    .line 961
    :cond_65
    sget-object v2, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v2}, Lorg/slf4j/Logger;->isInfoEnabled()Z

    move-result v5

    if-eqz v5, :cond_91

    .line 962
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->redirectHttp:Ljava/lang/String;

    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/Object;

    .line 963
    iget-object v7, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v7, p1}, Lorg/eclipse/jgit/transport/URIish;->setPass(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object p1

    aput-object p1, v6, v1

    .line 964
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v6, v0

    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    aput-object p1, v6, v4

    aput-object p3, v6, v3

    .line 962
    invoke-static {v5, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1}, Lorg/slf4j/Logger;->info(Ljava/lang/String;)V

    :cond_91
    return-object p3

    .line 952
    :cond_92
    new-instance p3, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p4, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 953
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->redirectBlocked:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    .line 954
    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    aput-object v5, v3, v1

    aput-object p1, v3, v0

    .line 953
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 952
    invoke-direct {p3, p4, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p3
    :try_end_ac
    .catch Ljava/net/URISyntaxException; {:try_start_14 .. :try_end_ac} :catch_ac

    :catch_ac
    move-exception p1

    .line 968
    new-instance p3, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p4, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 969
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidRedirectLocation:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    .line 970
    iget-object v4, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    aput-object v4, v3, v1

    aput-object p2, v3, v0

    .line 969
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 968
    invoke-direct {p3, p4, p2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    .line 936
    :cond_c7
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 937
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->redirectLimitExceeded:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Object;

    .line 938
    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportHttp;->http:Lorg/eclipse/jgit/transport/HttpConfig;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/HttpConfig;->getMaxRedirects()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    aput-object v1, v2, v0

    aput-object p2, v2, v4

    .line 937
    invoke-static {p4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 936
    invoke-direct {p1, p3, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    .line 931
    :cond_ed
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 932
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->redirectLocationMissing:Ljava/lang/String;

    new-array p4, v0, [Ljava/lang/Object;

    .line 933
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    aput-object v0, p4, v1

    .line 932
    invoke-static {p3, p4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 931
    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1
.end method

.method private setCookieHeader(Lorg/eclipse/jgit/transport/http/HttpConnection;)V
    .registers 6

    .line 1133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1134
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->relevantCookies:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_21

    .line 1142
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_20

    const-string v1, "Cookie"

    .line 1143
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_20
    return-void

    .line 1134
    :cond_21
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/HttpCookie;

    .line 1135
    invoke-virtual {v2}, Ljava/net/HttpCookie;->hasExpired()Z

    move-result v3

    if-nez v3, :cond_b

    .line 1136
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_38

    const/16 v3, 0x3b

    .line 1137
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1139
    :cond_38
    invoke-virtual {v2}, Ljava/net/HttpCookie;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b
.end method

.method private smartPush(Ljava/lang/String;Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PushConnection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 563
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 564
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->readSmartHeaders(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 565
    new-instance p1, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;-><init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/io/InputStream;)V

    const-string p3, "Server"

    .line 566
    invoke-interface {p2, p3}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;->setPeerUserAgent(Ljava/lang/String;)V

    return-object p1
.end method

.method private toBufferedReader(Ljava/io/InputStream;)Ljava/io/BufferedReader;
    .registers 5

    .line 532
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object v0
.end method

.method private toURL(Lorg/eclipse/jgit/transport/URIish;)Ljava/net/URL;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    .line 301
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "/"

    .line 302
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x2f

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 305
    :cond_1f
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private trustInsecureSslConnection(Ljava/lang/Throwable;)Z
    .registers 6

    .line 841
    instance-of v0, p1, Ljava/security/cert/CertificateException;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 842
    instance-of v0, p1, Ljava/security/cert/CertPathBuilderException;

    if-nez v0, :cond_d

    .line 843
    instance-of v0, p1, Ljava/security/cert/CertPathValidatorException;

    if-eqz v0, :cond_5f

    .line 846
    :cond_d
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp;->getCredentialsProvider()Lorg/eclipse/jgit/transport/CredentialsProvider;

    move-result-object v0

    if-eqz v0, :cond_5f

    .line 848
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->constructSslTrustItems(Ljava/lang/Throwable;)Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;

    move-result-object p1

    .line 849
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->items()[Lorg/eclipse/jgit/transport/CredentialItem;

    move-result-object v2

    .line 850
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/CredentialsProvider;->supports([Lorg/eclipse/jgit/transport/CredentialItem;)Z

    move-result v3

    if-eqz v3, :cond_5f

    .line 851
    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v0, v3, v2}, Lorg/eclipse/jgit/transport/CredentialsProvider;->get(Lorg/eclipse/jgit/transport/URIish;[Lorg/eclipse/jgit/transport/CredentialItem;)Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 854
    iget-object v0, p1, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->now:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;->getValue()Z

    move-result v0

    .line 855
    iget-object v2, p1, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->forRepo:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    const/4 v3, 0x1

    if-eqz v2, :cond_3e

    .line 856
    iget-object v2, p1, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->forRepo:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;->getValue()Z

    move-result v2

    if-eqz v2, :cond_3e

    move v2, v3

    goto :goto_3f

    :cond_3e
    move v2, v1

    .line 857
    :goto_3f
    iget-object p1, p1, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->always:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;->getValue()Z

    move-result p1

    if-nez v0, :cond_4b

    if-nez v2, :cond_4b

    if-eqz p1, :cond_5f

    .line 859
    :cond_4b
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->sslVerify:Z

    if-eqz p1, :cond_53

    .line 861
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/TransportHttp;->updateSslVerifyUser(Z)V

    goto :goto_5e

    :cond_53
    if-eqz v2, :cond_5e

    .line 863
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lorg/eclipse/jgit/transport/TransportHttp;->updateSslVerify(Lorg/eclipse/jgit/lib/StoredConfig;Z)V

    :cond_5e
    :goto_5e
    return v3

    :cond_5f
    return v1
.end method

.method private updateSslVerify(Lorg/eclipse/jgit/lib/StoredConfig;Z)V
    .registers 6

    .line 902
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 903
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v1

    if-lez v1, :cond_42

    .line 905
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_42
    const-string v1, "http"

    const-string v2, "sslVerify"

    .line 907
    invoke-virtual {p1, v1, v0, v2, p2}, Lorg/eclipse/jgit/lib/StoredConfig;->setBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 910
    :try_start_49
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_4c} :catch_4d

    goto :goto_59

    :catch_4d
    move-exception p1

    .line 912
    sget-object p2, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->sslVerifyCannotSave:Ljava/lang/String;

    invoke-interface {p2, v0, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_59
    return-void
.end method

.method private updateSslVerifyUser(Z)V
    .registers 4

    .line 919
    :try_start_0
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getUserConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    .line 920
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->updateSslVerify(Lorg/eclipse/jgit/lib/StoredConfig;Z)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b} :catch_e
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_0 .. :try_end_b} :catch_c

    goto :goto_18

    :catch_c
    move-exception p1

    goto :goto_f

    :catch_e
    move-exception p1

    .line 923
    :goto_f
    sget-object v0, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_18
    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 573
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->gitSession:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;

    if-eqz v0, :cond_a

    .line 574
    invoke-interface {v0}, Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;->close()V

    const/4 v0, 0x0

    .line 575
    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->gitSession:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;

    :cond_a
    return-void
.end method

.method public getHttpConnectionFactory()Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;
    .registers 2

    .line 410
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->factory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    return-object v0
.end method

.method protected httpOpen(Ljava/lang/String;Ljava/net/URL;Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;)Lorg/eclipse/jgit/transport/http/HttpConnection;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_e6

    if-eqz p2, :cond_e6

    if-eqz p3, :cond_e6

    .line 1040
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->proxySelector:Ljava/net/ProxySelector;

    invoke-static {v0, p2}, Lorg/eclipse/jgit/util/HttpSupport;->proxyFor(Ljava/net/ProxySelector;Ljava/net/URL;)Ljava/net/Proxy;

    move-result-object v0

    const/4 v1, 0x1

    .line 1041
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->factoryUsed:Z

    .line 1042
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->factory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    invoke-interface {v1, p2, v0}, Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;->create(Ljava/net/URL;Ljava/net/Proxy;)Lorg/eclipse/jgit/transport/http/HttpConnection;

    move-result-object v0

    .line 1044
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->gitSession:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;

    if-nez v1, :cond_27

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->factory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    instance-of v2, v1, Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2;

    if-eqz v2, :cond_27

    .line 1045
    check-cast v1, Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2;

    invoke-interface {v1}, Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2;->newSession()Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->gitSession:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;

    .line 1047
    :cond_27
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->gitSession:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;

    if-eqz v1, :cond_3c

    .line 1049
    :try_start_2b
    iget-boolean p2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->sslVerify:Z

    invoke-interface {v1, v0, p2}, Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;->configure(Lorg/eclipse/jgit/transport/http/HttpConnection;Z)Lorg/eclipse/jgit/transport/http/HttpConnection;
    :try_end_30
    .catch Ljava/security/GeneralSecurityException; {:try_start_2b .. :try_end_30} :catch_31

    goto :goto_4f

    :catch_31
    move-exception p1

    .line 1051
    new-instance p2, Ljava/io/IOException;

    invoke-virtual {p1}, Ljava/security/GeneralSecurityException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 1053
    :cond_3c
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->sslVerify:Z

    if-nez v1, :cond_4f

    const-string v1, "https"

    invoke-virtual {p2}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4f

    .line 1055
    invoke-static {v0}, Lorg/eclipse/jgit/util/HttpSupport;->disableSslVerify(Lorg/eclipse/jgit/transport/http/HttpConnection;)V

    :cond_4f
    :goto_4f
    const/4 p2, 0x0

    .line 1060
    invoke-interface {v0, p2}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setInstanceFollowRedirects(Z)V

    .line 1062
    invoke-interface {v0, p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 1063
    invoke-interface {v0, p2}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setUseCaches(Z)V

    .line 1064
    sget-object p1, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;->GZIP:Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    if-ne p3, p1, :cond_64

    const-string p1, "Accept-Encoding"

    const-string p2, "gzip"

    .line 1065
    invoke-interface {v0, p1, p2}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_64
    const-string p1, "Pragma"

    const-string p2, "no-cache"

    .line 1067
    invoke-interface {v0, p1, p2}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1068
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->http:Lorg/eclipse/jgit/transport/HttpConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/HttpConfig;->getUserAgent()Ljava/lang/String;

    move-result-object p1

    const-string p2, "User-Agent"

    if-eqz p1, :cond_7f

    .line 1069
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->http:Lorg/eclipse/jgit/transport/HttpConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/HttpConfig;->getUserAgent()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p2, p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8c

    .line 1070
    :cond_7f
    invoke-static {}, Lorg/eclipse/jgit/transport/UserAgent;->get()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_8c

    .line 1071
    invoke-static {}, Lorg/eclipse/jgit/transport/UserAgent;->get()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p2, p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1073
    :cond_8c
    :goto_8c
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp;->getTimeout()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_9b

    mul-int/lit16 p1, p1, 0x3e8

    .line 1076
    invoke-interface {v0, p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setConnectTimeout(I)V

    .line 1077
    invoke-interface {v0, p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setReadTimeout(I)V

    .line 1079
    :cond_9b
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->http:Lorg/eclipse/jgit/transport/HttpConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/HttpConfig;->getExtraHeaders()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->addHeaders(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/util/List;)V

    .line 1081
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->relevantCookies:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_af

    .line 1082
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/TransportHttp;->setCookieHeader(Lorg/eclipse/jgit/transport/http/HttpConnection;)V

    .line 1085
    :cond_af
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->headers:Ljava/util/Map;

    if-eqz p1, :cond_e0

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_e0

    .line 1086
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->headers:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_c3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_ca

    goto :goto_e0

    :cond_ca
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 1087
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {v0, p3, p2}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c3

    .line 1090
    :cond_e0
    :goto_e0
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->configureRequest(Lorg/eclipse/jgit/transport/http/HttpConnection;)V

    return-object v0

    :cond_e6
    const/4 p1, 0x0

    .line 1037
    throw p1
.end method

.method public openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;,
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 452
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/TransportHttp;->openFetch(Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;

    move-result-object v0

    return-object v0
.end method

.method public varargs openFetch(Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 11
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

    .line 461
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->protocol:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    if-nez v0, :cond_6

    .line 463
    sget-object v0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    :cond_6
    const-string v1, "git-upload-pack"

    .line 465
    invoke-direct {p0, v1, v0}, Lorg/eclipse/jgit/transport/TransportHttp;->connect(Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)Lorg/eclipse/jgit/transport/http/HttpConnection;

    move-result-object v3
    :try_end_c
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_0 .. :try_end_c} :catch_44
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_0 .. :try_end_c} :catch_42
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c} :catch_33

    const/4 v0, 0x0

    .line 466
    :try_start_d
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/transport/TransportHttp;->openInputStream(Lorg/eclipse/jgit/transport/http/HttpConnection;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_29

    :try_start_11
    const-string v5, "git-upload-pack"

    move-object v2, p0

    move-object v4, v1

    move-object v6, p1

    move-object v7, p2

    .line 467
    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/transport/TransportHttp;->getConnection(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/io/InputStream;Ljava/lang/String;Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;

    move-result-object p1
    :try_end_1b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_21

    if-eqz v1, :cond_20

    .line 469
    :try_start_1d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_20
    return-object p1

    :catchall_21
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_28

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_28
    throw v0
    :try_end_29
    .catchall {:try_start_1d .. :try_end_29} :catchall_29

    :catchall_29
    move-exception p1

    if-eqz v0, :cond_32

    if-eq v0, p1, :cond_31

    :try_start_2e
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31
    move-object p1, v0

    :cond_32
    throw p1
    :try_end_33
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_2e .. :try_end_33} :catch_44
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_2e .. :try_end_33} :catch_42
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_33} :catch_33

    :catch_33
    move-exception p1

    .line 473
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->errorReadingInfoRefs:Ljava/lang/String;

    invoke-direct {p2, v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_42
    move-exception p1

    goto :goto_45

    :catch_44
    move-exception p1

    .line 471
    :goto_45
    throw p1
.end method

.method final openInputStream(Lorg/eclipse/jgit/transport/http/HttpConnection;)Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1149
    invoke-interface {p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 1150
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->isGzipContent(Lorg/eclipse/jgit/transport/http/HttpConnection;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 1151
    new-instance p1, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p1, v0}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v0, p1

    :cond_10
    return-object v0
.end method

.method public openPush()Lorg/eclipse/jgit/transport/PushConnection;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const-string v0, "git-receive-pack"

    .line 541
    :try_start_2
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/TransportHttp;->connect(Ljava/lang/String;)Lorg/eclipse/jgit/transport/http/HttpConnection;

    move-result-object v1
    :try_end_6
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_2 .. :try_end_6} :catch_5a
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_2 .. :try_end_6} :catch_58
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_6} :catch_49

    const/4 v2, 0x0

    .line 542
    :try_start_7
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/transport/TransportHttp;->openInputStream(Lorg/eclipse/jgit/transport/http/HttpConnection;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_3f

    .line 543
    :try_start_b
    invoke-direct {p0, v1, v0}, Lorg/eclipse/jgit/transport/TransportHttp;->isSmartHttp(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 544
    invoke-direct {p0, v0, v1, v3}, Lorg/eclipse/jgit/transport/TransportHttp;->smartPush(Ljava/lang/String;Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PushConnection;

    move-result-object v0
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_37

    if-eqz v3, :cond_1a

    .line 553
    :try_start_17
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_3f

    :cond_1a
    return-object v0

    .line 545
    :cond_1b
    :try_start_1b
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->useSmartHttp:Z

    if-nez v0, :cond_2b

    .line 546
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->smartHTTPPushDisabled:Ljava/lang/String;

    .line 547
    new-instance v1, Lorg/eclipse/jgit/errors/NotSupportedException;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 550
    :cond_2b
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->remoteDoesNotSupportSmartHTTPPush:Ljava/lang/String;

    .line 551
    new-instance v1, Lorg/eclipse/jgit/errors/NotSupportedException;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_37
    .catchall {:try_start_1b .. :try_end_37} :catchall_37

    :catchall_37
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_3e

    .line 553
    :try_start_3b
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_3e
    throw v2
    :try_end_3f
    .catchall {:try_start_3b .. :try_end_3f} :catchall_3f

    :catchall_3f
    move-exception v0

    if-eqz v2, :cond_48

    if-eq v2, v0, :cond_47

    :try_start_44
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_47
    move-object v0, v2

    :cond_48
    throw v0
    :try_end_49
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_44 .. :try_end_49} :catch_5a
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_44 .. :try_end_49} :catch_58
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_49} :catch_49

    :catch_49
    move-exception v0

    .line 557
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->errorReadingInfoRefs:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_58
    move-exception v0

    goto :goto_5b

    :catch_5a
    move-exception v0

    .line 555
    :goto_5b
    throw v0
.end method

.method processResponseCookies(Lorg/eclipse/jgit/transport/http/HttpConnection;)V
    .registers 7

    .line 755
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->cookieFile:Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    if-eqz v0, :cond_73

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->http:Lorg/eclipse/jgit/transport/HttpConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/HttpConfig;->getSaveCookies()Z

    move-result v0

    if-eqz v0, :cond_73

    .line 756
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    const-string v1, "Set-Cookie"

    .line 759
    invoke-interface {p1, v1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderFields(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 760
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_24

    .line 762
    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/transport/TransportHttp;->extractCookies(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 761
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_24
    const-string v1, "Set-Cookie2"

    .line 764
    invoke-interface {p1, v1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderFields(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 765
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_37

    .line 767
    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->extractCookies(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 766
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 769
    :cond_37
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_73

    const/4 p1, 0x0

    .line 772
    :try_start_3e
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->cookieFile:Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->getCookies(Z)Ljava/util/Set;

    move-result-object v1

    .line 773
    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 774
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->cookieFile:Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->write(Ljava/net/URL;)V

    .line 775
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->relevantCookies:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_53} :catch_58
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3e .. :try_end_53} :catch_56
    .catch Ljava/lang/InterruptedException; {:try_start_3e .. :try_end_53} :catch_54

    goto :goto_73

    :catch_54
    move-exception v0

    goto :goto_59

    :catch_56
    move-exception v0

    goto :goto_59

    :catch_58
    move-exception v0

    .line 778
    :goto_59
    sget-object v1, Lorg/eclipse/jgit/transport/TransportHttp;->LOG:Lorg/slf4j/Logger;

    .line 779
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->couldNotPersistCookies:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    .line 780
    iget-object v4, p0, Lorg/eclipse/jgit/transport/TransportHttp;->cookieFile:Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->getPath()Ljava/nio/file/Path;

    move-result-object v4

    aput-object v4, v3, p1

    .line 778
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_73
    :goto_73
    return-void
.end method

.method public setAdditionalHeaders(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 588
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->headers:Ljava/util/Map;

    return-void
.end method

.method public setHttpConnectionFactory(Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;)V
    .registers 3

    .line 395
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->factoryUsed:Z

    if-nez v0, :cond_7

    .line 398
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->factory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    return-void

    .line 396
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->httpFactoryInUse:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setPreemptiveBasicAuthentication(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 435
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->factoryUsed:Z

    if-nez v0, :cond_27

    .line 438
    invoke-static {p1}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 439
    invoke-static {p2}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_1e

    .line 442
    :cond_11
    sget-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->BASIC:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v0

    .line 443
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->authorize(Ljava/lang/String;Ljava/lang/String;)V

    .line 444
    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    goto :goto_26

    .line 440
    :cond_1e
    :goto_1e
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->currentUri:Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->authFromUri(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->authMethod:Lorg/eclipse/jgit/transport/HttpAuthMethod;

    :goto_26
    return-void

    .line 436
    :cond_27
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->httpPreAuthTooLate:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected setURI(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 318
    :try_start_0
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->currentUri:Lorg/eclipse/jgit/transport/URIish;

    .line 319
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->toURL(Lorg/eclipse/jgit/transport/URIish;)Ljava/net/URL;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    .line 320
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->baseUrl:Ljava/net/URL;

    const-string v2, "objects/"

    invoke-direct {v0, v1, v2}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->objectsUrl:Ljava/net/URL;
    :try_end_13
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_13} :catch_14

    return-void

    :catch_14
    move-exception v0

    .line 322
    new-instance v1, Lorg/eclipse/jgit/errors/NotSupportedException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidURL:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setUseSmartHttp(Z)V
    .registers 2

    .line 354
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/TransportHttp;->useSmartHttp:Z

    return-void
.end method

.method wrongContentType(Ljava/lang/String;Ljava/lang/String;)Ljava/io/IOException;
    .registers 6

    .line 1156
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->expectedReceivedContentType:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1157
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    return-object p2
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.AnonymousClass1 (org.eclipse.jgit.transport.TransportHttp$1)
.class Lorg/eclipse/jgit/transport/TransportHttp$1;
.super Lorg/eclipse/jgit/transport/TransportProtocol;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp;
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

    .line 163
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;-><init>()V

    const-string v0, "http"

    const-string v1, "https"

    .line 164
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$1;->schemeNames:[Ljava/lang/String;

    .line 167
    new-instance v1, Ljava/util/LinkedHashSet;

    .line 168
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 167
    invoke-direct {v1, v0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$1;->schemeSet:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public getDefaultPort()I
    .registers 2

    const/16 v0, 0x50

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 172
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportProtoHTTP:Ljava/lang/String;

    return-object v0
.end method

.method public getOptionalFields()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 188
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->USER:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 189
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PASS:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    sget-object v2, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PORT:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 188
    invoke-static {v0, v1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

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

    .line 182
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 183
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 182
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

    .line 177
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$1;->schemeSet:Ljava/util/Set;

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 205
    new-instance v0, Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 200
    new-instance p3, Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/transport/TransportHttp;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    return-object p3
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.AnonymousClass2 (org.eclipse.jgit.transport.TransportHttp$2)
.class Lorg/eclipse/jgit/transport/TransportHttp$2;
.super Lorg/eclipse/jgit/transport/TransportProtocol;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 209
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefaultPort()I
    .registers 2

    const/16 v0, 0x15

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 212
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportProtoFTP:Ljava/lang/String;

    return-object v0
.end method

.method public getOptionalFields()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 228
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->USER:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 229
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PASS:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    sget-object v2, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PORT:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 228
    invoke-static {v0, v1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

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

    .line 222
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 223
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 222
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

    const-string v0, "ftp"

    .line 217
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 240
    new-instance p3, Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/transport/TransportHttp;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    return-object p3
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.AcceptEncoding (org.eclipse.jgit.transport.TransportHttp$AcceptEncoding)
.class public final enum Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;
.super Ljava/lang/Enum;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AcceptEncoding"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

.field public static final enum GZIP:Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

.field public static final enum UNSPECIFIED:Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 151
    new-instance v0, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    const-string v1, "UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;-><init>(Ljava/lang/String;I)V

    .line 155
    sput-object v0, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;->UNSPECIFIED:Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    .line 157
    new-instance v1, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    const-string v3, "GZIP"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;-><init>(Ljava/lang/String;I)V

    .line 160
    sput-object v1, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;->GZIP:Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 150
    sput-object v3, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 150
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.CredentialItems (org.eclipse.jgit.transport.TransportHttp$CredentialItems)
.class Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;
.super Ljava/lang/Object;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CredentialItems"
.end annotation


# instance fields
.field always:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

.field forRepo:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

.field message:Lorg/eclipse/jgit/transport/CredentialItem$InformationalMessage;

.field now:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 805
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;)V
    .registers 2

    .line 805
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;-><init>()V

    return-void
.end method


# virtual methods
.method public items()[Lorg/eclipse/jgit/transport/CredentialItem;
    .registers 8

    .line 822
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->forRepo:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_17

    new-array v0, v1, [Lorg/eclipse/jgit/transport/CredentialItem;

    .line 823
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->message:Lorg/eclipse/jgit/transport/CredentialItem$InformationalMessage;

    aput-object v1, v0, v4

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->now:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    aput-object v1, v0, v3

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->always:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    aput-object v1, v0, v2

    return-object v0

    :cond_17
    const/4 v5, 0x4

    new-array v5, v5, [Lorg/eclipse/jgit/transport/CredentialItem;

    .line 825
    iget-object v6, p0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->message:Lorg/eclipse/jgit/transport/CredentialItem$InformationalMessage;

    aput-object v6, v5, v4

    iget-object v4, p0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->now:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    aput-object v4, v5, v3

    aput-object v0, v5, v2

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$CredentialItems;->always:Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;

    aput-object v0, v5, v1

    return-object v5
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.HttpObjectDB (org.eclipse.jgit.transport.TransportHttp$HttpObjectDB)
.class Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;
.super Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "HttpObjectDB"
.end annotation


# instance fields
.field private final httpObjectsUrl:Ljava/net/URL;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportHttp;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/net/URL;)V
    .registers 3

    .line 1372
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;-><init>()V

    .line 1373
    iput-object p2, p0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->httpObjectsUrl:Ljava/net/URL;

    return-void
.end method

.method private duplicateAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;
    .registers 6

    .line 1508
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->duplicateAdvertisementsOf:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private invalidAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;
    .registers 6

    .line 1504
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidAdvertisementOf:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private outOfOrderAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;
    .registers 6

    .line 1500
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->advertisementOfCameBefore:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method close()V
    .registers 1

    return-void
.end method

.method getAlternates()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    const-string v0, "info/http-alternates"

    .line 1384
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->readAlternates(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v0
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    :try_start_7
    const-string v0, "info/alternates"

    .line 1390
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->readAlternates(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v0
    :try_end_d
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_d} :catch_e

    return-object v0

    :catch_e
    const/4 v0, 0x0

    return-object v0
.end method

.method getPackNames()Ljava/util/Collection;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1414
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :try_start_6
    const-string v2, "info/packs"

    .line 1415
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->openReader(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object v2
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_44

    .line 1417
    :goto_c
    :try_start_c
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_37

    .line 1418
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_19

    goto :goto_37

    :cond_19
    const-string v4, "P pack-"

    .line 1420
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_32

    const-string v4, ".pack"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_32

    const/4 v4, 0x2

    .line 1422
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 1421
    :cond_32
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->invalidAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object v1

    throw v1
    :try_end_37
    .catchall {:try_start_c .. :try_end_37} :catchall_3d

    :cond_37
    :goto_37
    if-eqz v2, :cond_3c

    .line 1425
    :try_start_39
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    :cond_3c
    return-object v0

    :catchall_3d
    move-exception v1

    if-eqz v2, :cond_43

    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    :cond_43
    throw v1
    :try_end_44
    .catchall {:try_start_39 .. :try_end_44} :catchall_44

    :catchall_44
    move-exception v2

    if-eqz v1, :cond_4d

    if-eq v1, v2, :cond_4e

    :try_start_49
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_4e

    :cond_4d
    move-object v1, v2

    :cond_4e
    :goto_4e
    throw v1
    :try_end_4f
    .catch Ljava/io/FileNotFoundException; {:try_start_49 .. :try_end_4f} :catch_4f

    :catch_4f
    return-object v0
.end method

.method getURI()Lorg/eclipse/jgit/transport/URIish;
    .registers 3

    .line 1378
    new-instance v0, Lorg/eclipse/jgit/transport/URIish;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->httpObjectsUrl:Ljava/net/URL;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/net/URL;)V

    return-object v0
.end method

.method open(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1432
    sget-object v0, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;->UNSPECIFIED:Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->open(Ljava/lang/String;Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;

    move-result-object p1

    return-object p1
.end method

.method open(Ljava/lang/String;Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1437
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->httpObjectsUrl:Ljava/net/URL;

    .line 1438
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0, p1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 1439
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    const-string v0, "GET"

    invoke-virtual {p1, v0, v1, p2}, Lorg/eclipse/jgit/transport/TransportHttp;->httpOpen(Ljava/lang/String;Ljava/net/URL;Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;)Lorg/eclipse/jgit/transport/http/HttpConnection;

    move-result-object p1

    .line 1440
    invoke-static {p1}, Lorg/eclipse/jgit/util/HttpSupport;->response(Lorg/eclipse/jgit/transport/http/HttpConnection;)I

    move-result p2

    const/16 v0, 0xc8

    if-eq p2, v0, :cond_58

    const/16 v0, 0x194

    if-eq p2, v0, :cond_4e

    .line 1454
    new-instance p2, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1455
    invoke-static {p1}, Lorg/eclipse/jgit/util/HttpSupport;->response(Lorg/eclipse/jgit/transport/http/HttpConnection;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1456
    invoke-interface {p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1454
    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1452
    :cond_4e
    new-instance p1, Ljava/io/FileNotFoundException;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1442
    :cond_58
    iget-object p2, p0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->openInputStream(Lorg/eclipse/jgit/transport/http/HttpConnection;)Ljava/io/InputStream;

    move-result-object p2

    .line 1446
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/TransportHttp;->access$0(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/http/HttpConnection;)Z

    move-result v0

    if-nez v0, :cond_71

    .line 1447
    invoke-interface {p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getContentLength()I

    move-result p1

    .line 1448
    new-instance v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;

    int-to-long v1, p1

    invoke-direct {v0, p2, v1, v2}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;-><init>(Ljava/io/InputStream;J)V

    return-object v0

    .line 1450
    :cond_71
    new-instance p1, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;-><init>(Ljava/io/InputStream;)V

    return-object p1
.end method

.method openAlternate(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1401
    new-instance v0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    new-instance v2, Ljava/net/URL;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->httpObjectsUrl:Ljava/net/URL;

    invoke-direct {v2, v3, p1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;-><init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/net/URL;)V

    return-object v0
.end method

.method openReader(Ljava/lang/String;)Ljava/io/BufferedReader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1408
    sget-object v0, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;->GZIP:Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->open(Ljava/lang/String;Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    .line 1409
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object v0
.end method

.method readAdvertisedImpl(Ljava/io/BufferedReader;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    .line 1462
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 1464
    :goto_5
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_c

    return-object v0

    :cond_c
    const/16 v2, 0x9

    .line 1468
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_82

    add-int/lit8 v3, v2, 0x1

    .line 1475
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 1476
    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    const-string v2, "^{}"

    .line 1477
    invoke-virtual {v3, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6d

    .line 1478
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x3

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 1479
    invoke-virtual {v0, v3}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/Ref;

    if-eqz v4, :cond_68

    .line 1483
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    if-nez v5, :cond_52

    .line 1486
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    .line 1487
    sget-object v5, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 1488
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-direct {v2, v5, v3, v4, v1}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1486
    invoke-virtual {v0, v3, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 1484
    :cond_52
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->duplicateAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object p1

    throw p1

    .line 1481
    :cond_68
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->outOfOrderAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object p1

    throw p1

    .line 1490
    :cond_6d
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    .line 1491
    sget-object v4, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v2, v4, v3, v1}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1490
    invoke-virtual {v0, v3, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    if-nez v1, :cond_7d

    goto :goto_5

    .line 1493
    :cond_7d
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->duplicateAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object p1

    throw p1

    .line 1470
    :cond_82
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/TransportHttp$HttpObjectDB;->invalidAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object p1

    throw p1
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.LongPollService (org.eclipse.jgit.transport.TransportHttp$LongPollService)
.class Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;
.super Lorg/eclipse/jgit/transport/TransportHttp$Service;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LongPollService"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportHttp;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V
    .registers 4

    .line 1933
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    .line 1934
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/TransportHttp$Service;-><init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V

    return-void
.end method


# virtual methods
.method execute()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1940
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;->close()V

    .line 1941
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    if-nez v0, :cond_c

    .line 1942
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;->sendRequest()V

    .line 1943
    :cond_c
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;->openResponse()V

    .line 1944
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;->in:Lorg/eclipse/jgit/util/io/UnionInputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/TransportHttp;->openInputStream(Lorg/eclipse/jgit/transport/http/HttpConnection;)Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/io/UnionInputStream;->add(Ljava/io/InputStream;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.MultiRequestService (org.eclipse.jgit.transport.TransportHttp$MultiRequestService)
.class Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;
.super Lorg/eclipse/jgit/transport/TransportHttp$Service;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MultiRequestService"
.end annotation


# instance fields
.field finalRequest:Z

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportHttp;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V
    .registers 4

    .line 1893
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    .line 1894
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/TransportHttp$Service;-><init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V

    return-void
.end method


# virtual methods
.method execute()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1900
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;->close()V

    .line 1902
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    if-nez v0, :cond_2d

    .line 1903
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2a

    .line 1909
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->finalRequest:Z

    if-eqz v0, :cond_1a

    return-void

    .line 1911
    :cond_1a
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 1912
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->startingReadStageWithoutWrittenRequestDataPendingIsNotSupported:Ljava/lang/String;

    .line 1911
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v0

    .line 1915
    :cond_2a
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->sendRequest()V

    .line 1918
    :cond_2d
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;->reset()V

    .line 1920
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->openResponse()V

    .line 1922
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->in:Lorg/eclipse/jgit/util/io/UnionInputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/TransportHttp;->openInputStream(Lorg/eclipse/jgit/transport/http/HttpConnection;)Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/io/UnionInputStream;->add(Ljava/io/InputStream;)V

    .line 1923
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->finalRequest:Z

    if-nez v0, :cond_4d

    .line 1924
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->in:Lorg/eclipse/jgit/util/io/UnionInputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->execute:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/io/UnionInputStream;->add(Ljava/io/InputStream;)V

    :cond_4d
    const/4 v0, 0x0

    .line 1925
    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    return-void
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.Service (org.eclipse.jgit.transport.TransportHttp$Service)
.class abstract Lorg/eclipse/jgit/transport/TransportHttp$Service;
.super Ljava/lang/Object;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x400
    name = "Service"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;,
        Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$HttpAuthMethod$Type:[I


# instance fields
.field protected conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

.field protected final execute:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;

.field final in:Lorg/eclipse/jgit/util/io/UnionInputStream;

.field protected out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

.field protected final protocolVersion:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

.field protected final requestType:Ljava/lang/String;

.field protected final responseType:Ljava/lang/String;

.field protected final serviceName:Ljava/lang/String;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportHttp;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$HttpAuthMethod$Type()[I
    .registers 3

    .line 1597
    sget-object v0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->$SWITCH_TABLE$org$eclipse$jgit$transport$HttpAuthMethod$Type:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->values()[Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->BASIC:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->DIGEST:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NEGOTIATE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->$SWITCH_TABLE$org$eclipse$jgit$transport$HttpAuthMethod$Type:[I

    return-object v0
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V
    .registers 5

    .line 1615
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    .line 1614
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1616
    iput-object p2, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->serviceName:Ljava/lang/String;

    .line 1617
    iput-object p3, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->protocolVersion:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    .line 1618
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "application/x-"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "-request"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->requestType:Ljava/lang/String;

    .line 1619
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "-result"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->responseType:Ljava/lang/String;

    .line 1621
    new-instance p1, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;-><init>(Lorg/eclipse/jgit/transport/TransportHttp$Service;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    .line 1622
    new-instance p1, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;-><init>(Lorg/eclipse/jgit/transport/TransportHttp$Service;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->execute:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;

    .line 1623
    new-instance p2, Lorg/eclipse/jgit/util/io/UnionInputStream;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/io/InputStream;

    const/4 v0, 0x0

    aput-object p1, p3, v0

    invoke-direct {p2, p3}, Lorg/eclipse/jgit/util/io/UnionInputStream;-><init>([Ljava/io/InputStream;)V

    iput-object p2, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->in:Lorg/eclipse/jgit/util/io/UnionInputStream;

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/transport/TransportHttp$Service;)Lorg/eclipse/jgit/transport/TransportHttp;
    .registers 1

    .line 1597
    iget-object p0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    return-object p0
.end method


# virtual methods
.method abstract execute()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method getInputStream()Ljava/io/InputStream;
    .registers 2

    .line 1830
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->in:Lorg/eclipse/jgit/util/io/UnionInputStream;

    return-object v0
.end method

.method getOutputStream()Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;
    .registers 2

    .line 1826
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    return-object v0
.end method

.method openResponse()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1812
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-static {v0}, Lorg/eclipse/jgit/util/HttpSupport;->response(Lorg/eclipse/jgit/transport/http/HttpConnection;)I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_2b

    .line 1818
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getContentType()Ljava/lang/String;

    move-result-object v0

    .line 1819
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->responseType:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    return-void

    .line 1820
    :cond_19
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-interface {v1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1821
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->responseType:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lorg/eclipse/jgit/transport/TransportHttp;->wrongContentType(Ljava/lang/String;Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    .line 1814
    :cond_2b
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1815
    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-interface {v3}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1814
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v1
.end method

.method openStream()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1627
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    new-instance v1, Ljava/net/URL;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v2}, Lorg/eclipse/jgit/transport/TransportHttp;->access$2(Lorg/eclipse/jgit/transport/TransportHttp;)Ljava/net/URL;

    move-result-object v2

    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->serviceName:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 1628
    sget-object v2, Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;->GZIP:Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;

    const-string v3, "POST"

    .line 1627
    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/transport/TransportHttp;->httpOpen(Ljava/lang/String;Ljava/net/URL;Lorg/eclipse/jgit/transport/TransportHttp$AcceptEncoding;)Lorg/eclipse/jgit/transport/http/HttpConnection;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    const/4 v1, 0x0

    .line 1629
    invoke-interface {v0, v1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setInstanceFollowRedirects(Z)V

    .line 1630
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setDoOutput(Z)V

    .line 1631
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    const-string v1, "Content-Type"

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->requestType:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1632
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    const-string v1, "Accept"

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->responseType:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1633
    sget-object v0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->protocolVersion:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 1634
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    const-string v1, "Git-Protocol"

    const-string v2, "version=2"

    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_48
    return-void
.end method

.method sendRequest()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1641
    new-instance v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    .line 1642
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v1}, Lorg/eclipse/jgit/transport/TransportHttp;->access$1(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/HttpConfig;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/HttpConfig;->getPostBuffer()I

    move-result v1

    .line 1641
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(I)V

    const/4 v1, 0x0

    .line 1643
    :try_start_10
    new-instance v2, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v2, v0}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_15
    .catchall {:try_start_10 .. :try_end_15} :catchall_38

    .line 1644
    :try_start_15
    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    invoke-virtual {v3, v2, v1}, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 1645
    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;->length()J

    move-result-wide v3

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->length()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-gez v3, :cond_2a

    .line 1646
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2e

    .line 1647
    :cond_2a
    :try_start_2a
    invoke-virtual {v2}, Ljava/util/zip/GZIPOutputStream;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_38

    goto :goto_45

    :catchall_2e
    move-exception v0

    :try_start_2f
    invoke-virtual {v2}, Ljava/util/zip/GZIPOutputStream;->close()V

    throw v0
    :try_end_33
    .catchall {:try_start_2f .. :try_end_33} :catchall_33

    :catchall_33
    move-exception v2

    move-object v14, v2

    move-object v2, v0

    move-object v0, v14

    goto :goto_3a

    :catchall_38
    move-exception v0

    move-object v2, v1

    :goto_3a
    if-eqz v2, :cond_42

    if-eq v2, v0, :cond_41

    :try_start_3e
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    move-object v0, v2

    :cond_42
    throw v0
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_43} :catch_43

    .line 1650
    :catch_43
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    .line 1654
    :goto_45
    const-class v2, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-static {v2}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v5, v1

    move v7, v3

    :goto_4f
    move v6, v4

    .line 1666
    :goto_50
    :try_start_50
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp$Service;->openStream()V

    .line 1667
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->out:Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    if-eq v0, v8, :cond_60

    .line 1668
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    const-string v9, "Content-Encoding"

    const-string v10, "gzip"

    invoke-interface {v8, v9, v10}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1671
    :cond_60
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->length()J

    move-result-wide v9

    long-to-int v9, v9

    invoke-interface {v8, v9}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setFixedLengthStreamingMode(I)V
    :try_end_6a
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_50 .. :try_end_6a} :catch_263
    .catch Ljava/net/SocketException; {:try_start_50 .. :try_end_6a} :catch_261
    .catch Ljava/io/InterruptedIOException; {:try_start_50 .. :try_end_6a} :catch_25f
    .catch Ljava/io/IOException; {:try_start_50 .. :try_end_6a} :catch_21e

    .line 1672
    :try_start_6a
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-interface {v8}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8
    :try_end_70
    .catchall {:try_start_6a .. :try_end_70} :catchall_213

    .line 1673
    :try_start_70
    invoke-virtual {v0, v8, v1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_20a

    if-eqz v8, :cond_78

    .line 1674
    :try_start_75
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_213

    .line 1676
    :cond_78
    :try_start_78
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-static {v8}, Lorg/eclipse/jgit/util/HttpSupport;->response(Lorg/eclipse/jgit/transport/http/HttpConnection;)I

    move-result v8

    const/16 v9, 0x12d

    const/4 v10, 0x2

    if-eq v8, v9, :cond_190

    const/16 v9, 0x12e

    if-eq v8, v9, :cond_190

    const/16 v9, 0x133

    if-eq v8, v9, :cond_190

    const/16 v9, 0x134

    if-eq v8, v9, :cond_190

    const/16 v9, 0x191

    if-eq v8, v9, :cond_d3

    const/16 v9, 0x193

    if-eq v8, v9, :cond_b1

    const/16 v9, 0x194

    if-eq v8, v9, :cond_9c

    return-void

    .line 1683
    :cond_9c
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v9, v8, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    iget-object v10, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-interface {v10}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getURL()Ljava/net/URL;

    move-result-object v10

    .line 1684
    iget-object v11, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-interface {v11}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v11

    .line 1683
    invoke-static {v8, v9, v10, v11}, Lorg/eclipse/jgit/transport/TransportHttp;->access$3(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/URIish;Ljava/net/URL;Ljava/lang/String;)Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;

    move-result-object v8

    throw v8

    .line 1687
    :cond_b1
    new-instance v8, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v9, v9, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 1689
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v11

    iget-object v11, v11, Lorg/eclipse/jgit/internal/JGitText;->serviceNotPermitted:Ljava/lang/String;

    new-array v10, v10, [Ljava/lang/Object;

    .line 1690
    iget-object v12, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v12}, Lorg/eclipse/jgit/transport/TransportHttp;->access$2(Lorg/eclipse/jgit/transport/TransportHttp;)Ljava/net/URL;

    move-result-object v12

    aput-object v12, v10, v3

    iget-object v12, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->serviceName:Ljava/lang/String;

    aput-object v12, v10, v4

    .line 1688
    invoke-static {v11, v10}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 1687
    invoke-direct {v8, v9, v10}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v8

    .line 1719
    :cond_d3
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-static {v8, v2}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->scanResponse(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/util/Collection;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v8

    .line 1720
    invoke-static {}, Lorg/eclipse/jgit/transport/TransportHttp$Service;->$SWITCH_TABLE$org$eclipse$jgit$transport$HttpAuthMethod$Type()[I

    move-result-object v9

    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v10

    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->ordinal()I

    move-result v10

    aget v9, v9, v10

    if-eq v9, v4, :cond_172

    const/4 v10, 0x4

    if-eq v9, v10, :cond_107

    .line 1746
    sget-object v9, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NEGOTIATE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-interface {v2, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    if-eqz v5, :cond_fd

    .line 1748
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v9

    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v10

    if-eq v9, v10, :cond_116

    :cond_fd
    if-eqz v5, :cond_115

    .line 1750
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_115

    .line 1734
    :cond_107
    sget-object v9, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NEGOTIATE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-interface {v2, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    if-eqz v5, :cond_115

    .line 1736
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_115
    :goto_115
    move v6, v4

    .line 1756
    :cond_116
    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v9, v8}, Lorg/eclipse/jgit/transport/TransportHttp;->access$9(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/HttpAuthMethod;)V
    :try_end_11b
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_78 .. :try_end_11b} :catch_263
    .catch Ljava/net/SocketException; {:try_start_78 .. :try_end_11b} :catch_261
    .catch Ljava/io/InterruptedIOException; {:try_start_78 .. :try_end_11b} :catch_25f
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_11b} :catch_21e

    .line 1758
    :try_start_11b
    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/TransportHttp;->getCredentialsProvider()Lorg/eclipse/jgit/transport/CredentialsProvider;

    move-result-object v5

    if-eqz v5, :cond_158

    if-le v6, v4, :cond_12e

    .line 1764
    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v9}, Lorg/eclipse/jgit/transport/TransportHttp;->access$6(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v9

    invoke-virtual {v5, v9}, Lorg/eclipse/jgit/transport/CredentialsProvider;->reset(Lorg/eclipse/jgit/transport/URIish;)V

    :cond_12e
    const/4 v9, 0x3

    if-lt v9, v6, :cond_148

    .line 1766
    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v9}, Lorg/eclipse/jgit/transport/TransportHttp;->access$10(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v9

    .line 1767
    iget-object v10, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v10}, Lorg/eclipse/jgit/transport/TransportHttp;->access$6(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v10

    invoke-virtual {v9, v10, v5}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->authorize(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/transport/CredentialsProvider;)Z

    move-result v5

    if-eqz v5, :cond_148

    add-int/lit8 v6, v6, 0x1

    move-object v5, v8

    goto/16 :goto_50

    .line 1768
    :cond_148
    new-instance v5, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v9, v9, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 1769
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v10

    iget-object v10, v10, Lorg/eclipse/jgit/internal/JGitText;->notAuthorized:Ljava/lang/String;

    .line 1768
    invoke-direct {v5, v9, v10}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v5

    .line 1760
    :cond_158
    new-instance v5, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v9, v9, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 1761
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v10

    iget-object v10, v10, Lorg/eclipse/jgit/internal/JGitText;->noCredentialsProvider:Ljava/lang/String;

    .line 1760
    invoke-direct {v5, v9, v10}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v5
    :try_end_168
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_11b .. :try_end_168} :catch_16c
    .catch Ljava/net/SocketException; {:try_start_11b .. :try_end_168} :catch_261
    .catch Ljava/io/InterruptedIOException; {:try_start_11b .. :try_end_168} :catch_25f
    .catch Ljava/io/IOException; {:try_start_11b .. :try_end_168} :catch_168

    :catch_168
    move-exception v6

    move-object v5, v8

    goto/16 :goto_21f

    :catch_16c
    move-exception v5

    move-object v14, v8

    move-object v8, v5

    move-object v5, v14

    goto/16 :goto_264

    .line 1722
    :cond_172
    :try_start_172
    new-instance v8, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v9, v9, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 1724
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v10

    iget-object v10, v10, Lorg/eclipse/jgit/internal/JGitText;->authenticationNotSupported:Ljava/lang/String;

    new-array v11, v4, [Ljava/lang/Object;

    .line 1725
    iget-object v12, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-interface {v12}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getURL()Ljava/net/URL;

    move-result-object v12

    aput-object v12, v11, v3

    .line 1723
    invoke-static {v10, v11}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 1722
    invoke-direct {v8, v9, v10}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v8

    .line 1699
    :cond_190
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v8}, Lorg/eclipse/jgit/transport/TransportHttp;->access$1(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/HttpConfig;

    move-result-object v8

    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/HttpConfig;->getFollowRedirects()Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    move-result-object v8

    sget-object v9, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->TRUE:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    if-eq v8, v9, :cond_19f

    return-void

    .line 1703
    :cond_19f
    iget-object v8, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-interface {v9}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getURL()Ljava/net/URL;

    move-result-object v9

    .line 1704
    iget-object v11, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    const-string v12, "Location"

    invoke-interface {v11, v12}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1705
    new-instance v12, Ljava/lang/StringBuilder;

    const/16 v13, 0x2f

    invoke-static {v13}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v13, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->serviceName:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12
    :try_end_1c4
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_172 .. :try_end_1c4} :catch_263
    .catch Ljava/net/SocketException; {:try_start_172 .. :try_end_1c4} :catch_261
    .catch Ljava/io/InterruptedIOException; {:try_start_172 .. :try_end_1c4} :catch_25f
    .catch Ljava/io/IOException; {:try_start_172 .. :try_end_1c4} :catch_21e

    add-int/lit8 v13, v7, 0x1

    .line 1703
    :try_start_1c6
    invoke-static {v8, v9, v11, v12, v7}, Lorg/eclipse/jgit/transport/TransportHttp;->access$4(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;I)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v7

    invoke-static {v8, v7}, Lorg/eclipse/jgit/transport/TransportHttp;->access$5(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/URIish;)V
    :try_end_1cd
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_1c6 .. :try_end_1cd} :catch_207
    .catch Ljava/net/SocketException; {:try_start_1c6 .. :try_end_1cd} :catch_261
    .catch Ljava/io/InterruptedIOException; {:try_start_1c6 .. :try_end_1cd} :catch_25f
    .catch Ljava/io/IOException; {:try_start_1c6 .. :try_end_1cd} :catch_204

    .line 1707
    :try_start_1cd
    iget-object v7, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v7}, Lorg/eclipse/jgit/transport/TransportHttp;->access$6(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v8

    invoke-static {v7, v8}, Lorg/eclipse/jgit/transport/TransportHttp;->access$7(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/URIish;)Ljava/net/URL;

    move-result-object v8

    invoke-static {v7, v8}, Lorg/eclipse/jgit/transport/TransportHttp;->access$8(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/net/URL;)V
    :try_end_1da
    .catch Ljava/net/MalformedURLException; {:try_start_1cd .. :try_end_1da} :catch_1dd
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_1cd .. :try_end_1da} :catch_207
    .catch Ljava/net/SocketException; {:try_start_1cd .. :try_end_1da} :catch_261
    .catch Ljava/io/InterruptedIOException; {:try_start_1cd .. :try_end_1da} :catch_25f
    .catch Ljava/io/IOException; {:try_start_1cd .. :try_end_1da} :catch_204

    move v7, v13

    goto/16 :goto_50

    :catch_1dd
    move-exception v7

    .line 1709
    :try_start_1de
    new-instance v8, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    iget-object v9, v9, Lorg/eclipse/jgit/transport/TransportHttp;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 1711
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v11

    iget-object v11, v11, Lorg/eclipse/jgit/internal/JGitText;->invalidRedirectLocation:Ljava/lang/String;

    new-array v10, v10, [Ljava/lang/Object;

    .line 1712
    iget-object v12, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v12}, Lorg/eclipse/jgit/transport/TransportHttp;->access$2(Lorg/eclipse/jgit/transport/TransportHttp;)Ljava/net/URL;

    move-result-object v12

    aput-object v12, v10, v3

    iget-object v12, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v12}, Lorg/eclipse/jgit/transport/TransportHttp;->access$6(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v12

    aput-object v12, v10, v4

    .line 1710
    invoke-static {v11, v10}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 1709
    invoke-direct {v8, v9, v10, v7}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v8
    :try_end_204
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_1de .. :try_end_204} :catch_207
    .catch Ljava/net/SocketException; {:try_start_1de .. :try_end_204} :catch_261
    .catch Ljava/io/InterruptedIOException; {:try_start_1de .. :try_end_204} :catch_25f
    .catch Ljava/io/IOException; {:try_start_1de .. :try_end_204} :catch_204

    :catch_204
    move-exception v6

    move v7, v13

    goto :goto_21f

    :catch_207
    move-exception v8

    move v7, v13

    goto :goto_264

    :catchall_20a
    move-exception v9

    if-eqz v8, :cond_210

    .line 1674
    :try_start_20d
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    :cond_210
    throw v9
    :try_end_211
    .catchall {:try_start_20d .. :try_end_211} :catchall_211

    :catchall_211
    move-exception v8

    goto :goto_215

    :catchall_213
    move-exception v8

    move-object v9, v1

    :goto_215
    if-eqz v9, :cond_21d

    if-eq v9, v8, :cond_21c

    :try_start_219
    invoke-virtual {v9, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_21c
    move-object v8, v9

    :cond_21d
    throw v8
    :try_end_21e
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_219 .. :try_end_21e} :catch_263
    .catch Ljava/net/SocketException; {:try_start_219 .. :try_end_21e} :catch_261
    .catch Ljava/io/InterruptedIOException; {:try_start_219 .. :try_end_21e} :catch_25f
    .catch Ljava/io/IOException; {:try_start_219 .. :try_end_21e} :catch_21e

    :catch_21e
    move-exception v6

    :goto_21f
    if-eqz v5, :cond_231

    .line 1787
    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v5}, Lorg/eclipse/jgit/transport/TransportHttp;->access$10(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v5

    .line 1788
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v5

    sget-object v8, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    if-eq v5, v8, :cond_230

    goto :goto_231

    .line 1806
    :cond_230
    throw v6

    .line 1797
    :cond_231
    :goto_231
    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v5}, Lorg/eclipse/jgit/transport/TransportHttp;->access$10(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    if-eq v5, v6, :cond_24c

    .line 1798
    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v5}, Lorg/eclipse/jgit/transport/TransportHttp;->access$10(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1801
    :cond_24c
    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    sget-object v6, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {v6, v1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v6

    invoke-static {v5, v6}, Lorg/eclipse/jgit/transport/TransportHttp;->access$9(Lorg/eclipse/jgit/transport/TransportHttp;Lorg/eclipse/jgit/transport/HttpAuthMethod;)V

    .line 1802
    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v5}, Lorg/eclipse/jgit/transport/TransportHttp;->access$10(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v5

    goto/16 :goto_4f

    :catch_25f
    move-exception v0

    goto :goto_262

    :catch_261
    move-exception v0

    .line 1785
    :goto_262
    throw v0

    :catch_263
    move-exception v8

    .line 1780
    :goto_264
    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    invoke-static {v9, v8}, Lorg/eclipse/jgit/transport/TransportHttp;->access$11(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/lang/Throwable;)V

    goto/16 :goto_50
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.Service.HttpExecuteStream (org.eclipse.jgit.transport.TransportHttp$Service$HttpExecuteStream)
.class Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;
.super Ljava/io/InputStream;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp$Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "HttpExecuteStream"
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/transport/TransportHttp$Service;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportHttp$Service;)V
    .registers 2

    .line 1835
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;->this$1:Lorg/eclipse/jgit/transport/TransportHttp$Service;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1838
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;->this$1:Lorg/eclipse/jgit/transport/TransportHttp$Service;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportHttp$Service;->execute()V

    const/4 v0, -0x1

    return v0
.end method

.method public read([BII)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1844
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;->this$1:Lorg/eclipse/jgit/transport/TransportHttp$Service;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportHttp$Service;->execute()V

    const/4 p1, -0x1

    return p1
.end method

.method public skip(J)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1850
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpExecuteStream;->this$1:Lorg/eclipse/jgit/transport/TransportHttp$Service;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportHttp$Service;->execute()V

    const-wide/16 p1, 0x0

    return-wide p1
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.Service.HttpOutputStream (org.eclipse.jgit.transport.TransportHttp$Service$HttpOutputStream)
.class Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;
.super Lorg/eclipse/jgit/util/TemporaryBuffer;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp$Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "HttpOutputStream"
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/transport/TransportHttp$Service;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportHttp$Service;)V
    .registers 2

    .line 1856
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;->this$1:Lorg/eclipse/jgit/transport/TransportHttp$Service;

    .line 1857
    invoke-static {p1}, Lorg/eclipse/jgit/transport/TransportHttp$Service;->access$1(Lorg/eclipse/jgit/transport/TransportHttp$Service;)Lorg/eclipse/jgit/transport/TransportHttp;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/transport/TransportHttp;->access$1(Lorg/eclipse/jgit/transport/TransportHttp;)Lorg/eclipse/jgit/transport/HttpConfig;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/HttpConfig;->getPostBuffer()I

    move-result p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected overflow()Ljava/io/OutputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1862
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;->this$1:Lorg/eclipse/jgit/transport/TransportHttp$Service;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportHttp$Service;->openStream()V

    .line 1863
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;->this$1:Lorg/eclipse/jgit/transport/TransportHttp$Service;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setChunkedStreamingMode(I)V

    .line 1864
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;->this$1:Lorg/eclipse/jgit/transport/TransportHttp$Service;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TransportHttp$Service;->conn:Lorg/eclipse/jgit/transport/http/HttpConnection;

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.SmartHttpFetchConnection (org.eclipse.jgit.transport.TransportHttp$SmartHttpFetchConnection)
.class Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;
.super Lorg/eclipse/jgit/transport/BasePackFetchConnection;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SmartHttpFetchConnection"
.end annotation


# instance fields
.field private svc:Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportHttp;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/io/InputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 1522
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;-><init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/io/InputStream;Ljava/util/Collection;[Ljava/lang/String;)V

    return-void
.end method

.method varargs constructor <init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/io/InputStream;Ljava/util/Collection;[Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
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

    .line 1527
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    .line 1528
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    const/4 v0, 0x1

    .line 1529
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->statelessRPC:Z

    .line 1531
    sget-object v0, Lorg/eclipse/jgit/util/io/DisabledOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/DisabledOutputStream;

    invoke-virtual {p0, p2, v0}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    const/4 p2, 0x0

    .line 1532
    iput-boolean p2, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->outNeedsEnd:Z

    .line 1533
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->readAdvertisedRefs()Z

    move-result p2

    if-nez p2, :cond_2f

    .line 1535
    new-instance p2, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;

    const-string v0, "git-upload-pack"

    .line 1536
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->getProtocolVersion()Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    move-result-object v1

    .line 1535
    invoke-direct {p2, p1, v0, v1}, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;-><init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V

    .line 1537
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/TransportHttp$LongPollService;->getOutputStream()Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 1538
    invoke-virtual {p0, p3, p4}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->lsRefs(Ljava/util/Collection;[Ljava/lang/String;)V

    :cond_2f
    return-void
.end method


# virtual methods
.method protected doFetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/util/Set;Ljava/io/OutputStream;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/io/OutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 1546
    new-instance v0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    const-string v2, "git-upload-pack"

    .line 1547
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->getProtocolVersion()Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;-><init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V

    .line 1546
    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->svc:Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;

    const/4 v1, 0x0

    .line 1548
    :try_start_10
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_52

    .line 1549
    :try_start_14
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->svc:Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->getOutputStream()Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    move-result-object v2
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_39

    .line 1550
    :try_start_1a
    invoke-virtual {p0, v0, v2}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 1551
    invoke-super {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->doFetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/util/Set;Ljava/io/OutputStream;)V
    :try_end_20
    .catchall {:try_start_1a .. :try_end_20} :catchall_2d

    if-eqz v2, :cond_25

    .line 1552
    :try_start_22
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_39

    :cond_25
    if-eqz v0, :cond_2a

    :try_start_27
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_52

    .line 1557
    :cond_2a
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->svc:Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;

    return-void

    :catchall_2d
    move-exception p1

    if-eqz v2, :cond_33

    .line 1552
    :try_start_30
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    :cond_33
    throw p1
    :try_end_34
    .catchall {:try_start_30 .. :try_end_34} :catchall_34

    :catchall_34
    move-exception p2

    move-object v4, p2

    move-object p2, p1

    move-object p1, v4

    goto :goto_3b

    :catchall_39
    move-exception p1

    move-object p2, v1

    :goto_3b
    if-nez p2, :cond_3e

    goto :goto_47

    :cond_3e
    if-eq p2, p1, :cond_46

    :try_start_40
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_46

    :catchall_44
    move-exception p1

    goto :goto_54

    :cond_46
    :goto_46
    move-object p1, p2

    :goto_47
    if-eqz v0, :cond_4c

    :try_start_49
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_4c
    throw p1
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_4d

    :catchall_4d
    move-exception p2

    move-object v4, p2

    move-object p2, p1

    move-object p1, v4

    goto :goto_54

    :catchall_52
    move-exception p1

    move-object p2, v1

    :goto_54
    if-eqz p2, :cond_5c

    if-eq p2, p1, :cond_5b

    :try_start_58
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5b
    move-object p1, p2

    :cond_5c
    throw p1
    :try_end_5d
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_58 .. :try_end_5d} :catch_6a
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5d} :catch_5f
    .catchall {:try_start_58 .. :try_end_5d} :catchall_5d

    :catchall_5d
    move-exception p1

    goto :goto_6c

    :catch_5f
    move-exception p1

    .line 1555
    :try_start_60
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_6a
    move-exception p1

    .line 1553
    throw p1
    :try_end_6c
    .catchall {:try_start_60 .. :try_end_6c} :catchall_5d

    .line 1557
    :goto_6c
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->svc:Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;

    .line 1558
    throw p1
.end method

.method protected onReceivePack()V
    .registers 3

    .line 1563
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpFetchConnection;->svc:Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;->finalRequest:Z

    return-void
.end method

###### Class org.eclipse.jgit.transport.TransportHttp.SmartHttpPushConnection (org.eclipse.jgit.transport.TransportHttp$SmartHttpPushConnection)
.class Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;
.super Lorg/eclipse/jgit/transport/BasePackPushConnection;
.source "TransportHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SmartHttpPushConnection"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportHttp;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/io/InputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 1569
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    .line 1570
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    const/4 p1, 0x1

    .line 1571
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;->statelessRPC:Z

    .line 1573
    sget-object p1, Lorg/eclipse/jgit/util/io/DisabledOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/DisabledOutputStream;

    invoke-virtual {p0, p2, p1}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    const/4 p1, 0x0

    .line 1574
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;->outNeedsEnd:Z

    .line 1575
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;->readAdvertisedRefs()Z

    return-void
.end method


# virtual methods
.method protected doPush(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;Ljava/io/OutputStream;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;",
            "Ljava/io/OutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 1582
    new-instance v0, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;->this$0:Lorg/eclipse/jgit/transport/TransportHttp;

    const-string v2, "git-receive-pack"

    .line 1583
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;->getProtocolVersion()Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    move-result-object v3

    .line 1582
    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/transport/TransportHttp$MultiRequestService;-><init>(Lorg/eclipse/jgit/transport/TransportHttp;Ljava/lang/String;Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V

    const/4 v1, 0x0

    .line 1584
    :try_start_e
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportHttp$Service;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_3f

    .line 1585
    :try_start_12
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportHttp$Service;->getOutputStream()Lorg/eclipse/jgit/transport/TransportHttp$Service$HttpOutputStream;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_2f

    .line 1586
    :try_start_16
    invoke-virtual {p0, v2, v0}, Lorg/eclipse/jgit/transport/TransportHttp$SmartHttpPushConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 1587
    invoke-super {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->doPush(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;Ljava/io/OutputStream;)V
    :try_end_1c
    .catchall {:try_start_16 .. :try_end_1c} :catchall_27

    if-eqz v0, :cond_21

    .line 1588
    :try_start_1e
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_2f

    :cond_21
    if-eqz v2, :cond_26

    :try_start_23
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_3f

    :cond_26
    return-void

    :catchall_27
    move-exception p1

    move-object v1, p1

    if-eqz v0, :cond_2e

    :try_start_2b
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    :cond_2e
    throw v1
    :try_end_2f
    .catchall {:try_start_2b .. :try_end_2f} :catchall_2f

    :catchall_2f
    move-exception p1

    if-nez v1, :cond_34

    move-object v1, p1

    goto :goto_39

    :cond_34
    if-eq v1, p1, :cond_39

    :try_start_36
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_39
    :goto_39
    if-eqz v2, :cond_3e

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_3e
    throw v1
    :try_end_3f
    .catchall {:try_start_36 .. :try_end_3f} :catchall_3f

    :catchall_3f
    move-exception p1

    if-eqz v1, :cond_48

    if-eq v1, p1, :cond_47

    :try_start_44
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_47
    move-object p1, v1

    :cond_48
    throw p1
    :try_end_49
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_44 .. :try_end_49} :catch_54
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_49} :catch_49

    :catch_49
    move-exception p1

    .line 1591
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_54
    move-exception p1

    .line 1589
    throw p1
.end method
