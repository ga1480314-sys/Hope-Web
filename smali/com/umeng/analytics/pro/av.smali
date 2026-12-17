###### Class com.umeng.analytics.pro.av (com.umeng.analytics.pro.av)
.class public Lcom/umeng/analytics/pro/av;
.super Ljava/lang/Object;
.source "OpenDeviceId.java"


# static fields
.field private static a:Lcom/umeng/analytics/pro/au; = null

.field private static b:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized a(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-class v0, Lcom/umeng/analytics/pro/av;

    monitor-enter v0

    :try_start_3
    const-string v1, "MobclickRT"

    const-string v2, "--->>>*** real call OpenDeviceId.getOaid()"

    .line 18
    invoke-static {v1, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_2e

    .line 23
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_26

    .line 27
    invoke-static {p0}, Lcom/umeng/analytics/pro/av;->b(Landroid/content/Context;)V

    .line 29
    sget-object v1, Lcom/umeng/analytics/pro/av;->a:Lcom/umeng/analytics/pro/au;
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_36

    if-eqz v1, :cond_23

    .line 32
    :try_start_1d
    invoke-interface {v1, p0}, Lcom/umeng/analytics/pro/au;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_21} :catch_23
    .catchall {:try_start_1d .. :try_end_21} :catchall_36

    monitor-exit v0

    return-object p0

    .line 38
    :catch_23
    :cond_23
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 24
    :cond_26
    :try_start_26
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot be called from the main thread"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 20
    :cond_2e
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v1, "Context is null"

    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_36
    .catchall {:try_start_26 .. :try_end_36} :catchall_36

    :catchall_36
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static b(Landroid/content/Context;)V
    .registers 3

    .line 42
    sget-object v0, Lcom/umeng/analytics/pro/av;->a:Lcom/umeng/analytics/pro/au;

    if-nez v0, :cond_21

    sget-boolean v0, Lcom/umeng/analytics/pro/av;->b:Z

    if-nez v0, :cond_21

    .line 43
    const-class v0, Lcom/umeng/analytics/pro/av;

    monitor-enter v0

    .line 44
    :try_start_b
    sget-object v1, Lcom/umeng/analytics/pro/av;->a:Lcom/umeng/analytics/pro/au;

    if-nez v1, :cond_1c

    sget-boolean v1, Lcom/umeng/analytics/pro/av;->b:Z

    if-nez v1, :cond_1c

    .line 45
    invoke-static {p0}, Lcom/umeng/analytics/pro/ax;->a(Landroid/content/Context;)Lcom/umeng/analytics/pro/au;

    move-result-object p0

    sput-object p0, Lcom/umeng/analytics/pro/av;->a:Lcom/umeng/analytics/pro/au;

    const/4 p0, 0x1

    .line 46
    sput-boolean p0, Lcom/umeng/analytics/pro/av;->b:Z

    .line 48
    :cond_1c
    monitor-exit v0

    goto :goto_21

    :catchall_1e
    move-exception p0

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_b .. :try_end_20} :catchall_1e

    throw p0

    :cond_21
    :goto_21
    return-void
.end method
