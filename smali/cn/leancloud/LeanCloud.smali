###### Class cn.leancloud.LeanCloud (cn.leancloud.LeanCloud)
.class public Lcn/leancloud/LeanCloud;
.super Lcn/leancloud/core/LeanCloud;
.source "LeanCloud.java"


# static fields
.field private static context:Landroid/content/Context;

.field protected static handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Lcn/leancloud/core/LeanCloud;-><init>()V

    return-void
.end method

.method public static getContext()Landroid/content/Context;
    .registers 1

    .line 31
    sget-object v0, Lcn/leancloud/LeanCloud;->context:Landroid/content/Context;

    return-object v0
.end method

.method public static getHandler()Landroid/os/Handler;
    .registers 1

    .line 39
    sget-object v0, Lcn/leancloud/LeanCloud;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method protected static hasCustomizedServerURL(Ljava/lang/String;)Z
    .registers 2

    .line 130
    invoke-static {p0}, Lcn/leancloud/core/AppRouter;->getAppRegion(Ljava/lang/String;)Lcn/leancloud/core/LeanCloud$REGION;

    move-result-object p0

    .line 131
    sget-object v0, Lcn/leancloud/core/LeanCloud$REGION;->NorthAmerica:Lcn/leancloud/core/LeanCloud$REGION;

    if-eq v0, p0, :cond_1a

    sget-object p0, Lcn/leancloud/core/LeanCloud$REGION;->NorthAmerica:Lcn/leancloud/core/LeanCloud$REGION;

    invoke-static {}, Lcn/leancloud/LeanCloud;->getRegion()Lcn/leancloud/core/LeanCloud$REGION;

    move-result-object v0

    if-ne p0, v0, :cond_11

    goto :goto_1a

    .line 135
    :cond_11
    invoke-static {}, Lcn/leancloud/core/AppRouter;->getInstance()Lcn/leancloud/core/AppRouter;

    move-result-object p0

    invoke-virtual {p0}, Lcn/leancloud/core/AppRouter;->hasFrozenEndpoint()Z

    move-result p0

    return p0

    :cond_1a
    :goto_1a
    const/4 p0, 0x1

    return p0
.end method

