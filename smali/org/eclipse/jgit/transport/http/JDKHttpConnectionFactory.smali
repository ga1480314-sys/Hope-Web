###### Class org.eclipse.jgit.transport.http.JDKHttpConnectionFactory (org.eclipse.jgit.transport.http.JDKHttpConnectionFactory)
.class public Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory;
.super Ljava/lang/Object;
.source "JDKHttpConnectionFactory.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create(Ljava/net/URL;)Lorg/eclipse/jgit/transport/http/HttpConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    new-instance v0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;-><init>(Ljava/net/URL;)V

    return-object v0
.end method

.method public create(Ljava/net/URL;Ljava/net/Proxy;)Lorg/eclipse/jgit/transport/http/HttpConnection;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    new-instance v0, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;-><init>(Ljava/net/URL;Ljava/net/Proxy;)V

    return-object v0
.end method

.method public newSession()Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;
    .registers 3

    .line 49
    new-instance v0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;-><init>(Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.http.JDKHttpConnectionFactory.JdkConnectionSession (org.eclipse.jgit.transport.http.JDKHttpConnectionFactory$JdkConnectionSession)
.class Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;
.super Ljava/lang/Object;
.source "JDKHttpConnectionFactory.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JdkConnectionSession"
.end annotation


# instance fields
.field private securityContext:Ljavax/net/ssl/SSLContext;

.field private socketFactory:Ljavax/net/ssl/SSLSocketFactory;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;)V
    .registers 2

    .line 52
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;-><init>()V

    return-void
.end method

.method static synthetic lambda$0(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .registers 2

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public close()V
    .registers 2

    const/4 v0, 0x0

    .line 95
    iput-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->securityContext:Ljavax/net/ssl/SSLContext;

    .line 96
    iput-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->socketFactory:Ljavax/net/ssl/SSLSocketFactory;

    return-void
.end method

.method public bridge synthetic configure(Lorg/eclipse/jgit/transport/http/HttpConnection;Z)Lorg/eclipse/jgit/transport/http/HttpConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->configure(Lorg/eclipse/jgit/transport/http/HttpConnection;Z)Lorg/eclipse/jgit/transport/http/JDKHttpConnection;

    move-result-object p1

    return-object p1
.end method

.method public configure(Lorg/eclipse/jgit/transport/http/HttpConnection;Z)Lorg/eclipse/jgit/transport/http/JDKHttpConnection;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 61
    instance-of v0, p1, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_55

    .line 67
    check-cast p1, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;

    .line 68
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    const-string v3, "https"

    .line 69
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    if-eqz p2, :cond_1b

    goto :goto_54

    .line 73
    :cond_1b
    iget-object p2, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->securityContext:Ljavax/net/ssl/SSLContext;

    if-nez p2, :cond_43

    const-string p2, "TLS"

    .line 74
    invoke-static {p2}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->securityContext:Ljavax/net/ssl/SSLContext;

    new-array p2, v1, [Ljavax/net/ssl/TrustManager;

    .line 76
    new-instance v0, Lorg/eclipse/jgit/transport/http/NoCheckX509TrustManager;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/http/NoCheckX509TrustManager;-><init>()V

    aput-object v0, p2, v2

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->securityContext:Ljavax/net/ssl/SSLContext;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p2, v1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 78
    new-instance p2, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession$1;

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->securityContext:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-direct {p2, p0, v0}, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession$1;-><init>(Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;Ljavax/net/ssl/SSLSocketFactory;)V

    .line 78
    iput-object p2, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->socketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 87
    :cond_43
    new-instance p2, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    .line 88
    iget-object p2, p1, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;->wrappedUrlConnection:Ljava/net/HttpURLConnection;

    check-cast p2, Ljavax/net/ssl/HttpsURLConnection;

    .line 89
    iget-object v0, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->socketFactory:Ljavax/net/ssl/SSLSocketFactory;

    invoke-virtual {p2, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    :cond_54
    :goto_54
    return-object p1

    .line 62
    :cond_55
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 63
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->httpWrongConnectionType:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 64
    const-class v4, Lorg/eclipse/jgit/transport/http/JDKHttpConnection;

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    .line 65
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v1

    .line 62
    invoke-static {v0, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

###### Class org.eclipse.jgit.transport.http.JDKHttpConnectionFactory.JdkConnectionSession.AnonymousClass1 (org.eclipse.jgit.transport.http.JDKHttpConnectionFactory$JdkConnectionSession$1)
.class Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession$1;
.super Lorg/eclipse/jgit/internal/transport/http/DelegatingSSLSocketFactory;
.source "JDKHttpConnectionFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->configure(Lorg/eclipse/jgit/transport/http/HttpConnection;Z)Lorg/eclipse/jgit/transport/http/JDKHttpConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;Ljavax/net/ssl/SSLSocketFactory;)V
    .registers 3

    .line 78
    iput-object p1, p0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession$1;->this$1:Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/transport/http/DelegatingSSLSocketFactory;-><init>(Ljavax/net/ssl/SSLSocketFactory;)V

    return-void
.end method


# virtual methods
.method protected configure(Ljavax/net/ssl/SSLSocket;)V
    .registers 2

    .line 83
    invoke-static {p1}, Lorg/eclipse/jgit/util/HttpSupport;->configureTLS(Ljavax/net/ssl/SSLSocket;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.http.JDKHttpConnectionFactory$JdkConnectionSession$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.http.JDKHttpConnectionFactory$JdkConnectionSession$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession$$ExternalSyntheticLambda0;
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

    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory$JdkConnectionSession;->lambda$0(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result p1

    return p1
.end method
