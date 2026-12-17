###### Class com.umeng.analytics.pro.aw (com.umeng.analytics.pro.aw)
.class public Lcom/umeng/analytics/pro/aw;
.super Ljava/lang/Object;
.source "CoolpadDeviceIdSupplier.java"

# interfaces
.implements Lcom/umeng/analytics/pro/au;


# static fields
.field private static final a:Ljava/lang/String; = "Coolpad"

.field private static final b:Ljava/lang/String; = "com.coolpad.deviceidsupport"

.field private static final c:Ljava/lang/String; = "com.coolpad.deviceidsupport.DeviceIdService"

.field private static d:Lcom/umeng/analytics/pro/a;


# instance fields
.field private e:Ljava/lang/String;

.field private f:Ljava/util/concurrent/CountDownLatch;

.field private g:Landroid/content/Context;

.field private final h:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 26
    iput-object v0, p0, Lcom/umeng/analytics/pro/aw;->e:Ljava/lang/String;

    .line 75
    new-instance v0, Lcom/umeng/analytics/pro/aw$1;

    invoke-direct {v0, p0}, Lcom/umeng/analytics/pro/aw$1;-><init>(Lcom/umeng/analytics/pro/aw;)V

    iput-object v0, p0, Lcom/umeng/analytics/pro/aw;->h:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic a(Lcom/umeng/analytics/pro/aw;)Landroid/content/Context;
    .registers 1

    .line 19
    iget-object p0, p0, Lcom/umeng/analytics/pro/aw;->g:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic a()Lcom/umeng/analytics/pro/a;
    .registers 1

    .line 19
    sget-object v0, Lcom/umeng/analytics/pro/aw;->d:Lcom/umeng/analytics/pro/a;

    return-object v0
.end method

.method static synthetic a(Lcom/umeng/analytics/pro/a;)Lcom/umeng/analytics/pro/a;
    .registers 1

    .line 19
    sput-object p0, Lcom/umeng/analytics/pro/aw;->d:Lcom/umeng/analytics/pro/a;

    return-object p0
.end method

