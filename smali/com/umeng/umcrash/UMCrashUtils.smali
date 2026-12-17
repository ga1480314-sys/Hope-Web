###### Class com.umeng.umcrash.UMCrashUtils (com.umeng.umcrash.UMCrashUtils)
.class public Lcom/umeng/umcrash/UMCrashUtils;
.super Ljava/lang/Object;
.source "UMCrashUtils.java"


# static fields
.field private static final DEF_CLOSE_RATE:I = 0x0

.field private static final MAX_TRACE_RATE:I = 0x64

.field public static final UNKNOW:Ljava/lang/String; = ""


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkPermission(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 8

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    :try_start_4
    const-string v1, "android.content.Context"

    .line 223
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "checkSelfPermission"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    .line 224
    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p1, v2, v0

    .line 225
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_25
    .catchall {:try_start_4 .. :try_end_25} :catchall_28

    if-nez p0, :cond_28

    move v0, v3

    :catchall_28
    :cond_28
    return v0
.end method

.method public static getActiveUser(Landroid/content/Context;)[Ljava/lang/String;
    .registers 8

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    const-string v1, "com.umeng.commonsdk.utils.UMUtils"

    .line 128
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_a
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_a} :catch_b

    goto :goto_c

    :catch_b
    move-object v1, v0

    :goto_c
    if-eqz v1, :cond_2f

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_10
    const-string v4, "getActiveUser"

    new-array v5, v3, [Ljava/lang/Class;

    .line 134
    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v2

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_1c
    .catch Ljava/lang/NoSuchMethodException; {:try_start_10 .. :try_end_1c} :catch_1d

    goto :goto_1e

    :catch_1d
    move-object v1, v0

    :goto_1e
    if-eqz v1, :cond_2f

    :try_start_20
    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v2

    .line 139
    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2f

    .line 141
    check-cast p0, [Ljava/lang/String;

    check-cast p0, [Ljava/lang/String;
    :try_end_2e
    .catch Ljava/lang/IllegalAccessException; {:try_start_20 .. :try_end_2e} :catch_2f
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_20 .. :try_end_2e} :catch_2f

    move-object v0, p0

    :catch_2f
    :cond_2f
    return-object v0
.end method

.method public static getInnerConfig(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 5

    if-eqz p0, :cond_1c

    .line 59
    :try_start_2
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1c

    const-string/jumbo v0, "um_umcrash"

    const/4 v1, 0x0

    .line 60
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 62
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_16
    .catchall {:try_start_2 .. :try_end_16} :catchall_18

    move p2, p0

    goto :goto_1c

    :catchall_18
    move-exception p0

    .line 66
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1c
    :goto_1c
    return p2
.end method

.method public static getNetworkOperatorName(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    :try_start_5
    const-string v1, "phone"

    .line 199
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    const-string v2, "android.permission.READ_PHONE_STATE"

    .line 200
    invoke-static {p0, v2}, Lcom/umeng/umcrash/UMCrashUtils;->checkPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1c

    if-eqz v1, :cond_1c

    .line 202
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object p0
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_1c

    return-object p0

    :catchall_1c
    :cond_1c
    return-object v0
.end method

.method public static isHarmony(Landroid/content/Context;)Z
    .registers 5

    const-string/jumbo v0, "um_apm_harmony"

    const/4 v1, 0x0

    :try_start_4
    const-string/jumbo v2, "um_umcrash"

    .line 97
    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 98
    invoke-interface {v2, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 99
    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    .line 101
    :cond_16
    new-instance v0, Lcom/umeng/umcrash/UMCrashUtils$1;

    invoke-direct {v0, p0, v2}, Lcom/umeng/umcrash/UMCrashUtils$1;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    invoke-static {v0}, Lcom/efs/sdk/base/core/util/concurrent/WorkThreadUtil;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_1e

    :catchall_1e
    return v1
.end method

.method public static random(I)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x1

    const/16 v2, 0x64

    if-ne p0, v2, :cond_a

    return v1

    .line 31
    :cond_a
    new-instance v3, Ljava/util/Random;

    invoke-direct {v3}, Ljava/util/Random;-><init>()V

    .line 32
    invoke-virtual {v3, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    if-gt v2, p0, :cond_16

    return v1

    :cond_16
    return v0
.end method

.method public static saveInnerConfig(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    if-eqz p0, :cond_2d

    .line 42
    :try_start_2
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2d

    if-eqz p2, :cond_2d

    const-string/jumbo v0, "um_umcrash"

    const/4 v1, 0x0

    .line 43
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_2d

    .line 45
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-eqz p0, :cond_2d

    .line 47
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 48
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_28
    .catchall {:try_start_2 .. :try_end_28} :catchall_29

    goto :goto_2d

    :catchall_29
    move-exception p0

    .line 53
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2d
    :goto_2d
    return-void
.end method

.method public static setCommonTag(Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    :try_start_0
    const-string v0, "com.umeng.commonsdk.UMConfigure"

    .line 73
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_57

    const-string v1, "com.umeng.commonsdk.UMConfigure$BS_TYPE"

    .line 75
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_57

    const-string v2, "setModuleTag"

    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    .line 77
    const-class v6, Ljava/lang/String;

    const/4 v7, 0x1

    aput-object v6, v4, v7

    const-class v6, Ljava/lang/String;

    const/4 v8, 0x2

    aput-object v6, v4, v8

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz v2, :cond_57

    .line 79
    invoke-virtual {v2, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 80
    invoke-virtual {v1}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Enum;

    .line 81
    array-length v4, v1

    move v6, v5

    :goto_33
    if-ge v6, v4, :cond_57

    aget-object v9, v1, v6

    if-eqz v9, :cond_50

    .line 82
    invoke-virtual {v9}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v10

    const-string v11, "APM"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_50

    new-array v10, v3, [Ljava/lang/Object;

    aput-object v9, v10, v5

    aput-object p0, v10, v7

    aput-object p1, v10, v8

    .line 83
    invoke-virtual {v2, v0, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_50
    .catchall {:try_start_0 .. :try_end_50} :catchall_53

    :cond_50
    add-int/lit8 v6, v6, 0x1

    goto :goto_33

    :catchall_53
    move-exception p0

    .line 90
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_57
    return-void
.end method

.method public static setIntegrationTesingParams(Ljava/lang/String;)V
    .registers 3

    .line 177
    invoke-static {}, Lcom/uc/crashsdk/export/CrashApi;->getInstance()Lcom/uc/crashsdk/export/CrashApi;

    move-result-object v0

    const-string/jumbo v1, "um_dk"

    if-eqz v0, :cond_10

    .line 178
    invoke-static {}, Lcom/uc/crashsdk/export/CrashApi;->getInstance()Lcom/uc/crashsdk/export/CrashApi;

    move-result-object v0

    invoke-virtual {v0, v1, p0}, Lcom/uc/crashsdk/export/CrashApi;->addHeaderInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    :cond_10
    invoke-static {}, Lcom/umeng/umcrash/UMCrash;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 182
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 183
    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    invoke-static {}, Lcom/umeng/umcrash/UMCrash;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/efs/sdk/base/EfsReporter;->addPublicParams(Ljava/util/Map;)V

    :cond_25
    return-void
.end method

.method public static setPuidAndProvider(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 158
    invoke-static {}, Lcom/uc/crashsdk/export/CrashApi;->getInstance()Lcom/uc/crashsdk/export/CrashApi;

    move-result-object v0

    const-string/jumbo v1, "um_app_provider"

    const-string/jumbo v2, "um_app_puid"

    if-eqz v0, :cond_1a

    .line 159
    invoke-static {}, Lcom/uc/crashsdk/export/CrashApi;->getInstance()Lcom/uc/crashsdk/export/CrashApi;

    move-result-object v0

    invoke-virtual {v0, v2, p0}, Lcom/uc/crashsdk/export/CrashApi;->addHeaderInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-static {}, Lcom/uc/crashsdk/export/CrashApi;->getInstance()Lcom/uc/crashsdk/export/CrashApi;

    move-result-object v0

    invoke-virtual {v0, v1, p1}, Lcom/uc/crashsdk/export/CrashApi;->addHeaderInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    :cond_1a
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 163
    invoke-virtual {v0, v2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    invoke-static {}, Lcom/umeng/umcrash/UMCrash;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object p0

    if-eqz p0, :cond_32

    .line 166
    invoke-static {}, Lcom/umeng/umcrash/UMCrash;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/efs/sdk/base/EfsReporter;->addPublicParams(Ljava/util/Map;)V

    :cond_32
    return-void
.end method

.method public static splitByByte(Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    .line 244
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 246
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_b
    if-ge v2, v1, :cond_23

    .line 249
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    .line 250
    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    .line 251
    array-length v5, v5

    add-int/2addr v3, v5

    if-lt p1, v3, :cond_23

    .line 253
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_23

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 259
    :catchall_23
    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

###### Class com.umeng.umcrash.UMCrashUtils.AnonymousClass1 (com.umeng.umcrash.UMCrashUtils$1)
.class final Lcom/umeng/umcrash/UMCrashUtils$1;
.super Ljava/lang/Object;
.source "UMCrashUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/umcrash/UMCrashUtils;->isHarmony(Landroid/content/Context;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$sp:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .registers 3

    .line 101
    iput-object p1, p0, Lcom/umeng/umcrash/UMCrashUtils$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/umeng/umcrash/UMCrashUtils$1;->val$sp:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 105
    :try_start_0
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "config_os_brand"

    const-string/jumbo v2, "string"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 106
    iget-object v1, p0, Lcom/umeng/umcrash/UMCrashUtils$1;->val$context:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "harmony"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 107
    iget-object v1, p0, Lcom/umeng/umcrash/UMCrashUtils$1;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string/jumbo v2, "um_apm_harmony"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_2b

    :catchall_2b
    return-void
.end method
