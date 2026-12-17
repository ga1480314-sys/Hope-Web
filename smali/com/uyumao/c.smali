###### Class com.uyumao.c (com.uyumao.c)
.class public Lcom/uyumao/c;
.super Ljava/lang/Object;
.source "UYMInnerManager.java"


# static fields
.field public static a:Z = false

.field public static b:Lcom/uyumao/h;


# direct methods
.method public static a(Landroid/content/Context;Lcom/uyumao/i;Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .registers 12

    const-string v0, "imp"

    const-string v1, ""

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1
    :try_start_7
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_dd

    const-string v6, "ak"

    .line 2
    :try_start_e
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getUMId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_db

    const-string/jumbo v7, "umid"

    if-nez v6, :cond_22

    .line 4
    :try_start_1e
    invoke-virtual {v5, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_29

    .line 6
    :cond_22
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getUMId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 8
    :goto_29
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getActiveUser(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v6
    :try_end_2d
    .catchall {:try_start_1e .. :try_end_2d} :catchall_db

    const-string v7, "puid"

    if-eqz v6, :cond_43

    :try_start_31
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getActiveUser(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v6

    array-length v6, v6

    const/4 v8, 0x2

    if-ne v6, v8, :cond_43

    .line 9
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getActiveUser(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v2

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_46

    .line 11
    :cond_43
    invoke-virtual {v5, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 13
    :goto_46
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6
    :try_end_4a
    .catchall {:try_start_31 .. :try_end_4a} :catchall_db

    const-string v7, "aid"

    if-nez v6, :cond_52

    .line 14
    :try_start_4e
    invoke-virtual {v5, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_59

    .line 16
    :cond_52
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 18
    :goto_59
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6
    :try_end_5d
    .catchall {:try_start_4e .. :try_end_5d} :catchall_db

    const-string v7, "atoken"

    if-nez v6, :cond_65

    .line 19
    :try_start_61
    invoke-virtual {v5, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_6c

    .line 21
    :cond_65
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6c
    .catchall {:try_start_61 .. :try_end_6c} :catchall_db

    :goto_6c
    const-string v6, "oaid"

    .line 23
    :try_start_6e
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getOaid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_75
    .catchall {:try_start_6e .. :try_end_75} :catchall_db

    const-string v6, "idfa"

    .line 24
    :try_start_77
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getIdfa(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_7e
    .catchall {:try_start_77 .. :try_end_7e} :catchall_db

    const-string v6, "db"

    .line 25
    :try_start_80
    sget-object v7, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_85
    .catchall {:try_start_80 .. :try_end_85} :catchall_db

    const-string v6, "dm"

    .line 26
    :try_start_87
    sget-object v7, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "os"

    const-string v7, "Android"

    .line 27
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_93
    .catchall {:try_start_87 .. :try_end_93} :catchall_db

    const-string v6, "ov"

    .line 28
    :try_start_95
    sget-object v7, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v6, "sv"

    const-string v7, "1.1.2"

    .line 29
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a2
    .catchall {:try_start_95 .. :try_end_a2} :catchall_db

    const-string v6, "av"

    .line 30
    :try_start_a4
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_ab
    .catchall {:try_start_a4 .. :try_end_ab} :catchall_db

    const-string v6, "chn"

    .line 31
    :try_start_ad
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->getChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b4
    .catchall {:try_start_ad .. :try_end_b4} :catchall_db

    const-string v6, "cts"

    .line 32
    :try_start_b6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_bd
    .catchall {:try_start_b6 .. :try_end_bd} :catchall_db

    const-string v6, "pkg"

    .line 35
    :try_start_bf
    invoke-static {p0}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v6, "uyumao_info"

    .line 38
    invoke-virtual {p0, v6, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 39
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_e2

    .line 40
    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_da
    .catchall {:try_start_bf .. :try_end_da} :catchall_db

    goto :goto_e2

    :catchall_db
    move-exception v0

    goto :goto_df

    :catchall_dd
    move-exception v0

    move-object v5, v4

    .line 43
    :goto_df
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_e2
    :goto_e2
    if-nez v5, :cond_e6

    goto/16 :goto_18a

    .line 44
    :cond_e6
    :try_start_e6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_eb
    .catchall {:try_start_e6 .. :try_end_eb} :catchall_185

    if-eqz p1, :cond_11b

    const-string v4, "le"

    .line 46
    :try_start_ef
    iget v6, p1, Lcom/uyumao/i;->a:I

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_f4
    .catchall {:try_start_ef .. :try_end_f4} :catchall_185

    const-string/jumbo v4, "vo"

    .line 47
    :try_start_f7
    iget v6, p1, Lcom/uyumao/i;->b:I

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_fc
    .catchall {:try_start_f7 .. :try_end_fc} :catchall_185

    const-string/jumbo v4, "te"

    .line 48
    :try_start_ff
    iget v6, p1, Lcom/uyumao/i;->c:I

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_104
    .catchall {:try_start_ff .. :try_end_104} :catchall_185

    const-string/jumbo v4, "st"

    .line 49
    :try_start_107
    iget v6, p1, Lcom/uyumao/i;->d:I

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_10c
    .catchall {:try_start_107 .. :try_end_10c} :catchall_185

    const-string v4, "ch"

    .line 50
    :try_start_10e
    iget v6, p1, Lcom/uyumao/i;->e:I

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_113
    .catchall {:try_start_10e .. :try_end_113} :catchall_185

    const-string/jumbo v4, "ts"

    .line 51
    :try_start_116
    iget-wide v6, p1, Lcom/uyumao/i;->f:J

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 53
    :cond_11b
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V
    :try_end_120
    .catchall {:try_start_116 .. :try_end_120} :catchall_185

    const-string v4, "mcc"

    if-nez p0, :cond_125

    goto :goto_134

    .line 54
    :cond_125
    :try_start_125
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->mcc:I

    .line 55
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6
    :try_end_133
    .catchall {:try_start_125 .. :try_end_133} :catchall_134

    goto :goto_135

    :catchall_134
    :goto_134
    move-object v6, v1

    .line 56
    :goto_135
    :try_start_135
    invoke-virtual {p1, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_138
    .catchall {:try_start_135 .. :try_end_138} :catchall_185

    const-string v4, "mnc"

    if-nez p0, :cond_13d

    goto :goto_15f

    .line 57
    :cond_13d
    :try_start_13d
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->mnc:I

    .line 58
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7
    :try_end_14b
    .catchall {:try_start_13d .. :try_end_14b} :catchall_15f

    const/16 v8, 0xa

    if-ge v6, v8, :cond_15e

    const-string v7, "%02d"

    :try_start_151
    new-array v2, v2, [Ljava/lang/Object;

    .line 60
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v3

    invoke-static {v7, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_15d
    .catchall {:try_start_151 .. :try_end_15d} :catchall_15f

    goto :goto_15f

    :cond_15e
    move-object v1, v7

    .line 61
    :catchall_15f
    :goto_15f
    :try_start_15f
    invoke-virtual {p1, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_162
    .catchall {:try_start_15f .. :try_end_162} :catchall_185

    const-string v1, "net"

    .line 62
    :try_start_164
    invoke-static {p0}, Lcom/uyumao/e;->c(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, v3

    invoke-virtual {p1, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "battery"

    .line 63
    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p2, :cond_17f

    .line 64
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-eqz p0, :cond_17f

    const-string p0, "net_state"

    .line 65
    invoke-virtual {p1, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_17f
    const-string p0, "anti"

    .line 68
    invoke-virtual {v5, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_184
    .catchall {:try_start_164 .. :try_end_184} :catchall_185

    goto :goto_189

    :catchall_185
    move-exception p0

    .line 70
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_189
    move-object v4, v5

    :goto_18a
    return-object v4
.end method

.method public static a(Landroid/content/Context;Lorg/json/JSONObject;Z)V
    .registers 9

    const-string v0, "resp_code"

    const-string v1, "imp"

    const-string v2, "UYMInnerManager"

    if-nez p1, :cond_f

    const-string p0, "JSONObject in sendInitData() is null."

    .line 71
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b8

    .line 75
    :cond_f
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://yumao.puata.info/anti_logs"

    invoke-static {p0, v4, v3}, Lcom/uyumao/k;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 77
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "msg: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "; json: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v3, :cond_39

    goto/16 :goto_b8

    .line 82
    :cond_39
    :try_start_39
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 83
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2
    :try_end_42
    .catchall {:try_start_39 .. :try_end_42} :catchall_b4

    const/4 v3, 0x0

    const-string/jumbo v4, "uyumao_info"

    if-eqz v2, :cond_5b

    .line 84
    :try_start_48
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 85
    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 86
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5b
    if-eqz p2, :cond_b8

    .line 91
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8e

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_8e

    .line 92
    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 93
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance p2, Ljava/text/SimpleDateFormat;
    :try_end_73
    .catchall {:try_start_48 .. :try_end_73} :catchall_b4

    const-string/jumbo v0, "yyyyMMdd"

    :try_start_76
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p2, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 95
    :cond_8e
    new-instance p1, Ljava/io/File;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "net_change"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/uyumao/e;->a(Ljava/io/File;)V
    :try_end_b3
    .catchall {:try_start_76 .. :try_end_b3} :catchall_b4

    goto :goto_b8

    :catchall_b4
    move-exception p0

    .line 98
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_b8
    :goto_b8
    return-void
.end method
