###### Class com.umeng.powersdk.PowerManager (com.umeng.powersdk.PowerManager)
.class public Lcom/umeng/powersdk/PowerManager;
.super Ljava/lang/Object;


# static fields
.field public static final TAG:Ljava/lang/String; = "PowerManager"

.field private static a:Landroid/content/Context; = null

.field private static b:Z = false

.field private static c:Lcom/efs/sdk/base/EfsReporter; = null

.field private static d:Lcom/umeng/powersdk/PowerConfigManager; = null

.field public static isDebug:Z = true


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .registers 1

    sget-object v0, Lcom/umeng/powersdk/PowerManager;->a:Landroid/content/Context;

    return-object v0
.end method

.method public static getPowerConfigManager()Lcom/umeng/powersdk/PowerConfigManager;
    .registers 1

    sget-object v0, Lcom/umeng/powersdk/PowerManager;->d:Lcom/umeng/powersdk/PowerConfigManager;

    return-object v0
.end method

.method public static getReporter()Lcom/efs/sdk/base/EfsReporter;
    .registers 1

    sget-object v0, Lcom/umeng/powersdk/PowerManager;->c:Lcom/efs/sdk/base/EfsReporter;

    return-object v0
.end method

.method public static init(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V
    .registers 4

    const-string v0, "PowerManager"

    if-eqz p0, :cond_6

    if-nez p1, :cond_10

    :cond_6
    :try_start_6
    sget-boolean v1, Lcom/umeng/powersdk/PowerManager;->isDebug:Z

    if-eqz v1, :cond_10

    const-string p0, "init power manager error! parameter is null!"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_10
    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->isInit()Z

    move-result v1

    if-eqz v1, :cond_20

    sget-boolean p0, Lcom/umeng/powersdk/PowerManager;->isDebug:Z

    if-eqz p0, :cond_1f

    const-string p0, "invalid init \uff01"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    return-void

    :cond_20
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/umeng/powersdk/PowerManager;->a:Landroid/content/Context;

    sput-object p1, Lcom/umeng/powersdk/PowerManager;->c:Lcom/efs/sdk/base/EfsReporter;

    new-instance v0, Lcom/umeng/powersdk/PowerConfigManager;

    invoke-direct {v0, p0, p1}, Lcom/umeng/powersdk/PowerConfigManager;-><init>(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V

    sput-object v0, Lcom/umeng/powersdk/PowerManager;->d:Lcom/umeng/powersdk/PowerConfigManager;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/umeng/powersdk/PowerManager;->b:Z

    invoke-static {}, Lcom/umeng/powersdk/c$a;->a()Lcom/umeng/powersdk/c;

    move-result-object p0
    :try_end_36
    .catchall {:try_start_6 .. :try_end_36} :catchall_82

    :try_start_36
    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getPowerConfigManager()Lcom/umeng/powersdk/PowerConfigManager;

    move-result-object p1

    if-eqz p1, :cond_81

    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getPowerConfigManager()Lcom/umeng/powersdk/PowerConfigManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/umeng/powersdk/PowerConfigManager;->enableTracer()Z

    move-result p1

    if-eqz p1, :cond_81

    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "efs_power"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    if-eqz p1, :cond_66

    const-string v0, "apm_powerperf_collect_interval"

    const/4 v1, 0x5

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/umeng/powersdk/c;->b:I

    const-string v0, "apm_powerperf_collect_max_period_sec"

    const/16 v1, 0x64

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/umeng/powersdk/c;->c:I

    :cond_66
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "power-info"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Lcom/umeng/powersdk/c$1;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/umeng/powersdk/c$1;-><init>(Lcom/umeng/powersdk/c;Landroid/os/Looper;Landroid/os/HandlerThread;)V

    new-instance p1, Lcom/umeng/powersdk/c$2;

    invoke-direct {p1, p0, v0}, Lcom/umeng/powersdk/c$2;-><init>(Lcom/umeng/powersdk/c;Landroid/os/Handler;)V

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_81
    .catchall {:try_start_36 .. :try_end_81} :catchall_81

    :catchall_81
    :cond_81
    return-void

    :catchall_82
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static isInit()Z
    .registers 1

    sget-boolean v0, Lcom/umeng/powersdk/PowerManager;->b:Z

    return v0
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    invoke-static {}, Lcom/umeng/powersdk/c$a;->a()Lcom/umeng/powersdk/c;

    move-result-object v0

    :try_start_4
    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getPowerConfigManager()Lcom/umeng/powersdk/PowerConfigManager;

    move-result-object v1

    if-eqz v1, :cond_1c

    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getPowerConfigManager()Lcom/umeng/powersdk/PowerConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/powersdk/PowerConfigManager;->enableTracer()Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_1c

    :cond_15
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, v0, Lcom/umeng/powersdk/c;->d:Ljava/lang/ref/WeakReference;
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_1c

    :catchall_1c
    :cond_1c
    :goto_1c
    return-void
.end method

.method public static onActivityStarted(Landroid/app/Activity;)V
    .registers 3

    invoke-static {}, Lcom/umeng/powersdk/c$a;->a()Lcom/umeng/powersdk/c;

    move-result-object v0

    :try_start_4
    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getPowerConfigManager()Lcom/umeng/powersdk/PowerConfigManager;

    move-result-object v1

    if-eqz v1, :cond_2a

    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getPowerConfigManager()Lcom/umeng/powersdk/PowerConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/powersdk/PowerConfigManager;->enableTracer()Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_2a

    :cond_15
    if-nez p0, :cond_18

    return-void

    :cond_18
    iget-boolean p0, v0, Lcom/umeng/powersdk/c;->g:Z

    if-eqz p0, :cond_20

    const/4 p0, 0x0

    iput-boolean p0, v0, Lcom/umeng/powersdk/c;->g:Z

    return-void

    :cond_20
    iget p0, v0, Lcom/umeng/powersdk/c;->f:I

    const/4 v1, 0x1

    add-int/2addr p0, v1

    iput p0, v0, Lcom/umeng/powersdk/c;->f:I

    if-ne p0, v1, :cond_2a

    iput-boolean v1, v0, Lcom/umeng/powersdk/c;->e:Z
    :try_end_2a
    .catchall {:try_start_4 .. :try_end_2a} :catchall_2a

    :catchall_2a
    :cond_2a
    :goto_2a
    return-void
.end method

.method public static onActivityStopped(Landroid/app/Activity;)V
    .registers 3

    invoke-static {}, Lcom/umeng/powersdk/c$a;->a()Lcom/umeng/powersdk/c;

    move-result-object v0

    :try_start_4
    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getPowerConfigManager()Lcom/umeng/powersdk/PowerConfigManager;

    move-result-object v1

    if-eqz v1, :cond_2c

    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getPowerConfigManager()Lcom/umeng/powersdk/PowerConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/powersdk/PowerConfigManager;->enableTracer()Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_2c

    :cond_15
    if-nez p0, :cond_18

    return-void

    :cond_18
    invoke-virtual {p0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result p0

    const/4 v1, 0x1

    if-eqz p0, :cond_22

    iput-boolean v1, v0, Lcom/umeng/powersdk/c;->g:Z

    return-void

    :cond_22
    iget p0, v0, Lcom/umeng/powersdk/c;->f:I

    sub-int/2addr p0, v1

    iput p0, v0, Lcom/umeng/powersdk/c;->f:I

    if-nez p0, :cond_2c

    const/4 p0, 0x0

    iput-boolean p0, v0, Lcom/umeng/powersdk/c;->e:Z
    :try_end_2c
    .catchall {:try_start_4 .. :try_end_2c} :catchall_2c

    :catchall_2c
    :cond_2c
    :goto_2c
    return-void
.end method

###### Class com.umeng.powersdk.c.AnonymousClass1 (com.umeng.powersdk.c$1)
.class final Lcom/umeng/powersdk/c$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/powersdk/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/os/HandlerThread;

.field final synthetic b:Lcom/umeng/powersdk/c;


# direct methods
.method constructor <init>(Lcom/umeng/powersdk/c;Landroid/os/Looper;Landroid/os/HandlerThread;)V
    .registers 4

    iput-object p1, p0, Lcom/umeng/powersdk/c$1;->b:Lcom/umeng/powersdk/c;

    iput-object p3, p0, Lcom/umeng/powersdk/c$1;->a:Landroid/os/HandlerThread;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget p1, p1, Landroid/os/Message;->what:I

    iget-object v0, p0, Lcom/umeng/powersdk/c$1;->b:Lcom/umeng/powersdk/c;

    iget v0, v0, Lcom/umeng/powersdk/c;->a:I

    if-ne p1, v0, :cond_10

    :try_start_b
    iget-object p1, p0, Lcom/umeng/powersdk/c$1;->a:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->quit()Z
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_10

    :catchall_10
    :cond_10
    return-void
.end method

###### Class com.umeng.powersdk.c.AnonymousClass2 (com.umeng.powersdk.c$2)
.class final Lcom/umeng/powersdk/c$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/powersdk/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/os/Handler;

.field final synthetic b:Lcom/umeng/powersdk/c;


# direct methods
.method constructor <init>(Lcom/umeng/powersdk/c;Landroid/os/Handler;)V
    .registers 3

    iput-object p1, p0, Lcom/umeng/powersdk/c$2;->b:Lcom/umeng/powersdk/c;

    iput-object p2, p0, Lcom/umeng/powersdk/c$2;->a:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    :try_start_0
    iget-object v1, p0, Lcom/umeng/powersdk/c$2;->b:Lcom/umeng/powersdk/c;

    iget-object v7, p0, Lcom/umeng/powersdk/c$2;->a:Landroid/os/Handler;

    iget v6, v1, Lcom/umeng/powersdk/c;->b:I

    iget-object v0, p0, Lcom/umeng/powersdk/c$2;->b:Lcom/umeng/powersdk/c;

    iget v4, v0, Lcom/umeng/powersdk/c;->c:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    new-instance v8, Lcom/umeng/powersdk/c$3;

    move-object v0, v8

    move-object v5, v7

    invoke-direct/range {v0 .. v6}, Lcom/umeng/powersdk/c$3;-><init>(Lcom/umeng/powersdk/c;JILandroid/os/Handler;I)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return-void

    :catchall_19
    iget-object v0, p0, Lcom/umeng/powersdk/c$2;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/umeng/powersdk/c$2;->b:Lcom/umeng/powersdk/c;

    iget v1, v1, Lcom/umeng/powersdk/c;->a:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

###### Class com.umeng.powersdk.c.AnonymousClass3 (com.umeng.powersdk.c$3)
.class final Lcom/umeng/powersdk/c$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/powersdk/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:I

.field final synthetic c:Landroid/os/Handler;

.field final synthetic d:I

.field final synthetic e:Lcom/umeng/powersdk/c;


# direct methods
.method constructor <init>(Lcom/umeng/powersdk/c;JILandroid/os/Handler;I)V
    .registers 7

    iput-object p1, p0, Lcom/umeng/powersdk/c$3;->e:Lcom/umeng/powersdk/c;

    iput-wide p2, p0, Lcom/umeng/powersdk/c$3;->a:J

    iput p4, p0, Lcom/umeng/powersdk/c$3;->b:I

    iput-object p5, p0, Lcom/umeng/powersdk/c$3;->c:Landroid/os/Handler;

    iput p6, p0, Lcom/umeng/powersdk/c$3;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/umeng/powersdk/c$3;->e:Lcom/umeng/powersdk/c;

    iget-boolean v0, v0, Lcom/umeng/powersdk/c;->e:Z

    if-eqz v0, :cond_3b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/umeng/powersdk/c$3;->a:J

    sub-long/2addr v0, v2

    iget v2, p0, Lcom/umeng/powersdk/c$3;->b:I

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_20

    iget-object v0, p0, Lcom/umeng/powersdk/c$3;->c:Landroid/os/Handler;

    iget-object v1, p0, Lcom/umeng/powersdk/c$3;->e:Lcom/umeng/powersdk/c;

    iget v1, v1, Lcom/umeng/powersdk/c;->a:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void

    :cond_20
    :try_start_20
    new-instance v0, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;

    const-string v1, "powerperf"

    invoke-direct {v0, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;-><init>(Ljava/lang/String;)V

    const-string v1, "power"

    iget-object v2, p0, Lcom/umeng/powersdk/c$3;->e:Lcom/umeng/powersdk/c;

    invoke-virtual {v2}, Lcom/umeng/powersdk/c;->a()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object v1

    if-eqz v1, :cond_3b

    invoke-virtual {v1, v0}, Lcom/efs/sdk/base/EfsReporter;->send(Lcom/efs/sdk/base/protocol/ILogProtocol;)V
    :try_end_3b
    .catchall {:try_start_20 .. :try_end_3b} :catchall_3b

    :catchall_3b
    :cond_3b
    iget-object v0, p0, Lcom/umeng/powersdk/c$3;->c:Landroid/os/Handler;

    iget v1, p0, Lcom/umeng/powersdk/c$3;->d:I

    mul-int/lit16 v1, v1, 0x3e8

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
