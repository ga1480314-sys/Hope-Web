###### Class org.eclipse.jgit.util.HttpSupport (org.eclipse.jgit.util.HttpSupport)
.class public Lorg/eclipse/jgit/util/HttpSupport;
.super Ljava/lang/Object;
.source "HttpSupport.java"


# static fields
.field public static final ENCODING_GZIP:Ljava/lang/String; = "gzip"

.field public static final ENCODING_X_GZIP:Ljava/lang/String; = "x-gzip"

.field public static final HDR_ACCEPT:Ljava/lang/String; = "Accept"

.field public static final HDR_ACCEPT_ENCODING:Ljava/lang/String; = "Accept-Encoding"

.field public static final HDR_ACCEPT_RANGES:Ljava/lang/String; = "Accept-Ranges"

.field public static final HDR_AUTHORIZATION:Ljava/lang/String; = "Authorization"

.field public static final HDR_CACHE_CONTROL:Ljava/lang/String; = "Cache-Control"

.field public static final HDR_CONTENT_ENCODING:Ljava/lang/String; = "Content-Encoding"

.field public static final HDR_CONTENT_LENGTH:Ljava/lang/String; = "Content-Length"

.field public static final HDR_CONTENT_RANGE:Ljava/lang/String; = "Content-Range"

.field public static final HDR_CONTENT_TYPE:Ljava/lang/String; = "Content-Type"

.field public static final HDR_COOKIE:Ljava/lang/String; = "Cookie"

.field public static final HDR_DATE:Ljava/lang/String; = "Date"

.field public static final HDR_ETAG:Ljava/lang/String; = "ETag"

.field public static final HDR_EXPIRES:Ljava/lang/String; = "Expires"

.field public static final HDR_IF_MODIFIED_SINCE:Ljava/lang/String; = "If-Modified-Since"

.field public static final HDR_IF_NONE_MATCH:Ljava/lang/String; = "If-None-Match"

.field public static final HDR_IF_RANGE:Ljava/lang/String; = "If-Range"

.field public static final HDR_LAST_MODIFIED:Ljava/lang/String; = "Last-Modified"

.field public static final HDR_LOCATION:Ljava/lang/String; = "Location"

.field public static final HDR_PRAGMA:Ljava/lang/String; = "Pragma"

.field public static final HDR_RANGE:Ljava/lang/String; = "Range"

.field public static final HDR_SERVER:Ljava/lang/String; = "Server"

.field public static final HDR_SET_COOKIE:Ljava/lang/String; = "Set-Cookie"

.field public static final HDR_SET_COOKIE2:Ljava/lang/String; = "Set-Cookie2"

.field public static final HDR_USER_AGENT:Ljava/lang/String; = "User-Agent"

.field public static final HDR_WWW_AUTHENTICATE:Ljava/lang/String; = "WWW-Authenticate"

.field private static final LOG:Lorg/slf4j/Logger;

.field public static final METHOD_GET:Ljava/lang/String; = "GET"

.field public static final METHOD_HEAD:Ljava/lang/String; = "HEAD"

.field public static final METHOD_POST:Ljava/lang/String; = "POST"

.field public static final METHOD_PUT:Ljava/lang/String; = "PUT"

.field public static final TEXT_PLAIN:Ljava/lang/String; = "text/plain"

