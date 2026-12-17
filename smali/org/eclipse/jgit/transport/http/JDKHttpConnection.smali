###### Class org.eclipse.jgit.transport.http.JDKHttpConnection (org.eclipse.jgit.transport.http.JDKHttpConnection)
.class public Lorg/eclipse/jgit/transport/http/JDKHttpConnection;
.super Ljava/lang/Object;
.source "JDKHttpConnection.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/http/HttpConnection;


# instance fields
.field wrappedUrlConnection:Ljava/net/HttpURLConnection;


# direct methods
.method constructor <init>(Ljava/net/HttpURLConnection;)V
    .registers 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    return-void
.end method

.method protected constructor <init>(Ljava/net/URL;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    return-void
.end method

.method protected constructor <init>(Ljava/net/URL;Ljava/net/Proxy;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    invoke-virtual {p1, p2}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    .line 78
    iput-object p1, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    return-void
.end method

.method static synthetic lambda$0(Ljava/lang/String;Ljava/util/Map$Entry;)Z
    .registers 2

    .line 164
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$1(Ljava/util/Map$Entry;)Z
    .registers 1

    .line 165
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method static synthetic lambda$2(Ljava/util/List;Ljava/util/Map$Entry;)V
    .registers 2

    .line 166
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private static mapValuesToListIgnoreCase(Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 163
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 164
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 165
    new-instance p1, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 166
    new-instance p1, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda2;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda2;-><init>(Ljava/util/List;)V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-object v0
.end method


# virtual methods
.method public configure([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/security/KeyManagementException;
        }
    .end annotation

    const-string v0, "TLS"

    .line 236
    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    .line 237
    invoke-virtual {v0, p1, p2, p3}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 238
    iget-object p1, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;

    .line 239
    new-instance p2, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$1;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p3

    invoke-direct {p2, p0, p3}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$1;-><init>(Lorg/eclipse/jgit/transport/http/JDKHttpConnection;Ljavax/net/ssl/SSLSocketFactory;)V

    .line 238
    invoke-virtual {p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    return-void
.end method

.method public connect()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    return-void
.end method

.method public getContentLength()I
    .registers 2

    .line 173
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v0

    return v0
.end method

.method public getContentType()Ljava/lang/String;
    .registers 2

    .line 139
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHeaderField(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 151
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getHeaderFields(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 156
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    .line 157
    invoke-static {p1, v0}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->mapValuesToListIgnoreCase(Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getHeaderFields()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method

.method public getRequestMethod()Ljava/lang/String;
    .registers 2

    .line 209
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getResponseCode()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    return v0
.end method

.method public getResponseMessage()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getURL()Ljava/net/URL;
    .registers 2

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public setChunkedStreamingMode(I)V
    .registers 3

    .line 203
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setChunkedStreamingMode(I)V

    return-void
.end method

.method public setConnectTimeout(I)V
    .registers 3

    .line 127
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    return-void
.end method

.method public setDoOutput(Z)V
    .registers 3

    .line 185
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    return-void
.end method

.method public setFixedLengthStreamingMode(I)V
    .registers 3

    .line 191
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    return-void
.end method

.method public setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    .registers 3

    .line 227
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    .line 228
    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    return-void
.end method

.method public setInstanceFollowRedirects(Z)V
    .registers 3

    .line 179
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    return-void
.end method

.method public setReadTimeout(I)V
    .registers 3

    .line 133
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    return-void
.end method

.method public setRequestMethod(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/ProtocolException;
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    return-void
.end method

.method public setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setUseCaches(Z)V
    .registers 3

    .line 121
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    return-void
.end method

.method public usingProxy()Z
    .registers 2

    .line 215
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->usingProxy()Z

    move-result v0

    return v0
.end method

###### Class org.eclipse.jgit.transport.http.JDKHttpConnection.AnonymousClass1 (org.eclipse.jgit.transport.http.JDKHttpConnection$1)
.class Lorg/eclipse/jgit/transport/http/JDKHttpConnection$1;
.super Lorg/eclipse/jgit/internal/transport/http/DelegatingSSLSocketFactory;
.source "JDKHttpConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->configure([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/http/JDKHttpConnection;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/http/JDKHttpConnection;Ljavax/net/ssl/SSLSocketFactory;)V
    .registers 3

    .line 239
    iput-object p1, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$1;->this$0:Lorg/eclipse/jgit/transport/http/JDKHttpConnection;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/transport/http/DelegatingSSLSocketFactory;-><init>(Ljavax/net/ssl/SSLSocketFactory;)V

    return-void
.end method


# virtual methods
.method protected configure(Ljavax/net/ssl/SSLSocket;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 244
    invoke-static {p1}, Lorg/eclipse/jgit/util/HttpSupport;->configureTLS(Ljavax/net/ssl/SSLSocket;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.http.JDKHttpConnection$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.http.JDKHttpConnection$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->lambda$0(Ljava/lang/String;Ljava/util/Map$Entry;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.http.JDKHttpConnection$$ExternalSyntheticLambda1 (org.eclipse.jgit.transport.http.JDKHttpConnection$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->lambda$1(Ljava/util/Map$Entry;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.http.JDKHttpConnection$$ExternalSyntheticLambda2 (org.eclipse.jgit.transport.http.JDKHttpConnection$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->lambda$2(Ljava/util/List;Ljava/util/Map$Entry;)V

    return-void
.end method