.method public static initialize(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 19

    move-object/from16 v1, p0

    .line 43
    invoke-static/range {p1 .. p1}, Lcn/leancloud/LeanCloud;->hasCustomizedServerURL(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a0

    .line 47
    sget-object v0, Lcn/leancloud/LeanCloud;->handler:Landroid/os/Handler;

    if-nez v0, :cond_1b

    invoke-static {}, Lcn/leancloud/util/AndroidUtil;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_1b

    .line 48
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Please call AVOSCloud#initialize() in main thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 50
    :cond_1b
    :goto_1b
    sget-object v0, Lcn/leancloud/LeanCloud;->handler:Landroid/os/Handler;

    if-nez v0, :cond_26

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcn/leancloud/LeanCloud;->handler:Landroid/os/Handler;

    .line 54
    :cond_26
    new-instance v0, Lcn/leancloud/logging/DefaultLoggerAdapter;

    invoke-direct {v0}, Lcn/leancloud/logging/DefaultLoggerAdapter;-><init>()V

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->setLogAdapter(Lcn/leancloud/logging/InternalLoggerAdapter;)V

    .line 55
    new-instance v0, Lcn/leancloud/network/AndroidNetworkingDetector;

    invoke-direct {v0, v1}, Lcn/leancloud/network/AndroidNetworkingDetector;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->setGlobalNetworkingDetector(Lcn/leancloud/network/NetworkingDetector;)V

    .line 56
    new-instance v0, Lcn/leancloud/util/AndroidMimeTypeDetector;

    invoke-direct {v0}, Lcn/leancloud/util/AndroidMimeTypeDetector;-><init>()V

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->setMimeTypeDetector(Lcn/leancloud/utils/FileUtil$MimeTypeDetector;)V

    .line 58
    new-instance v0, Lcn/leancloud/LeanCloud$1;

    invoke-direct {v0}, Lcn/leancloud/LeanCloud$1;-><init>()V

    .line 64
    new-instance v2, Lcn/leancloud/LeanCloud$2;

    invoke-direct {v2}, Lcn/leancloud/LeanCloud$2;-><init>()V

    .line 70
    invoke-static {v0, v2}, Lcn/leancloud/callback/LCCallback;->setMainThreadChecker(Lcn/leancloud/internal/ThreadModel$MainThreadChecker;Lcn/leancloud/internal/ThreadModel$ThreadShuttle;)V

    .line 71
    const-class v0, Lcn/leancloud/LeanCloud;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v2

    const-string v0, "[LeanCloud] initialize mainThreadChecker and threadShuttle within AVCallback."

    .line 72
    invoke-virtual {v2, v0}, Lcn/leancloud/LCLogger;->i(Ljava/lang/String;)V

    .line 74
    invoke-static/range {p1 .. p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_62

    const-string v0, ""

    move-object/from16 v4, p1

    goto :goto_6a

    :cond_62
    const/16 v0, 0x8

    move-object/from16 v4, p1

    invoke-virtual {v4, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 75
    :goto_6a
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    .line 76
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    .line 77
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "Paas"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v3}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    .line 78
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "avfile"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 79
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "CommandCache"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 80
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "Analysis"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 81
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "PaasKeyValueCache"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 83
    new-instance v0, Lcn/leancloud/cache/AndroidSystemSetting;

    invoke-direct {v0, v1}, Lcn/leancloud/cache/AndroidSystemSetting;-><init>(Landroid/content/Context;)V

    move-object v7, v13

    move-object v8, v14

    move-object v10, v15

    move-object v11, v12

    move-object v5, v12

    move-object v12, v0

    .line 85
    invoke-static/range {v6 .. v12}, Lcn/leancloud/core/AppConfiguration;->configCacheSettings(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/cache/SystemSetting;)V

    .line 87
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->setApplicationPackageName(Ljava/lang/String;)V

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "docDir="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", fileDir="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", cmdDir="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", statDir="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 92
    new-instance v0, Lcn/leancloud/LeanCloud$3;

    invoke-direct {v0}, Lcn/leancloud/LeanCloud$3;-><init>()V

    const/4 v5, 0x1

    invoke-static {v5, v0}, Lcn/leancloud/core/AppConfiguration;->config(ZLcn/leancloud/core/AppConfiguration$SchedulerCreator;)V

    .line 98
    invoke-static/range {p1 .. p2}, Lcn/leancloud/core/LeanCloud;->initialize(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    :try_start_154
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v4, "cn.leancloud.im.AndroidInitializer"

    invoke-virtual {v0, v4}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v4, "init"

    new-array v6, v5, [Ljava/lang/Class;

    .line 103
    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v3

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v1, v4, v3

    const/4 v3, 0x0

    .line 104
    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v0, "succeed to call cn.leancloud.im.AndroidInitializer#init(Context)"

    .line 105
    invoke-virtual {v2, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V
    :try_end_178
    .catch Ljava/lang/ClassNotFoundException; {:try_start_154 .. :try_end_178} :catch_197
    .catch Ljava/lang/NoSuchMethodException; {:try_start_154 .. :try_end_178} :catch_191
    .catch Ljava/lang/Exception; {:try_start_154 .. :try_end_178} :catch_179

    goto :goto_19c

    :catch_179
    move-exception v0

    .line 111
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "failed to call AndroidInitializer#init(Context), cause:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    goto :goto_19c

    :catch_191
    const-string v0, "invalid AndroidInitializer, init(Context) method not found."

    .line 109
    invoke-virtual {v2, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    goto :goto_19c

    :catch_197
    const-string v0, "not found class: cn.leancloud.im.AndroidInitializer."

    .line 107
    invoke-virtual {v2, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 114
    :goto_19c
    invoke-static/range {p0 .. p0}, Lcn/leancloud/LeanCloud;->setContext(Landroid/content/Context;)V

    return-void

    .line 44
    :cond_1a0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Please call AVOSCloud#initialize(context, appid, appkey, serverURL) instead of AVOSCloud#initialize(context, appid, appkey), or call AVOSCloud#setServer(service, host) at first."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static initialize(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 118
    invoke-static {p3}, Lcn/leancloud/LeanCloud;->setServerURLs(Ljava/lang/String;)V

    .line 119
    invoke-static {p0, p1, p2}, Lcn/leancloud/LeanCloud;->initialize(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static initializeSecurely(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 123
    invoke-static {p2}, Lcn/leancloud/LeanCloud;->setServerURLs(Ljava/lang/String;)V

    .line 124
    invoke-static {p0}, Lcn/leancloud/sign/NativeSignHelper;->initialize(Landroid/content/Context;)V

    .line 125
    new-instance p2, Lcn/leancloud/sign/SecureRequestSignature;

    invoke-direct {p2}, Lcn/leancloud/sign/SecureRequestSignature;-><init>()V

    invoke-static {p2}, Lcn/leancloud/core/RequestPaddingInterceptor;->changeRequestSignature(Lcn/leancloud/core/RequestSignature;)V

    const/4 p2, 0x0

    .line 126
    invoke-static {p0, p1, p2}, Lcn/leancloud/LeanCloud;->initialize(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setContext(Landroid/content/Context;)V
    .registers 1

    .line 35
    sput-object p0, Lcn/leancloud/LeanCloud;->context:Landroid/content/Context;

    return-void
.end method

###### Class cn.leancloud.LeanCloud.AnonymousClass1 (cn.leancloud.LeanCloud$1)
.class final Lcn/leancloud/LeanCloud$1;
.super Ljava/lang/Object;
.source "LeanCloud.java"

# interfaces
.implements Lcn/leancloud/internal/ThreadModel$MainThreadChecker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LeanCloud;->initialize(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isMainThread()Z
    .registers 2

    .line 61
    invoke-static {}, Lcn/leancloud/util/AndroidUtil;->isMainThread()Z

    move-result v0

    return v0
.end method

###### Class cn.leancloud.LeanCloud.AnonymousClass2 (cn.leancloud.LeanCloud$2)
.class final Lcn/leancloud/LeanCloud$2;
.super Ljava/lang/Object;
.source "LeanCloud.java"

# interfaces
.implements Lcn/leancloud/internal/ThreadModel$ThreadShuttle;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LeanCloud;->initialize(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public launch(Ljava/lang/Runnable;)V
    .registers 3

    .line 67
    invoke-static {}, Lcn/leancloud/LeanCloud;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class cn.leancloud.LeanCloud.AnonymousClass3 (cn.leancloud.LeanCloud$3)
.class final Lcn/leancloud/LeanCloud$3;
.super Ljava/lang/Object;
.source "LeanCloud.java"

# interfaces
.implements Lcn/leancloud/core/AppConfiguration$SchedulerCreator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LeanCloud;->initialize(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Lio/reactivex/Scheduler;
    .registers 2

    .line 94
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    return-object v0
.end method
