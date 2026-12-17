###### Class com.umeng.analytics.pro.al (com.umeng.analytics.pro.al)
.class public Lcom/umeng/analytics/pro/al;
.super Ljava/lang/Object;
.source "ModelHelper.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;ILorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 7

    const/4 v0, 0x0

    .line 102
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_4a

    .line 103
    :try_start_6
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 104
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4b

    const-string v2, "atoken"

    .line 105
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 106
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getDeviceToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 107
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    const-string v0, "device_token"

    .line 108
    invoke-virtual {v1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_24
    const-string p0, "model"

    .line 110
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "os"

    const-string v0, "android"

    .line 111
    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "os_version"

    .line 112
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "hit_sdk"

    .line 113
    invoke-virtual {v1, p0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "sdk"

    .line 114
    invoke-virtual {v1, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "e"

    .line 115
    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_48
    .catchall {:try_start_6 .. :try_end_48} :catchall_49

    goto :goto_4b

    :catchall_49
    move-object v0, v1

    :catchall_4a
    move-object v1, v0

    :cond_4b
    :goto_4b
    return-object v1
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 11

    const-string v0, ""

    const-string v1, "MobclickRT"

    const-string v2, "[getCloudConfigParam] error "

    const/4 v3, 0x0

    .line 29
    :try_start_7
    new-instance v4, Lcom/umeng/analytics/pro/ak;

    invoke-direct {v4}, Lcom/umeng/analytics/pro/ak;-><init>()V

    .line 30
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getUMId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 31
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_17

    return-object v3

    .line 34
    :cond_17
    invoke-virtual {v4, v5}, Lcom/umeng/analytics/pro/ak;->a(Ljava/lang/String;)V

    .line 35
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 36
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_25

    return-object v3

    .line 39
    :cond_25
    invoke-virtual {v4, v5}, Lcom/umeng/analytics/pro/ak;->b(Ljava/lang/String;)V

    .line 40
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/umeng/analytics/pro/ak;->c(Ljava/lang/String;)V

    const-string v5, "9.6.4"

    .line 41
    invoke-virtual {v4, v5}, Lcom/umeng/analytics/pro/ak;->d(Ljava/lang/String;)V

    .line 42
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/umeng/analytics/pro/ak;->e(Ljava/lang/String;)V

    .line 43
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/umeng/analytics/pro/ak;->f(Ljava/lang/String;)V

    .line 44
    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/umeng/analytics/pro/ak;->g(Ljava/lang/String;)V

    .line 45
    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/umeng/analytics/pro/ak;->h(Ljava/lang/String;)V

    .line 46
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getLocaleInfo(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    .line 47
    aget-object v7, v5, v6

    invoke-virtual {v4, v7}, Lcom/umeng/analytics/pro/ak;->i(Ljava/lang/String;)V

    const/4 v7, 0x0

    .line 48
    aget-object v5, v5, v7

    invoke-virtual {v4, v5}, Lcom/umeng/analytics/pro/ak;->j(Ljava/lang/String;)V

    .line 49
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getResolutionArray(Landroid/content/Context;)[I

    move-result-object v5

    .line 50
    aget v8, v5, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v8}, Lcom/umeng/analytics/pro/ak;->b(Ljava/lang/Integer;)V

    .line 51
    aget v5, v5, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/umeng/analytics/pro/ak;->a(Ljava/lang/Integer;)V

    const-string v5, "install_datetime"

    .line 52
    invoke-static {p0, v5, v0}, Lcom/umeng/analytics/pro/ap;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-virtual {v4, v0}, Lcom/umeng/analytics/pro/ak;->k(Ljava/lang/String;)V
    :try_end_8a
    .catchall {:try_start_7 .. :try_end_8a} :catchall_15c

    .line 56
    :try_start_8a
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_8f
    .catch Lorg/json/JSONException; {:try_start_8a .. :try_end_8f} :catch_146
    .catchall {:try_start_8a .. :try_end_8f} :catchall_15c

    .line 57
    :try_start_8f
    sget-object v3, Lcom/umeng/analytics/pro/ak;->a:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 58
    sget-object v3, Lcom/umeng/analytics/pro/ak;->c:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 59
    sget-object v3, Lcom/umeng/analytics/pro/ak;->b:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 60
    sget-object v3, Lcom/umeng/analytics/pro/ak;->d:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->d()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 61
    sget-object v3, Lcom/umeng/analytics/pro/ak;->e:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->e()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 62
    sget-object v3, Lcom/umeng/analytics/pro/ak;->f:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->f()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 63
    sget-object v3, Lcom/umeng/analytics/pro/ak;->g:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->g()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 64
    sget-object v3, Lcom/umeng/analytics/pro/ak;->h:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->h()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    sget-object v3, Lcom/umeng/analytics/pro/ak;->k:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->k()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 66
    sget-object v3, Lcom/umeng/analytics/pro/ak;->j:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->j()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    sget-object v3, Lcom/umeng/analytics/pro/ak;->l:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->l()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    sget-object v3, Lcom/umeng/analytics/pro/ak;->i:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->i()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 69
    sget-object v3, Lcom/umeng/analytics/pro/ak;->m:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/ak;->m()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v3, "zid"

    .line 71
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "platform"

    const-string v3, "android"

    .line 72
    invoke-virtual {v0, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 73
    invoke-static {}, Lcom/umeng/analytics/pro/ap;->a()Ljava/util/Map;

    move-result-object p0

    .line 74
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    const-string p0, "optional"

    .line 75
    invoke-virtual {v0, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "@"

    .line 76
    invoke-virtual {p1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 77
    array-length p1, p0
    :try_end_12a
    .catch Lorg/json/JSONException; {:try_start_8f .. :try_end_12a} :catch_143
    .catchall {:try_start_8f .. :try_end_12a} :catchall_140

    const/4 v1, 0x4

    if-ne p1, v1, :cond_13f

    .line 79
    :try_start_12d
    aget-object p1, p0, v7

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 80
    aget-object p0, p0, v6

    const-string p1, "s1"

    .line 81
    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "s2"

    .line 82
    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_13f
    .catchall {:try_start_12d .. :try_end_13f} :catchall_13f

    :catchall_13f
    :cond_13f
    return-object v0

    :catchall_140
    move-exception p0

    move-object v3, v0

    goto :goto_15d

    :catch_143
    move-exception p0

    move-object v3, v0

    goto :goto_147

    :catch_146
    move-exception p0

    .line 91
    :goto_147
    :try_start_147
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/umeng/commonsdk/debug/UMRTLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15b
    .catchall {:try_start_147 .. :try_end_15b} :catchall_15c

    goto :goto_171

    :catchall_15c
    move-exception p0

    .line 94
    :goto_15d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/umeng/commonsdk/debug/UMRTLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_171
    return-object v3
.end method
