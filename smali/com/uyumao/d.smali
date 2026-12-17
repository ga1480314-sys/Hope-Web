###### Class com.uyumao.d (com.uyumao.d)
.class public Lcom/uyumao/d;
.super Ljava/lang/Object;
.source "CcgAgent.java"

# interfaces
.implements Lcom/uyumao/g$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uyumao/d$e;
    }
.end annotation


# static fields
.field public static volatile a:Z = true

.field public static volatile b:Z = true

.field public static volatile c:Z = true

.field public static volatile d:Z = true

.field public static volatile e:Z = true

.field public static volatile f:Z = true

.field public static g:Landroid/content/Context; = null

.field public static h:Lorg/json/JSONObject; = null

.field public static i:Lorg/json/JSONObject; = null

.field public static j:Lorg/json/JSONObject; = null

.field public static k:Lorg/json/JSONObject; = null

.field public static volatile l:Z = false

.field public static m:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static n:Landroid/location/LocationListener;


# direct methods
.method public static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/uyumao/d;->m:Ljava/util/Map;

    const/16 v1, 0x65

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "col_wifi"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    sget-object v0, Lcom/uyumao/d;->m:Ljava/util/Map;

    const/16 v1, 0x66

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "col_bs"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    sget-object v0, Lcom/uyumao/d;->m:Ljava/util/Map;

    const/16 v1, 0x67

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "col_lbs"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    sget-object v0, Lcom/uyumao/d;->m:Ljava/util/Map;

    const/16 v1, 0x68

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "col_apl"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    new-instance v0, Lcom/uyumao/d$a;

    invoke-direct {v0}, Lcom/uyumao/d$a;-><init>()V

    sput-object v0, Lcom/uyumao/d;->n:Landroid/location/LocationListener;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 9

    const-string v0, "2G/3G"

    .line 11
    sget-object v1, Lcom/uyumao/d;->h:Lorg/json/JSONObject;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-lez v1, :cond_f

    .line 12
    sget-object p0, Lcom/uyumao/d;->h:Lorg/json/JSONObject;

    return-object p0

    .line 15
    :cond_f
    :try_start_f
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "os"

    const-string v3, "Android"

    .line 16
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1b
    .catchall {:try_start_f .. :try_end_1b} :catchall_13c

    const-string v2, "dm"

    .line 17
    :try_start_1d
    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_13c

    const-string v2, "av"

    .line 18
    :try_start_24
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2b
    .catchall {:try_start_24 .. :try_end_2b} :catchall_13c

    const-string/jumbo v2, "umid"

    .line 19
    :try_start_2e
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getUMId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_35
    .catchall {:try_start_2e .. :try_end_35} :catchall_13c

    const-string v2, "ov"

    .line 20
    :try_start_37
    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3c
    .catchall {:try_start_37 .. :try_end_3c} :catchall_13c

    const-string v2, "chn"

    .line 21
    :try_start_3e
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 22
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getActiveUser(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2
    :try_end_49
    .catchall {:try_start_3e .. :try_end_49} :catchall_13c

    const-string v3, ""

    const-string v4, "puid"

    const/4 v5, 0x1

    if-eqz v2, :cond_62

    :try_start_50
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getActiveUser(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    const/4 v6, 0x2

    if-ne v2, v6, :cond_62

    .line 23
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getActiveUser(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v5

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_65

    .line 25
    :cond_62
    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_65
    .catchall {:try_start_50 .. :try_end_65} :catchall_13c

    :goto_65
    const-string/jumbo v2, "zid"

    .line 27
    :try_start_68
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6f
    .catchall {:try_start_68 .. :try_end_6f} :catchall_13c

    const-string/jumbo v2, "sv"

    .line 28
    :try_start_72
    invoke-static {}, Lcom/uyumao/sdk/UYMManager;->getSdkVersion()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_79
    .catchall {:try_start_72 .. :try_end_79} :catchall_13c

    const-string v2, "ak"

    .line 29
    :try_start_7b
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_82
    .catchall {:try_start_7b .. :try_end_82} :catchall_13c

    const-string v2, "idfa"

    .line 30
    :try_start_84
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getIdfa(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_8b
    .catchall {:try_start_84 .. :try_end_8b} :catchall_13c

    const-string v2, "db"

    .line 31
    :try_start_8d
    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_92
    .catchall {:try_start_8d .. :try_end_92} :catchall_13c

    const-string v2, "aid"

    .line 32
    :try_start_94
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_9b
    .catchall {:try_start_94 .. :try_end_9b} :catchall_13c

    const-string v2, "oaid"

    .line 33
    :try_start_9d
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getOaid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a4
    .catchall {:try_start_9d .. :try_end_a4} :catchall_13c

    const-string v2, "imei"

    .line 34
    :try_start_a6
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getImeiNew(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_ad
    .catchall {:try_start_a6 .. :try_end_ad} :catchall_13c

    const-string v2, "boa"

    .line 35
    :try_start_af
    sget-object v4, Landroid/os/Build;->BOARD:Ljava/lang/String;

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b4
    .catchall {:try_start_af .. :try_end_b4} :catchall_13c

    const-string v2, "mant"

    .line 36
    :try_start_b6
    sget-wide v6, Landroid/os/Build;->TIME:J

    invoke-virtual {v1, v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 37
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getLocaleInfo(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2
    :try_end_bf
    .catchall {:try_start_b6 .. :try_end_bf} :catchall_13c

    const-string v4, "ct"

    const/4 v6, 0x0

    .line 38
    :try_start_c2
    aget-object v7, v2, v6

    invoke-virtual {v1, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_c7
    .catchall {:try_start_c2 .. :try_end_c7} :catchall_13c

    const-string v4, "lang"

    .line 39
    :try_start_c9
    aget-object v2, v2, v5

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_ce
    .catchall {:try_start_c9 .. :try_end_ce} :catchall_13c

    const-string/jumbo v2, "tz"

    .line 40
    :try_start_d1
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getTimeZone(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_d8
    .catchall {:try_start_d1 .. :try_end_d8} :catchall_13c

    const-string v2, "pkg"

    .line 41
    :try_start_da
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_e1
    .catchall {:try_start_da .. :try_end_e1} :catchall_13c

    const-string v2, "disn"

    .line 42
    :try_start_e3
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAppName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 43
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getNetworkAccessMode(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2
    :try_end_ee
    .catchall {:try_start_e3 .. :try_end_ee} :catchall_13c

    const-string v4, "Wi-Fi"

    .line 44
    :try_start_f0
    aget-object v7, v2, v6

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_f6
    .catchall {:try_start_f0 .. :try_end_f6} :catchall_13c

    const-string v7, "ac"

    if-eqz v4, :cond_101

    :try_start_fa
    const-string/jumbo v0, "wifi"

    .line 45
    invoke-virtual {v1, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_113

    .line 47
    :cond_101
    aget-object v4, v2, v6

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10d

    .line 48
    invoke-virtual {v1, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_113

    :cond_10d
    const-string/jumbo v0, "unknown"

    .line 51
    invoke-virtual {v1, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 53
    :goto_113
    aget-object v0, v2, v5

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_119
    .catchall {:try_start_fa .. :try_end_119} :catchall_13c

    if-nez v0, :cond_122

    const-string v0, "ast"

    .line 54
    :try_start_11d
    aget-object v2, v2, v5

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 56
    :cond_122
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getNetworkType(Landroid/content/Context;)I

    move-result v0

    const-string v2, "nt"

    .line 57
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 59
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getDeviceToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 60
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13a

    const-string v0, "device_token"

    .line 61
    invoke-virtual {v1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 63
    :cond_13a
    sput-object v1, Lcom/uyumao/d;->h:Lorg/json/JSONObject;
    :try_end_13c
    .catchall {:try_start_11d .. :try_end_13c} :catchall_13c

    .line 67
    :catchall_13c
    sget-object p0, Lcom/uyumao/d;->h:Lorg/json/JSONObject;

    return-object p0
.end method

.method public static a(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .registers 6

    const-string v0, "sdk"

    const-string v1, "hit_sdk"

    if-eqz p0, :cond_2e

    if-nez p1, :cond_9

    goto :goto_2e

    .line 2
    :cond_9
    :try_start_9
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 4
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, ","

    .line 5
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 6
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    const/4 v2, 0x0

    .line 7
    :goto_20
    array-length v3, p1

    if-ge v2, v3, :cond_2b

    .line 8
    aget-object v3, p1, v2

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 10
    :cond_2b
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2e
    .catchall {:try_start_9 .. :try_end_2e} :catchall_2e

    :catchall_2e
    :cond_2e
    :goto_2e
    return-void
.end method

.method public static synthetic a(Z)Z
    .registers 1

    .line 1
    sput-boolean p0, Lcom/uyumao/d;->l:Z

    return p0
.end method


# virtual methods
.method public a(Ljava/lang/Object;I)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const-string v3, "network"

    const-string v4, "gps"

    const/16 v5, 0xca

    const-string v6, "location"

    const-string v7, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v8, "android.permission.ACCESS_FINE_LOCATION"

    const/16 v9, 0xcb

    const/4 v10, 0x0

    if-eq v2, v5, :cond_1cd

    const-wide/16 v11, 0x0

    if-eq v2, v9, :cond_18d

    packed-switch v2, :pswitch_data_200

    goto/16 :goto_1fe

    :pswitch_20
    const-string v2, "recv Dispatch.CL_APL msg."

    const-string v3, "CCG"

    .line 68
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    sget-boolean v2, Lcom/uyumao/d;->f:Z

    if-nez v2, :cond_31

    const-string v1, "apl switch is off, ignore collect trigger."

    .line 70
    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_31
    if-eqz v1, :cond_1fe

    .line 73
    instance-of v2, v1, Lorg/json/JSONObject;

    if-eqz v2, :cond_1fe

    .line 75
    :try_start_37
    check-cast v1, Lorg/json/JSONObject;

    .line 76
    sget-object v2, Lcom/uyumao/e;->c:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_53

    .line 77
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Future;

    if-eqz v2, :cond_53

    .line 78
    invoke-interface {v2}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v3

    if-nez v3, :cond_53

    invoke-interface {v2}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v2

    if-nez v2, :cond_53

    goto/16 :goto_1fe

    .line 82
    :cond_53
    new-instance v2, Lcom/uyumao/r;

    invoke-direct {v2, v1}, Lcom/uyumao/r;-><init>(Lorg/json/JSONObject;)V

    invoke-static {v2}, Lcom/uyumao/s;->a(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v1

    .line 83
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/uyumao/e;->c:Ljava/lang/ref/WeakReference;
    :try_end_63
    .catchall {:try_start_37 .. :try_end_63} :catchall_1fe

    goto/16 :goto_1fe

    .line 84
    :pswitch_65
    invoke-static {}, Lcom/uyumao/e;->b()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_70

    return-void

    :cond_70
    if-eqz v1, :cond_1fe

    .line 87
    instance-of v2, v1, Lorg/json/JSONObject;

    if-eqz v2, :cond_1fe

    .line 89
    :try_start_76
    check-cast v1, Lorg/json/JSONObject;

    sput-object v1, Lcom/uyumao/d;->k:Lorg/json/JSONObject;

    .line 90
    sget-boolean v1, Lcom/uyumao/d;->b:Z

    if-eqz v1, :cond_86

    .line 91
    sget-object v1, Lcom/uyumao/d;->g:Landroid/content/Context;

    invoke-static {v1}, Lcom/uyumao/e;->b(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    sput-object v1, Lcom/uyumao/d;->i:Lorg/json/JSONObject;

    .line 92
    :cond_86
    sget-boolean v1, Lcom/uyumao/d;->a:Z

    if-eqz v1, :cond_cf

    .line 93
    sget-object v1, Lcom/uyumao/d;->g:Landroid/content/Context;

    sget-object v2, Lcom/uyumao/d;->n:Landroid/location/LocationListener;
    :try_end_8e
    .catchall {:try_start_76 .. :try_end_8e} :catchall_1fe

    if-eqz v1, :cond_be

    if-nez v2, :cond_93

    goto :goto_be

    .line 94
    :cond_93
    :try_start_93
    invoke-static {v1, v8}, Lcom/uyumao/e;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_be

    .line 95
    invoke-static {v1, v7}, Lcom/uyumao/e;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_be

    .line 96
    invoke-virtual {v1, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    if-nez v1, :cond_a8

    goto :goto_be

    :cond_a8
    const/4 v5, 0x1

    .line 102
    invoke-virtual {v1, v5}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object v5

    .line 104
    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b5

    move-object v3, v4

    goto :goto_bb

    .line 106
    :cond_b5
    invoke-interface {v5, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_be

    .line 111
    :goto_bb
    invoke-virtual {v1, v3, v2, v10}, Landroid/location/LocationManager;->requestSingleUpdate(Ljava/lang/String;Landroid/location/LocationListener;Landroid/os/Looper;)V
    :try_end_be
    .catchall {:try_start_93 .. :try_end_be} :catchall_be

    .line 112
    :catchall_be
    :cond_be
    :goto_be
    :try_start_be
    sget-object v11, Lcom/uyumao/d;->g:Landroid/content/Context;

    const/16 v13, 0xca

    .line 113
    sget-object v14, Lcom/uyumao/d$e;->a:Lcom/uyumao/d;

    .line 114
    sget-object v15, Lcom/uyumao/d;->k:Lorg/json/JSONObject;

    const-wide/16 v16, 0x7530

    const/16 v12, 0x100

    .line 115
    invoke-static/range {v11 .. v17}, Lcom/uyumao/g;->a(Landroid/content/Context;IILcom/uyumao/g$a;Ljava/lang/Object;J)V

    goto/16 :goto_1fe

    .line 116
    :cond_cf
    sget-object v1, Lcom/uyumao/d;->g:Landroid/content/Context;

    .line 117
    sget-object v2, Lcom/uyumao/d$e;->a:Lcom/uyumao/d;

    .line 118
    sget-object v3, Lcom/uyumao/d;->k:Lorg/json/JSONObject;

    .line 119
    invoke-static {v1, v9, v2, v3}, Lcom/uyumao/g;->a(Landroid/content/Context;ILcom/uyumao/g$a;Ljava/lang/Object;)V
    :try_end_d8
    .catchall {:try_start_be .. :try_end_d8} :catchall_1fe

    goto/16 :goto_1fe

    .line 120
    :pswitch_da
    invoke-static {}, Lcom/uyumao/e;->b()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_e5

    return-void

    .line 121
    :cond_e5
    sget-boolean v2, Lcom/uyumao/d;->e:Z

    if-nez v2, :cond_ea

    return-void

    :cond_ea
    if-eqz v1, :cond_1fe

    .line 122
    instance-of v2, v1, Lorg/json/JSONObject;

    if-eqz v2, :cond_1fe

    .line 124
    :try_start_f0
    sget-object v2, Lcom/uyumao/d;->g:Landroid/content/Context;

    invoke-static {v2}, Lcom/uyumao/e;->a(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_129

    .line 125
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-gtz v3, :cond_ff

    goto :goto_129

    .line 129
    :cond_ff
    check-cast v1, Lorg/json/JSONObject;

    .line 130
    sget-object v3, Lcom/uyumao/d;->g:Landroid/content/Context;

    invoke-static {v3}, Lcom/uyumao/d;->a(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v3

    .line 131
    invoke-static {v3, v1}, Lcom/uyumao/d;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_10a
    .catchall {:try_start_f0 .. :try_end_10a} :catchall_1fe

    const-string v1, "bs"

    .line 132
    :try_start_10c
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_115
    .catchall {:try_start_10c .. :try_end_115} :catchall_119

    .line 133
    :try_start_115
    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_118

    :catchall_118
    move-object v10, v4

    .line 134
    :catchall_119
    :try_start_119
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    .line 135
    new-instance v2, Lcom/uyumao/d$c;

    invoke-direct {v2, v0, v1}, Lcom/uyumao/d$c;-><init>(Lcom/uyumao/d;Ljava/lang/String;)V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v2, v11, v12, v1}, Lcom/uyumao/s;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V
    :try_end_127
    .catchall {:try_start_119 .. :try_end_127} :catchall_1fe

    goto/16 :goto_1fe

    :cond_129
    :goto_129
    return-void

    .line 136
    :pswitch_12a
    invoke-static {}, Lcom/uyumao/e;->b()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_135

    return-void

    :cond_135
    if-eqz v1, :cond_1fe

    .line 141
    instance-of v2, v1, Lorg/json/JSONObject;

    if-eqz v2, :cond_1fe

    .line 142
    :try_start_13b
    sget-boolean v2, Lcom/uyumao/d;->c:Z

    if-eqz v2, :cond_146

    .line 143
    sget-object v2, Lcom/uyumao/d;->g:Landroid/content/Context;

    invoke-static {v2}, Lcom/uyumao/e;->e(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v2

    goto :goto_147

    :cond_146
    move-object v2, v10

    .line 144
    :goto_147
    sget-boolean v3, Lcom/uyumao/d;->d:Z

    if-eqz v3, :cond_152

    .line 145
    sget-object v3, Lcom/uyumao/d;->g:Landroid/content/Context;

    invoke-static {v3}, Lcom/uyumao/e;->f(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v3

    goto :goto_153

    :cond_152
    move-object v3, v10

    :goto_153
    if-nez v2, :cond_158

    if-nez v3, :cond_158

    return-void

    .line 155
    :cond_158
    check-cast v1, Lorg/json/JSONObject;

    .line 156
    sget-object v4, Lcom/uyumao/d;->g:Landroid/content/Context;

    invoke-static {v4}, Lcom/uyumao/d;->a(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v4

    .line 157
    invoke-static {v4, v1}, Lcom/uyumao/d;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_163
    .catchall {:try_start_13b .. :try_end_163} :catchall_1fe

    const-string/jumbo v1, "wifi"

    const-string/jumbo v5, "wifi_list"

    .line 158
    :try_start_169
    new-instance v6, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_172
    .catchall {:try_start_169 .. :try_end_172} :catchall_17d

    if-eqz v2, :cond_177

    .line 160
    :try_start_174
    invoke-virtual {v6, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_177
    if-eqz v3, :cond_17c

    .line 163
    invoke-virtual {v6, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_17c
    .catchall {:try_start_174 .. :try_end_17c} :catchall_17c

    :catchall_17c
    :cond_17c
    move-object v10, v6

    .line 164
    :catchall_17d
    :try_start_17d
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    .line 165
    new-instance v2, Lcom/uyumao/d$b;

    invoke-direct {v2, v0, v1}, Lcom/uyumao/d$b;-><init>(Lcom/uyumao/d;Ljava/lang/String;)V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v2, v11, v12, v1}, Lcom/uyumao/s;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V
    :try_end_18b
    .catchall {:try_start_17d .. :try_end_18b} :catchall_1fe

    goto/16 :goto_1fe

    .line 251
    :cond_18d
    sget-object v2, Lcom/uyumao/d;->i:Lorg/json/JSONObject;

    if-nez v2, :cond_196

    sget-object v2, Lcom/uyumao/d;->j:Lorg/json/JSONObject;

    if-nez v2, :cond_196

    return-void

    :cond_196
    if-eqz v1, :cond_1fe

    .line 255
    instance-of v1, v1, Lorg/json/JSONObject;

    if-eqz v1, :cond_1fe

    .line 259
    :try_start_19c
    sget-object v1, Lcom/uyumao/d;->g:Landroid/content/Context;

    invoke-static {v1}, Lcom/uyumao/d;->a(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    .line 260
    sget-object v2, Lcom/uyumao/d;->k:Lorg/json/JSONObject;

    invoke-static {v1, v2}, Lcom/uyumao/d;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    .line 261
    sget-object v2, Lcom/uyumao/d;->i:Lorg/json/JSONObject;

    sget-object v3, Lcom/uyumao/d;->j:Lorg/json/JSONObject;

    invoke-static {v2, v3}, Lcom/uyumao/e;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v2
    :try_end_1af
    .catchall {:try_start_19c .. :try_end_1af} :catchall_1fe

    const-string v3, "lbs"

    .line 262
    :try_start_1b1
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1ba
    .catchall {:try_start_1b1 .. :try_end_1ba} :catchall_1be

    .line 263
    :try_start_1ba
    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1bd
    .catchall {:try_start_1ba .. :try_end_1bd} :catchall_1bd

    :catchall_1bd
    move-object v10, v4

    .line 264
    :catchall_1be
    :try_start_1be
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    .line 266
    new-instance v2, Lcom/uyumao/d$d;

    invoke-direct {v2, v0, v1}, Lcom/uyumao/d$d;-><init>(Lcom/uyumao/d;Ljava/lang/String;)V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v2, v11, v12, v1}, Lcom/uyumao/s;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V
    :try_end_1cc
    .catchall {:try_start_1be .. :try_end_1cc} :catchall_1fe

    goto :goto_1fe

    .line 267
    :cond_1cd
    sget-boolean v1, Lcom/uyumao/d;->l:Z

    if-eqz v1, :cond_1d2

    return-void

    .line 271
    :cond_1d2
    sget-object v1, Lcom/uyumao/d;->g:Landroid/content/Context;

    sget-object v2, Lcom/uyumao/d;->n:Landroid/location/LocationListener;

    if-eqz v1, :cond_1f3

    if-nez v2, :cond_1db

    goto :goto_1f3

    .line 272
    :cond_1db
    :try_start_1db
    invoke-static {v1, v8}, Lcom/uyumao/e;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1f3

    .line 273
    invoke-static {v1, v7}, Lcom/uyumao/e;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1f3

    .line 274
    invoke-virtual {v1, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    if-nez v1, :cond_1f0

    goto :goto_1f3

    .line 279
    :cond_1f0
    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_1f3
    .catchall {:try_start_1db .. :try_end_1f3} :catchall_1f3

    .line 280
    :catchall_1f3
    :cond_1f3
    :goto_1f3
    sput-object v10, Lcom/uyumao/d;->j:Lorg/json/JSONObject;

    .line 281
    sget-object v1, Lcom/uyumao/d;->g:Landroid/content/Context;

    .line 282
    sget-object v2, Lcom/uyumao/d$e;->a:Lcom/uyumao/d;

    .line 283
    sget-object v3, Lcom/uyumao/d;->k:Lorg/json/JSONObject;

    .line 284
    invoke-static {v1, v9, v2, v3}, Lcom/uyumao/g;->a(Landroid/content/Context;ILcom/uyumao/g$a;Ljava/lang/Object;)V

    :catchall_1fe
    :cond_1fe
    :goto_1fe
    return-void

    nop

    :pswitch_data_200
    .packed-switch 0x65
        :pswitch_12a
        :pswitch_da
        :pswitch_65
        :pswitch_20
    .end packed-switch
.end method

###### Class com.uyumao.d.a (com.uyumao.d$a)
.class public final Lcom/uyumao/d$a;
.super Ljava/lang/Object;
.source "CcgAgent.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uyumao/d;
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
.method public onLocationChanged(Landroid/location/Location;)V
    .registers 13

    const/4 v0, 0x1

    .line 1
    invoke-static {v0}, Lcom/uyumao/d;->a(Z)Z

    .line 3
    :try_start_4
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    .line 4
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    .line 5
    invoke-virtual {p1}, Landroid/location/Location;->getTime()J

    move-result-wide v4

    .line 8
    invoke-virtual {p1}, Landroid/location/Location;->hasAltitude()Z

    move-result v6

    const-wide/16 v7, 0x0

    if-eqz v6, :cond_1d

    .line 9
    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v9

    goto :goto_1e

    :cond_1d
    move-wide v9, v7

    .line 11
    :goto_1e
    invoke-virtual {p1}, Landroid/location/Location;->hasSpeed()Z

    move-result v6

    if-eqz v6, :cond_29

    .line 12
    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result p1

    float-to-double v7, p1

    .line 15
    :cond_29
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 16
    sput-object p1, Lcom/uyumao/d;->j:Lorg/json/JSONObject;

    const-string v6, "lat"

    .line 17
    invoke-virtual {p1, v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 18
    sget-object p1, Lcom/uyumao/d;->j:Lorg/json/JSONObject;

    const-string v0, "lng"

    .line 19
    invoke-virtual {p1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 20
    sget-object p1, Lcom/uyumao/d;->j:Lorg/json/JSONObject;

    const-string v0, "alt"

    .line 21
    invoke-virtual {p1, v0, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 22
    sget-object p1, Lcom/uyumao/d;->j:Lorg/json/JSONObject;

    const-string v0, "acc"

    .line 23
    invoke-virtual {p1, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 24
    sget-object p1, Lcom/uyumao/d;->j:Lorg/json/JSONObject;

    const-string v0, "lts"

    .line 25
    invoke-virtual {p1, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 26
    sget-object p1, Lcom/uyumao/d;->g:Landroid/content/Context;

    .line 27
    sget-object v0, Lcom/uyumao/d$e;->a:Lcom/uyumao/d;

    .line 28
    sget-object v1, Lcom/uyumao/d;->k:Lorg/json/JSONObject;

    const/16 v2, 0xcb

    .line 29
    invoke-static {p1, v2, v0, v1}, Lcom/uyumao/g;->a(Landroid/content/Context;ILcom/uyumao/g$a;Ljava/lang/Object;)V
    :try_end_5c
    .catchall {:try_start_4 .. :try_end_5c} :catchall_5c

    :catchall_5c
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .registers 4

    return-void
.end method

###### Class com.uyumao.d.b (com.uyumao.d$b)
.class public Lcom/uyumao/d$b;
.super Ljava/lang/Object;
.source "CcgAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uyumao/d;->a(Ljava/lang/Object;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/uyumao/d;Ljava/lang/String;)V
    .registers 3

    .line 1
    iput-object p2, p0, Lcom/uyumao/d$b;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1
    sget-object v0, Lcom/uyumao/d;->g:Landroid/content/Context;

    .line 2
    iget-object v1, p0, Lcom/uyumao/d$b;->a:Ljava/lang/String;

    const-string v2, "https://yumao.puata.info/cc_info"

    invoke-static {v0, v2, v1}, Lcom/uyumao/k;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

###### Class com.uyumao.d.c (com.uyumao.d$c)
.class public Lcom/uyumao/d$c;
.super Ljava/lang/Object;
.source "CcgAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uyumao/d;->a(Ljava/lang/Object;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/uyumao/d;Ljava/lang/String;)V
    .registers 3

    .line 1
    iput-object p2, p0, Lcom/uyumao/d$c;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1
    sget-object v0, Lcom/uyumao/d;->g:Landroid/content/Context;

    .line 2
    iget-object v1, p0, Lcom/uyumao/d$c;->a:Ljava/lang/String;

    const-string v2, "https://yumao.puata.info/cc_info"

    invoke-static {v0, v2, v1}, Lcom/uyumao/k;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

###### Class com.uyumao.d.RunnableC0035d (com.uyumao.d$d)
.class public Lcom/uyumao/d$d;
.super Ljava/lang/Object;
.source "CcgAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uyumao/d;->a(Ljava/lang/Object;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/uyumao/d;Ljava/lang/String;)V
    .registers 3

    .line 1
    iput-object p2, p0, Lcom/uyumao/d$d;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1
    sget-object v0, Lcom/uyumao/d;->g:Landroid/content/Context;

    .line 2
    iget-object v1, p0, Lcom/uyumao/d$d;->a:Ljava/lang/String;

    const-string v2, "https://yumao.puata.info/cc_info"

    invoke-static {v0, v2, v1}, Lcom/uyumao/k;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

###### Class com.uyumao.d.e (com.uyumao.d$e)
.class public Lcom/uyumao/d$e;
.super Ljava/lang/Object;
.source "CcgAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uyumao/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# static fields
.field public static final a:Lcom/uyumao/d;


# direct methods
.method public static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lcom/uyumao/d;

    .line 2
    invoke-direct {v0}, Lcom/uyumao/d;-><init>()V

    .line 3
    sput-object v0, Lcom/uyumao/d$e;->a:Lcom/uyumao/d;

    return-void
.end method
