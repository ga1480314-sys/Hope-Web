###### Class com.uyumao.sdk.UYMManager (com.uyumao.sdk.UYMManager)
.class public Lcom/uyumao/sdk/UYMManager;
.super Ljava/lang/Object;
.source "UYMManager.java"


# static fields
.field public static a:Lcom/uyumao/sdk/UYMManager;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enableYm1(Landroid/content/Context;Z)V
    .registers 2

    .line 1
    sput-boolean p1, Lcom/uyumao/d;->a:Z

    return-void
.end method

.method public static enableYm2(Landroid/content/Context;Z)V
    .registers 2

    .line 1
    sput-boolean p1, Lcom/uyumao/d;->b:Z

    return-void
.end method

.method public static enableYm3(Landroid/content/Context;Z)V
    .registers 2

    .line 1
    sput-boolean p1, Lcom/uyumao/d;->c:Z

    return-void
.end method

.method public static enableYm4(Landroid/content/Context;Z)V
    .registers 2

    .line 1
    sput-boolean p1, Lcom/uyumao/d;->d:Z

    return-void
.end method

.method public static enableYm5(Landroid/content/Context;Z)V
    .registers 2

    .line 1
    sput-boolean p1, Lcom/uyumao/d;->e:Z

    return-void
.end method

.method public static enableYm6(Landroid/content/Context;Z)V
    .registers 2

    .line 1
    sput-boolean p1, Lcom/uyumao/d;->f:Z

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/uyumao/sdk/UYMManager;
    .registers 2

    const-class v0, Lcom/uyumao/sdk/UYMManager;

    monitor-enter v0

    .line 1
    :try_start_3
    sget-object v1, Lcom/uyumao/sdk/UYMManager;->a:Lcom/uyumao/sdk/UYMManager;

    if-nez v1, :cond_e

    .line 2
    new-instance v1, Lcom/uyumao/sdk/UYMManager;

    invoke-direct {v1}, Lcom/uyumao/sdk/UYMManager;-><init>()V

    sput-object v1, Lcom/uyumao/sdk/UYMManager;->a:Lcom/uyumao/sdk/UYMManager;

    .line 4
    :cond_e
    sget-object v1, Lcom/uyumao/sdk/UYMManager;->a:Lcom/uyumao/sdk/UYMManager;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getSdkVersion()Ljava/lang/String;
    .registers 1

    const-string v0, "1.1.2"

    return-object v0
.end method

