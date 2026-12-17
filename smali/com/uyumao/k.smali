###### Class com.uyumao.k (com.uyumao.k)
.class public Lcom/uyumao/k;
.super Ljava/lang/Object;
.source "NetUtil.java"


# direct methods
.method public static declared-synchronized a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    const-class v0, Lcom/uyumao/k;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1
    :try_start_4
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;

    .line 2
    new-instance v2, Lcom/uyumao/k$a;

    invoke-direct {v2}, Lcom/uyumao/k$a;-><init>()V

    invoke-virtual {p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    const-string v2, "TLS"

    .line 15
    invoke-static {v2}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v2

    .line 16
    new-instance v3, Ljava/security/SecureRandom;

    invoke-direct {v3}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v2, v1, v1, v3}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 17
    invoke-virtual {v2}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_2c} :catch_de
    .catchall {:try_start_4 .. :try_end_2c} :catchall_dc

    :try_start_2c
    const-string v2, "appkey"
    :try_end_2e
    .catchall {:try_start_2c .. :try_end_2e} :catchall_dc

    .line 18
    :try_start_2e
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Content-Type"

    const-string v3, "application/octet-stream"

    .line 19
    invoke-virtual {p1, v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x7530

    .line 20
    invoke-virtual {p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    .line 21
    invoke-virtual {p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    const-string v2, "POST"

    .line 22
    invoke-virtual {p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 23
    invoke-virtual {p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    .line 24
    invoke-virtual {p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setDoInput(Z)V

    .line 26
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 27
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_58} :catch_de
    .catchall {:try_start_2e .. :try_end_58} :catchall_dc

    .line 28
    :try_start_58
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 29
    new-instance v4, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v4, v3}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 30
    invoke-virtual {v4, p2}, Ljava/util/zip/GZIPOutputStream;->write([B)V

    .line 31
    invoke-virtual {v4}, Ljava/util/zip/GZIPOutputStream;->close()V

    .line 32
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    .line 33
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 34
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_72} :catch_73
    .catchall {:try_start_58 .. :try_end_72} :catchall_dc

    goto :goto_78

    :catch_73
    move-exception p2

    .line 37
    :try_start_74
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    move-object p2, v1

    .line 38
    :goto_78
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-static {p2, v3}, Lcom/uyumao/k;->a([B[B)[B

    move-result-object p2

    .line 39
    invoke-virtual {v2, p2}, Ljava/io/OutputStream;->write([B)V

    .line 40
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 41
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 43
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result p2

    const/16 v2, 0xc8

    if-ne p2, v2, :cond_e2

    .line 47
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    const/16 v2, 0x400

    new-array v2, v2, [B

    .line 49
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 52
    :goto_a2
    invoke-virtual {p2, v2}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_ae

    const/4 v5, 0x0

    .line 53
    invoke-virtual {v3, v2, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_ad
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_ad} :catch_de
    .catchall {:try_start_74 .. :try_end_ad} :catchall_dc

    goto :goto_a2

    :cond_ae
    :try_start_ae
    const-string p2, "none"
    :try_end_b0
    .catchall {:try_start_ae .. :try_end_b0} :catchall_dc

    .line 55
    :try_start_b0
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c4

    .line 56
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/String;-><init>([B)V

    goto :goto_da

    .line 58
    :cond_c4
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-static {p1, p0}, Lcom/uyumao/k;->a([B[B)[B

    move-result-object p0

    .line 59
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([B)V
    :try_end_d9
    .catch Ljava/lang/Exception; {:try_start_b0 .. :try_end_d9} :catch_de
    .catchall {:try_start_b0 .. :try_end_d9} :catchall_dc

    move-object p0, p1

    :goto_da
    monitor-exit v0

    return-object p0

    :catchall_dc
    move-exception p0

    goto :goto_e4

    :catch_de
    move-exception p0

    .line 65
    :try_start_df
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_e2
    .catchall {:try_start_df .. :try_end_e2} :catchall_dc

    :cond_e2
    monitor-exit v0

    return-object v1

    :goto_e4
    monitor-exit v0

    throw p0
.end method

.method public static a([B[B)[B
    .registers 5

    if-eqz p0, :cond_20

    .line 66
    array-length v0, p0

    if-eqz v0, :cond_20

    if-eqz p1, :cond_20

    array-length v0, p1

    if-nez v0, :cond_b

    goto :goto_20

    :cond_b
    const/4 v0, 0x0

    .line 69
    :goto_c
    array-length v1, p0

    if-ge v0, v1, :cond_20

    .line 70
    aget-byte v1, p0, v0

    array-length v2, p1

    rem-int v2, v0, v2

    aget-byte v2, p1, v2

    xor-int/2addr v1, v2

    and-int/lit16 v2, v0, 0xff

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_20
    :goto_20
    return-object p0
.end method

###### Class com.uyumao.k.a (com.uyumao.k$a)
.class public final Lcom/uyumao/k$a;
.super Ljava/lang/Object;
.source "NetUtil.java"

# interfaces
.implements Ljavax/net/ssl/HostnameVerifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uyumao/k;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .registers 3

    .line 1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_19

    const-string/jumbo p2, "yumao.puata.info"

    .line 2
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_17

    const-string p2, "preulogs.umeng.com"

    .line 3
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_19

    :cond_17
    const/4 p1, 0x1

    return p1

    :cond_19
    const/4 p1, 0x0

    return p1
.end method
