###### Class cn.leancloud.network.DNSDetoxicant (cn.leancloud.network.DNSDetoxicant)
.class public Lcn/leancloud/network/DNSDetoxicant;
.super Ljava/lang/Object;
.source "DNSDetoxicant.java"

# interfaces
.implements Lokhttp3/Dns;


# static fields
.field static final AVOS_SERVER_HOST_ZONE:Ljava/lang/String; = "avoscloud_server_host_zone"

.field static final DNSPOD_HOST:Ljava/lang/String;

.field private static final DNS_REQUEST_TIME_OUT:I = 0x7d0

.field public static final EXPIRE_TIME:Ljava/lang/String; = ".expireTime"

.field static final TWENTY_MIN_IN_MILLS:J = 0x124f80L


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "dnspodHost"

    const-string v1, "119.29.29.29"

    .line 19
    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/leancloud/network/DNSDetoxicant;->DNSPOD_HOST:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private cacheDNS(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 71
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultSetting()Lcn/leancloud/cache/SystemSetting;

    move-result-object v0

    const-string v1, "avoscloud_server_host_zone"

    invoke-interface {v0, v1, p1, p2}, Lcn/leancloud/cache/SystemSetting;->saveString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultSetting()Lcn/leancloud/cache/SystemSetting;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".expireTime"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 73
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/32 v4, 0x124f80

    add-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 72
    invoke-interface {p2, v1, p1, v0}, Lcn/leancloud/cache/SystemSetting;->saveString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private getCacheDNSResult(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 77
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultSetting()Lcn/leancloud/cache/SystemSetting;

    move-result-object v0

    const-string v1, "avoscloud_server_host_zone"

    const/4 v2, 0x0

    invoke-interface {v0, v1, p1, v2}, Lcn/leancloud/cache/SystemSetting;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 78
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultSetting()Lcn/leancloud/cache/SystemSetting;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, ".expireTime"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v4, "0"

    invoke-interface {v3, v1, p1, v4}, Lcn/leancloud/cache/SystemSetting;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 81
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    cmp-long p1, v3, v5

    if-gez p1, :cond_3b

    return-object v0

    :cond_3b
    return-object v2
.end method

.method private static getIPAddress(Ljava/lang/String;Ljava/lang/String;)[Ljava/net/InetAddress;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, ";"

    .line 89
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 90
    array-length v0, p1

    new-array v0, v0, [Ljava/net/InetAddress;

    .line 91
    const-class v1, Ljava/net/InetAddress;

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, [B

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-class v4, Ljava/lang/String;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    .line 92
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 93
    invoke-virtual {v1, v6}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    move v3, v5

    .line 94
    :goto_25
    array-length v4, p1

    if-ge v3, v4, :cond_71

    .line 95
    aget-object v4, p1, v3

    const-string v8, "\\."

    .line 96
    invoke-virtual {v4, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 97
    array-length v8, v4

    const/4 v9, 0x4

    if-ne v8, v9, :cond_6e

    new-array v8, v9, [B

    .line 98
    aget-object v9, v4, v5

    .line 99
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    int-to-byte v9, v9

    aput-byte v9, v8, v5

    aget-object v9, v4, v6

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    int-to-byte v9, v9

    aput-byte v9, v8, v6

    aget-object v9, v4, v7

    .line 100
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    int-to-byte v9, v9

    aput-byte v9, v8, v7

    aget-object v4, v4, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v8, v2

    new-array v4, v2, [Ljava/lang/Object;

    .line 101
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v4, v5

    aput-object v8, v4, v6

    aput-object p0, v4, v7

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/InetAddress;

    aput-object v4, v0, v3

    :cond_6e
    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    :cond_71
    return-object v0
.end method

.method public static getIPByHostSync(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, ""

    .line 49
    new-instance v1, Lokhttp3/HttpUrl$Builder;

    invoke-direct {v1}, Lokhttp3/HttpUrl$Builder;-><init>()V

    const-string v2, "http"

    invoke-virtual {v1, v2}, Lokhttp3/HttpUrl$Builder;->scheme(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object v1

    sget-object v2, Lcn/leancloud/network/DNSDetoxicant;->DNSPOD_HOST:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lokhttp3/HttpUrl$Builder;->host(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object v1

    const-string v2, "d"

    .line 50
    invoke-virtual {v1, v2}, Lokhttp3/HttpUrl$Builder;->addPathSegment(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object v1

    const-string v2, "dn"

    invoke-virtual {v1, v2, p0}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object p0

    .line 52
    new-instance v1, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v1}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    const-wide/16 v2, 0x7d0

    .line 53
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v4}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    .line 54
    sget-object v2, Lokhttp3/Dns;->SYSTEM:Lokhttp3/Dns;

    invoke-virtual {v1, v2}, Lokhttp3/OkHttpClient$Builder;->dns(Lokhttp3/Dns;)Lokhttp3/OkHttpClient$Builder;

    .line 55
    invoke-virtual {v1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v1

    .line 56
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v2, p0}, Lokhttp3/Request$Builder;->url(Lokhttp3/HttpUrl;)Lokhttp3/Request$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p0

    .line 59
    :try_start_49
    invoke-virtual {v1, p0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    invoke-interface {p0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p0

    if-eqz p0, :cond_68

    .line 60
    invoke-virtual {p0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v1

    if-eqz v1, :cond_68

    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    if-eqz v1, :cond_68

    .line 61
    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p0
    :try_end_67
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_67} :catch_68

    return-object p0

    :catch_68
    :cond_68
    return-object v0
.end method


# virtual methods
.method public lookup(Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/UnknownHostException;
        }
    .end annotation

    .line 25
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 29
    :try_start_6
    invoke-static {p1}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v0

    .line 30
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1
    :try_end_e
    .catch Ljava/net/UnknownHostException; {:try_start_6 .. :try_end_e} :catch_f

    return-object p1

    .line 33
    :catch_f
    :try_start_f
    invoke-direct {p0, p1}, Lcn/leancloud/network/DNSDetoxicant;->getCacheDNSResult(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 34
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_1f

    .line 36
    invoke-static {p1}, Lcn/leancloud/network/DNSDetoxicant;->getIPByHostSync(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 38
    :cond_1f
    invoke-static {p1, v0}, Lcn/leancloud/network/DNSDetoxicant;->getIPAddress(Ljava/lang/String;Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v2

    if-nez v1, :cond_28

    .line 40
    invoke-direct {p0, p1, v0}, Lcn/leancloud/network/DNSDetoxicant;->cacheDNS(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    :cond_28
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_2c} :catch_2d

    return-object p1

    .line 44
    :catch_2d
    new-instance p1, Ljava/net/UnknownHostException;

    invoke-direct {p1}, Ljava/net/UnknownHostException;-><init>()V

    throw p1

    .line 26
    :cond_33
    new-instance p1, Ljava/net/UnknownHostException;

    const-string v0, "hostname is empty"

    invoke-direct {p1, v0}, Ljava/net/UnknownHostException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