.field private static configuredHttpsProtocols:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 47
    const-class v0, Lorg/eclipse/jgit/util/HttpSupport;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 46
    sput-object v0, Lorg/eclipse/jgit/util/HttpSupport;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 487
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static configureTLS(Ljavax/net/ssl/SSLSocket;)V
    .registers 8

    .line 383
    new-instance v0, Ljava/util/LinkedHashSet;

    .line 384
    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->getEnabledProtocols()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 383
    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 385
    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->getSupportedProtocols()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    if-lt v4, v2, :cond_35

    .line 391
    invoke-static {}, Lorg/eclipse/jgit/util/HttpSupport;->getConfiguredProtocols()Ljava/util/Set;

    move-result-object v1

    .line 392
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_23

    .line 393
    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 395
    :cond_23
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_34

    new-array v1, v3, [Ljava/lang/String;

    .line 396
    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljavax/net/ssl/SSLSocket;->setEnabledProtocols([Ljava/lang/String;)V

    :cond_34
    return-void

    .line 385
    :cond_35
    aget-object v5, v1, v4

    const-string v6, "TLS"

    .line 386
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_42

    .line 387
    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_42
    add-int/lit8 v4, v4, 0x1

    goto :goto_14
.end method

.method public static disableSslVerify(Lorg/eclipse/jgit/transport/http/HttpConnection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/net/ssl/TrustManager;

    .line 329
    new-instance v1, Lorg/eclipse/jgit/transport/http/NoCheckX509TrustManager;

    invoke-direct {v1}, Lorg/eclipse/jgit/transport/http/NoCheckX509TrustManager;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x0

    .line 331
    :try_start_c
    invoke-interface {p0, v1, v0, v1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->configure([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 332
    new-instance v0, Lorg/eclipse/jgit/util/HttpSupport$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/HttpSupport$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    :try_end_17
    .catch Ljava/security/KeyManagementException; {:try_start_c .. :try_end_17} :catch_1a
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_c .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p0

    goto :goto_1b

    :catch_1a
    move-exception p0

    .line 334
    :goto_1b
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/security/GeneralSecurityException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static encode(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_24

    .line 179
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_24

    .line 182
    :cond_9
    :try_start_9
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_16
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_9 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p0

    .line 184
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->couldNotURLEncodeToUTF8:Ljava/lang/String;

    invoke-direct {p1, v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :cond_24
    :goto_24
    return-void
.end method

.method private static getConfiguredProtocols()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 401
    sget-object v0, Lorg/eclipse/jgit/util/HttpSupport;->configuredHttpsProtocols:Ljava/util/Set;

    if-nez v0, :cond_27

    const-string v0, "https.protocols"

    .line 403
    invoke-static {v0}, Lorg/eclipse/jgit/util/HttpSupport;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 404
    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 405
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    goto :goto_25

    .line 407
    :cond_15
    new-instance v1, Ljava/util/LinkedHashSet;

    const-string v2, "\\s*,\\s*"

    .line 408
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 407
    invoke-direct {v1, v0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    move-object v0, v1

    .line 410
    :goto_25
    sput-object v0, Lorg/eclipse/jgit/util/HttpSupport;->configuredHttpsProtocols:Ljava/util/Set;

    :cond_27
    return-object v0
.end method

.method private static getProperty(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 417
    :try_start_0
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/util/SystemReader;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    move-exception p0

    .line 419
    sget-object v0, Lorg/eclipse/jgit/util/HttpSupport;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->failedReadHttpsProtocols:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$0(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .registers 2

    const/4 p0, 0x1

    return p0
.end method

.method public static proxyFor(Ljava/net/ProxySelector;Ljava/net/URL;)Ljava/net/Proxy;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/ConnectException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 306
    :try_start_1
    new-instance v9, Ljava/net/URI;

    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Ljava/net/URL;->getPort()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Ljava/net/URI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    invoke-virtual {p0, v9}, Ljava/net/ProxySelector;->select(Ljava/net/URI;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/net/Proxy;
    :try_end_21
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_21} :catch_22

    return-object p0

    :catch_22
    move-exception p0

    .line 311
    new-instance v1, Ljava/net/ConnectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotDetermineProxyFor:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v0

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/net/ConnectException;-><init>(Ljava/lang/String;)V

    .line 312
    invoke-virtual {v1, p0}, Ljava/net/ConnectException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 313
    throw v1
.end method

.method public static response(Ljava/net/HttpURLConnection;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0
    :try_end_4
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    move-exception v0

    .line 263
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object p0

    if-nez p0, :cond_f

    const-string p0, "<null>"

    goto :goto_13

    .line 264
    :cond_f
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    :goto_13
    const-string v1, "Connection timed out: connect"

    .line 267
    invoke-virtual {v0}, Ljava/net/ConnectException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 268
    new-instance v0, Ljava/net/ConnectException;

    .line 269
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->connectionTimeOut:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    .line 268
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/ConnectException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 270
    :cond_35
    new-instance v1, Ljava/net/ConnectException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/ConnectException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/net/ConnectException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static response(Lorg/eclipse/jgit/transport/http/HttpConnection;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 232
    :try_start_0
    invoke-interface {p0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getResponseCode()I

    move-result p0
    :try_end_4
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    move-exception v0

    .line 234
    invoke-interface {p0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getURL()Ljava/net/URL;

    move-result-object p0

    if-nez p0, :cond_f

    const-string p0, "<null>"

    goto :goto_13

    .line 235
    :cond_f
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    :goto_13
    const-string v1, "Connection timed out: connect"

    .line 238
    invoke-virtual {v0}, Ljava/net/ConnectException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 239
    new-instance v0, Ljava/net/ConnectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->connectionTimeOut:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/ConnectException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 240
    :cond_35
    new-instance v1, Ljava/net/ConnectException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/ConnectException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/net/ConnectException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static responseHeader(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 288
    invoke-interface {p0, p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static scanToken(Ljava/lang/String;I)I
    .registers 5

    .line 441
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ltz p1, :cond_49

    if-gt p1, v0, :cond_49

    :goto_8
    if-lt p1, v0, :cond_b

    return p1

    .line 447
    :cond_b
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x21

    if-eq v1, v2, :cond_46

    const/16 v2, 0x7c

    if-eq v1, v2, :cond_46

    const/16 v2, 0x7e

    if-eq v1, v2, :cond_46

    const/16 v2, 0x2a

    if-eq v1, v2, :cond_46

    const/16 v2, 0x2b

    if-eq v1, v2, :cond_46

    const/16 v2, 0x2d

    if-eq v1, v2, :cond_46

    const/16 v2, 0x2e

    if-eq v1, v2, :cond_46

    packed-switch v1, :pswitch_data_50

    packed-switch v1, :pswitch_data_5e

    packed-switch v1, :pswitch_data_76

    const/16 v2, 0x61

    if-lt v1, v2, :cond_3c

    const/16 v2, 0x7a

    if-le v1, v2, :cond_46

    :cond_3c
    const/16 v2, 0x41

    if-lt v1, v2, :cond_45

    const/16 v2, 0x5a

    if-gt v1, v2, :cond_45

    goto :goto_46

    :cond_45
    return p1

    :cond_46
    :goto_46
    :pswitch_46
    add-int/lit8 p1, p1, 0x1

    goto :goto_8

    .line 444
    :cond_49
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    nop

    :pswitch_data_50
    .packed-switch 0x23
        :pswitch_46
        :pswitch_46
        :pswitch_46
        :pswitch_46
        :pswitch_46
    .end packed-switch

    :pswitch_data_5e
    .packed-switch 0x30
        :pswitch_46
        :pswitch_46
        :pswitch_46
        :pswitch_46
        :pswitch_46
        :pswitch_46
        :pswitch_46
        :pswitch_46
        :pswitch_46
        :pswitch_46
    .end packed-switch

    :pswitch_data_76
    .packed-switch 0x5e
        :pswitch_46
        :pswitch_46
        :pswitch_46
    .end packed-switch
.end method

.method public static urlEncode(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 3

    .line 204
    :try_start_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_a
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_a} :catch_15

    if-eqz p1, :cond_14

    const-string p1, "%2F"

    const-string v0, "/"

    .line 210
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_14
    return-object p0

    :catch_15
    move-exception p0

    .line 206
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->couldNotURLEncodeToUTF8:Ljava/lang/String;

    invoke-direct {p1, v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

###### Class org.eclipse.jgit.util.HttpSupport$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.HttpSupport$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/HttpSupport$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljavax/net/ssl/HostnameVerifier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .registers 3

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/HttpSupport;->lambda$0(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result p1

    return p1
.end method
