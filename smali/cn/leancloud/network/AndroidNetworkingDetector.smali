###### Class cn.leancloud.network.AndroidNetworkingDetector (cn.leancloud.network.AndroidNetworkingDetector)
.class public Lcn/leancloud/network/AndroidNetworkingDetector;
.super Ljava/lang/Object;
.source "AndroidNetworkingDetector.java"

# interfaces
.implements Lcn/leancloud/network/NetworkingDetector;


# static fields
.field private static LOGGER:Lcn/leancloud/LCLogger;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 18
    const-class v0, Lcn/leancloud/network/AndroidNetworkingDetector;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/network/AndroidNetworkingDetector;->LOGGER:Lcn/leancloud/LCLogger;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcn/leancloud/network/AndroidNetworkingDetector;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getNetworkType()Lcn/leancloud/network/NetworkingDetector$NetworkType;
    .registers 4

    .line 47
    sget-object v0, Lcn/leancloud/network/NetworkingDetector$NetworkType;->None:Lcn/leancloud/network/NetworkingDetector$NetworkType;

    .line 48
    iget-object v1, p0, Lcn/leancloud/network/AndroidNetworkingDetector;->context:Landroid/content/Context;

    const-string v2, "android.permission.ACCESS_NETWORK_STATE"

    invoke-static {v1, v2}, Lcn/leancloud/util/AndroidUtil;->checkPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_14

    .line 50
    sget-object v1, Lcn/leancloud/network/AndroidNetworkingDetector;->LOGGER:Lcn/leancloud/LCLogger;

    const-string v2, "android.Manifest.permission.ACCESS_NETWORK_STATE is not granted."

    invoke-virtual {v1, v2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    goto :goto_33

    .line 52
    :cond_14
    iget-object v1, p0, Lcn/leancloud/network/AndroidNetworkingDetector;->context:Landroid/content/Context;

    const-string v2, "connectivity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 53
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    if-eqz v1, :cond_33

    .line 55
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    if-eqz v1, :cond_31

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2e

    goto :goto_33

    .line 60
    :cond_2e
    sget-object v0, Lcn/leancloud/network/NetworkingDetector$NetworkType;->WIFI:Lcn/leancloud/network/NetworkingDetector$NetworkType;

    goto :goto_33

    .line 57
    :cond_31
    sget-object v0, Lcn/leancloud/network/NetworkingDetector$NetworkType;->Mobile:Lcn/leancloud/network/NetworkingDetector$NetworkType;

    :cond_33
    :goto_33
    return-object v0
.end method

.method public isConnected()Z
    .registers 4

    .line 29
    :try_start_0
    iget-object v0, p0, Lcn/leancloud/network/AndroidNetworkingDetector;->context:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_NETWORK_STATE"

    invoke-static {v0, v1}, Lcn/leancloud/util/AndroidUtil;->checkPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_12

    .line 31
    sget-object v0, Lcn/leancloud/network/AndroidNetworkingDetector;->LOGGER:Lcn/leancloud/LCLogger;

    const-string v1, "android.Manifest.permission.ACCESS_NETWORK_STATE is not granted."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    goto :goto_32

    .line 33
    :cond_12
    iget-object v0, p0, Lcn/leancloud/network/AndroidNetworkingDetector;->context:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 34
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 35
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_26} :catch_2a

    if-eqz v0, :cond_32

    const/4 v0, 0x1

    return v0

    :catch_2a
    move-exception v0

    .line 40
    sget-object v1, Lcn/leancloud/network/AndroidNetworkingDetector;->LOGGER:Lcn/leancloud/LCLogger;

    const-string v2, "failed to detect networking status."

    invoke-virtual {v1, v2, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_32
    :goto_32
    const/4 v0, 0x0

    return v0
.end method