.method public static processEvent(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    const-string v0, "actionName"

    .line 1
    sget-boolean v1, Lcom/uyumao/d;->a:Z

    .line 228
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/uyumao/d;->g:Landroid/content/Context;

    .line 229
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_33

    .line 235
    :cond_11
    :try_start_11
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 236
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_33

    .line 237
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 239
    sget-object v0, Lcom/uyumao/d;->m:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_33

    .line 241
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 242
    sget-object v0, Lcom/uyumao/d$e;->a:Lcom/uyumao/d;

    .line 243
    invoke-static {p0, p1, v0, v1}, Lcom/uyumao/g;->a(Landroid/content/Context;ILcom/uyumao/g$a;Ljava/lang/Object;)V
    :try_end_33
    .catchall {:try_start_11 .. :try_end_33} :catchall_33

    :catchall_33
    :cond_33
    :goto_33
    return-void
.end method


# virtual methods
.method public declared-synchronized init(Landroid/content/Context;)V
    .registers 9

    monitor-enter p0

    if-nez p1, :cond_5

    monitor-exit p0

    return-void

    .line 1
    :cond_5
    :try_start_5
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 2
    sget-boolean v1, Lcom/uyumao/c;->a:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_10

    goto :goto_6f

    .line 5
    :cond_10
    sput-boolean v2, Lcom/uyumao/c;->a:Z

    const-string/jumbo v1, "uyumao_info"

    .line 6
    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v4, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    const-string/jumbo v6, "yyyyMMdd"

    invoke-direct {v4, v6, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 8
    new-instance v1, Ljava/lang/Thread;

    new-instance v4, Lcom/uyumao/a;

    invoke-direct {v4, v0}, Lcom/uyumao/a;-><init>(Landroid/content/Context;)V

    invoke-direct {v1, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 18
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_52

    .line 20
    :cond_42
    new-instance v1, Lcom/uyumao/b;

    invoke-direct {v1, v0}, Lcom/uyumao/b;-><init>(Landroid/content/Context;)V

    .line 45
    invoke-static {}, Lcom/uyumao/l;->a()Lcom/uyumao/l;

    move-result-object v4

    invoke-virtual {v4}, Lcom/uyumao/l;->b()Ljava/util/concurrent/ExecutorService;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_52
    .catchall {:try_start_5 .. :try_end_52} :catchall_cb

    .line 46
    :goto_52
    :try_start_52
    sget-object v1, Lcom/uyumao/c;->b:Lcom/uyumao/h;

    if-eqz v1, :cond_59

    .line 47
    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 49
    :cond_59
    new-instance v1, Lcom/uyumao/h;

    invoke-direct {v1}, Lcom/uyumao/h;-><init>()V

    sput-object v1, Lcom/uyumao/c;->b:Lcom/uyumao/h;

    .line 50
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v4, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 51
    invoke-virtual {v1, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 52
    sget-object v4, Lcom/uyumao/c;->b:Lcom/uyumao/h;

    invoke-virtual {v0, v4, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_6f
    .catchall {:try_start_52 .. :try_end_6f} :catchall_6f

    .line 53
    :catchall_6f
    :goto_6f
    :try_start_6f
    sput-object p1, Lcom/uyumao/e;->a:Landroid/content/Context;
    :try_end_71
    .catchall {:try_start_6f .. :try_end_71} :catchall_cb

    :try_start_71
    const-string p1, "com.umeng.commonsdk.UMConfigure"

    .line 54
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v0, "com.umeng.ccg.ActionInfo"

    .line 55
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_7d
    .catchall {:try_start_71 .. :try_end_7d} :catchall_95

    :try_start_7d
    const-string v1, "registerActionInfo"
    :try_end_7f
    .catchall {:try_start_7d .. :try_end_7f} :catchall_cb

    :try_start_7f
    new-array v4, v2, [Ljava/lang/Class;

    aput-object v0, v4, v3

    .line 57
    invoke-virtual {p1, v1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p1, :cond_8a

    goto :goto_8b

    :cond_8a
    move v2, v3

    :goto_8b
    if-eqz v2, :cond_95

    .line 65
    new-instance p1, Lcom/uyumao/sdk/UYMManager$a;

    invoke-direct {p1, p0}, Lcom/uyumao/sdk/UYMManager$a;-><init>(Lcom/uyumao/sdk/UYMManager;)V

    invoke-static {p1}, Lcom/umeng/commonsdk/UMConfigure;->registerActionInfo(Lcom/umeng/ccg/ActionInfo;)V
    :try_end_95
    .catchall {:try_start_7f .. :try_end_95} :catchall_95

    .line 66
    :catchall_95
    :cond_95
    :try_start_95
    sget-boolean p1, Lcom/uyumao/d;->f:Z
    :try_end_97
    .catchall {:try_start_95 .. :try_end_97} :catchall_cb

    if-nez p1, :cond_9b

    monitor-exit p0

    return-void

    .line 67
    :cond_9b
    :try_start_9b
    sget-object p1, Lcom/uyumao/e;->b:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_b4

    .line 68
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/Future;

    if-eqz p1, :cond_b4

    .line 69
    invoke-interface {p1}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-nez v0, :cond_b4

    invoke-interface {p1}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result p1

    if-nez p1, :cond_b4

    goto :goto_c9

    .line 73
    :cond_b4
    new-instance p1, Lcom/uyumao/q;

    invoke-direct {p1}, Lcom/uyumao/q;-><init>()V

    invoke-static {p1}, Lcom/uyumao/s;->a(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p1

    .line 74
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/uyumao/e;->b:Ljava/lang/ref/WeakReference;
    :try_end_c4
    .catchall {:try_start_9b .. :try_end_c4} :catchall_c5

    goto :goto_c9

    :catchall_c5
    move-exception p1

    .line 75
    :try_start_c6
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_c9
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_cb

    :goto_c9
    monitor-exit p0

    return-void

    :catchall_cb
    move-exception p1

    monitor-exit p0

    throw p1
.end method

###### Class com.uyumao.sdk.UYMManager.a (com.uyumao.sdk.UYMManager$a)
.class public Lcom/uyumao/sdk/UYMManager$a;
.super Ljava/lang/Object;
.source "UYMManager.java"

# interfaces
.implements Lcom/umeng/ccg/ActionInfo;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uyumao/sdk/UYMManager;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>(Lcom/uyumao/sdk/UYMManager;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getModule(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string p1, "anti"

    return-object p1
.end method

.method public getSupportAction(Landroid/content/Context;)[Ljava/lang/String;
    .registers 5

    const-string p1, "col_bs"

    const-string v0, "col_wifi"

    const-string v1, "col_apl"

    const-string v2, "col_lbs"

    .line 1
    filled-new-array {v1, v2, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSwitchState(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    const-string p1, "col_apl"

    .line 1
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 2
    sget-boolean p1, Lcom/uyumao/d;->f:Z

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    const-string v0, "col_lbs"

    .line 3
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1e

    .line 4
    sget-boolean v0, Lcom/uyumao/d;->a:Z

    .line 5
    sget-boolean v2, Lcom/uyumao/d;->b:Z

    if-nez v0, :cond_1d

    if-eqz v2, :cond_1e

    :cond_1d
    move p1, v1

    :cond_1e
    const-string v0, "col_bs"

    .line 6
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 7
    sget-boolean p1, Lcom/uyumao/d;->e:Z

    :cond_28
    const-string v0, "col_wifi"

    .line 8
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_39

    .line 9
    sget-boolean p2, Lcom/uyumao/d;->c:Z

    .line 10
    sget-boolean v0, Lcom/uyumao/d;->d:Z

    if-nez p2, :cond_3a

    if-eqz v0, :cond_39

    goto :goto_3a

    :cond_39
    move v1, p1

    :cond_3a
    :goto_3a
    return v1
.end method

.method public onCommand(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    const-string p2, "actionName"

    .line 1
    check-cast p3, Lorg/json/JSONObject;

    .line 2
    sget-boolean v0, Lcom/uyumao/d;->a:Z

    .line 251
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/uyumao/d;->g:Landroid/content/Context;

    if-nez p3, :cond_f

    goto :goto_2c

    .line 259
    :cond_f
    :try_start_f
    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 260
    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 261
    sget-object v0, Lcom/uyumao/d;->m:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-eqz p2, :cond_2c

    .line 263
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 264
    sget-object v0, Lcom/uyumao/d$e;->a:Lcom/uyumao/d;

    .line 265
    invoke-static {p1, p2, v0, p3}, Lcom/uyumao/g;->a(Landroid/content/Context;ILcom/uyumao/g$a;Ljava/lang/Object;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_2c

    :catchall_2c
    :cond_2c
    :goto_2c
    return-void
.end method
