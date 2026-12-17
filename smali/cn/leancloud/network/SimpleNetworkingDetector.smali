###### Class cn.leancloud.network.SimpleNetworkingDetector (cn.leancloud.network.SimpleNetworkingDetector)
.class public Lcn/leancloud/network/SimpleNetworkingDetector;
.super Ljava/lang/Object;
.source "SimpleNetworkingDetector.java"

# interfaces
.implements Lcn/leancloud/network/NetworkingDetector;


# static fields
.field private static final eth0Pattern:Ljava/lang/String; = "[0-9]+\\.[0-9]+\\.[0-9]+\\.[0-9]+"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getNetworkType()Lcn/leancloud/network/NetworkingDetector$NetworkType;
    .registers 2

    .line 41
    sget-object v0, Lcn/leancloud/network/NetworkingDetector$NetworkType;->WIFI:Lcn/leancloud/network/NetworkingDetector$NetworkType;

    return-object v0
.end method

.method public isConnected()Z
    .registers 8

    const/4 v0, 0x0

    .line 15
    :try_start_1
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v1

    .line 16
    :cond_5
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 17
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/NetworkInterface;

    .line 19
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_48

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/InterfaceAddress;

    const-string v5, "127.0.0.1"

    .line 20
    invoke-virtual {v4}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v6}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_36

    goto :goto_48

    :cond_36
    const-string v5, "[0-9]+\\.[0-9]+\\.[0-9]+\\.[0-9]+"

    .line 23
    invoke-virtual {v4}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_19

    const/4 v3, 0x1

    goto :goto_49

    :cond_48
    :goto_48
    move v3, v0

    :goto_49
    if-eqz v3, :cond_5

    .line 29
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v0
    :try_end_4f
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_4f} :catch_4f

    :catch_4f
    :cond_4f
    return v0
.end method