.method static synthetic a(Lcom/umeng/analytics/pro/aw;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 19
    iput-object p1, p0, Lcom/umeng/analytics/pro/aw;->e:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic b(Lcom/umeng/analytics/pro/aw;)Ljava/lang/String;
    .registers 1

    .line 19
    iget-object p0, p0, Lcom/umeng/analytics/pro/aw;->e:Ljava/lang/String;

    return-object p0
.end method

.method private b(Landroid/content/Context;)V
    .registers 7

    const-string v0, "Coolpad"

    .line 53
    :try_start_2
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 54
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.coolpad.deviceidsupport"

    const-string v4, "com.coolpad.deviceidsupport.DeviceIdService"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 56
    iget-object v2, p0, Lcom/umeng/analytics/pro/aw;->h:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {p1, v1, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p1

    if-nez p1, :cond_3e

    const-string p1, "bindService return false"

    .line 57
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catchall {:try_start_2 .. :try_end_21} :catchall_22

    goto :goto_3e

    :catchall_22
    move-exception p1

    .line 61
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bindService failed. e="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    iget-object p1, p0, Lcom/umeng/analytics/pro/aw;->f:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_3e
    :goto_3e
    return-void
.end method

.method static synthetic c(Lcom/umeng/analytics/pro/aw;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 19
    iget-object p0, p0, Lcom/umeng/analytics/pro/aw;->f:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method private c(Landroid/content/Context;)V
    .registers 5

    const-string v0, "Coolpad"

    :try_start_2
    const-string v1, "call unbindService."

    .line 68
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    iget-object v1, p0, Lcom/umeng/analytics/pro/aw;->h:Landroid/content/ServiceConnection;

    invoke-virtual {p1, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_d

    goto :goto_25

    :catchall_d
    move-exception p1

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "unbindService failed. e="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_25
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)Ljava/lang/String;
    .registers 9

    const-string v0, "Coolpad"

    const-string v1, "getOAID interrupted. e="

    const/4 v2, 0x0

    if-nez p1, :cond_8

    return-object v2

    .line 35
    :cond_8
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/analytics/pro/aw;->g:Landroid/content/Context;

    .line 36
    new-instance v3, Ljava/util/concurrent/CountDownLatch;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v3, p0, Lcom/umeng/analytics/pro/aw;->f:Ljava/util/concurrent/CountDownLatch;

    .line 38
    :try_start_16
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/aw;->b(Landroid/content/Context;)V

    .line 39
    iget-object v3, p0, Lcom/umeng/analytics/pro/aw;->f:Ljava/util/concurrent/CountDownLatch;

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x1f4

    invoke-virtual {v3, v5, v6, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3

    if-nez v3, :cond_2a

    const-string v3, "getOAID time-out"

    .line 40
    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    :cond_2a
    iget-object v0, p0, Lcom/umeng/analytics/pro/aw;->e:Ljava/lang/String;
    :try_end_2c
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_2c} :catch_32
    .catchall {:try_start_16 .. :try_end_2c} :catchall_30

    .line 46
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/aw;->c(Landroid/content/Context;)V

    return-object v0

    :catchall_30
    move-exception v0

    goto :goto_4b

    :catch_32
    move-exception v3

    .line 44
    :try_start_33
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_47
    .catchall {:try_start_33 .. :try_end_47} :catchall_30

    .line 46
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/aw;->c(Landroid/content/Context;)V

    return-object v2

    :goto_4b
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/aw;->c(Landroid/content/Context;)V

    .line 47
    throw v0
.end method

###### Class com.umeng.analytics.pro.aw.AnonymousClass1 (com.umeng.analytics.pro.aw$1)
.class Lcom/umeng/analytics/pro/aw$1;
.super Ljava/lang/Object;
.source "CoolpadDeviceIdSupplier.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/aw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/analytics/pro/aw;


# direct methods
.method constructor <init>(Lcom/umeng/analytics/pro/aw;)V
    .registers 2

    .line 75
    iput-object p1, p0, Lcom/umeng/analytics/pro/aw$1;->a:Lcom/umeng/analytics/pro/aw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6

    const-string p1, "Coolpad"

    const-string v0, "onServiceConnected: oaid = "

    .line 79
    :try_start_4
    invoke-static {p2}, Lcom/umeng/analytics/pro/a$b;->a(Landroid/os/IBinder;)Lcom/umeng/analytics/pro/a;

    move-result-object p2

    invoke-static {p2}, Lcom/umeng/analytics/pro/aw;->a(Lcom/umeng/analytics/pro/a;)Lcom/umeng/analytics/pro/a;

    .line 80
    iget-object p2, p0, Lcom/umeng/analytics/pro/aw$1;->a:Lcom/umeng/analytics/pro/aw;

    invoke-static {}, Lcom/umeng/analytics/pro/aw;->a()Lcom/umeng/analytics/pro/a;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/analytics/pro/aw$1;->a:Lcom/umeng/analytics/pro/aw;

    invoke-static {v2}, Lcom/umeng/analytics/pro/aw;->a(Lcom/umeng/analytics/pro/aw;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/umeng/analytics/pro/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/umeng/analytics/pro/aw;->a(Lcom/umeng/analytics/pro/aw;Ljava/lang/String;)Ljava/lang/String;

    .line 81
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/umeng/analytics/pro/aw$1;->a:Lcom/umeng/analytics/pro/aw;

    invoke-static {v0}, Lcom/umeng/analytics/pro/aw;->b(Lcom/umeng/analytics/pro/aw;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_38} :catch_3b
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_38} :catch_39

    goto :goto_52

    :catch_39
    move-exception p2

    goto :goto_3c

    :catch_3b
    move-exception p2

    .line 83
    :goto_3c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onServiceConnected failed e="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    :goto_52
    iget-object p1, p0, Lcom/umeng/analytics/pro/aw$1;->a:Lcom/umeng/analytics/pro/aw;

    invoke-static {p1}, Lcom/umeng/analytics/pro/aw;->c(Lcom/umeng/analytics/pro/aw;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    const-string p1, "Coolpad"

    const-string v0, "onServiceDisconnected"

    .line 90
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 91
    invoke-static {p1}, Lcom/umeng/analytics/pro/aw;->a(Lcom/umeng/analytics/pro/a;)Lcom/umeng/analytics/pro/a;

    return-void
.end method
