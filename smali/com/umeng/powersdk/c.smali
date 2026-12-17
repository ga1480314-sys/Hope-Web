###### Class com.umeng.powersdk.c (com.umeng.powersdk.c)
.class public final Lcom/umeng/powersdk/c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/powersdk/c$a;
    }
.end annotation


# instance fields
.field a:I

.field b:I

.field c:I

.field d:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field e:Z

.field f:I

.field g:Z


# direct methods
.method private constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/umeng/powersdk/c;->a:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/umeng/powersdk/c;->b:I

    iput v1, p0, Lcom/umeng/powersdk/c;->c:I

    iput-boolean v0, p0, Lcom/umeng/powersdk/c;->e:Z

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    invoke-direct {p0}, Lcom/umeng/powersdk/c;-><init>()V

    return-void
.end method


# virtual methods
.method final a()Lorg/json/JSONObject;
    .registers 7

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "batterymanager"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/BatteryManager;

    if-eqz v1, :cond_34

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v1

    long-to-float v1, v1

    const v2, 0x461c4000    # 10000.0f

    cmpl-float v2, v1, v2

    if-gez v2, :cond_27

    const v2, -0x39e3c000    # -10000.0f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_2a

    :cond_27
    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    :cond_2a
    const-string v2, "ci"

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v3, v1

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_34
    .catchall {:try_start_5 .. :try_end_34} :catchall_34

    :catchall_34
    :cond_34
    :try_start_34
    invoke-static {}, Lcom/umeng/powersdk/PowerManager;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/powersdk/b;->a(Landroid/content/Context;)Lcom/umeng/powersdk/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/powersdk/b;->a()Lcom/umeng/powersdk/a;

    move-result-object v1

    const-string v2, "le"

    iget v3, v1, Lcom/umeng/powersdk/a;->a:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v2, "vo"

    iget v3, v1, Lcom/umeng/powersdk/a;->b:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v2, "te"

    iget v3, v1, Lcom/umeng/powersdk/a;->c:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v2, "st"

    iget v3, v1, Lcom/umeng/powersdk/a;->d:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "ch"

    iget v3, v1, Lcom/umeng/powersdk/a;->e:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v2, "ts"

    iget-wide v3, v1, Lcom/umeng/powersdk/a;->f:J

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_6e
    .catchall {:try_start_34 .. :try_end_6e} :catchall_ae

    :try_start_6e
    invoke-static {}, Lcom/efs/sdk/base/core/config/GlobalInfoManager;->getInstance()Lcom/efs/sdk/base/core/config/GlobalInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/efs/sdk/base/core/config/GlobalInfoManager;->getGlobalInfo()Lcom/efs/sdk/base/core/config/GlobalInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/efs/sdk/base/core/config/GlobalInfo;->getGlobalInfoMap()Ljava/util/Map;

    move-result-object v1

    const-string/jumbo v2, "stime"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_97

    const-string v3, "ptime"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_97
    .catchall {:try_start_6e .. :try_end_97} :catchall_97

    :catchall_97
    :cond_97
    :try_start_97
    iget-object v1, p0, Lcom/umeng/powersdk/c;->d:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_ae

    const-string v2, "c_act"

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_ae
    .catchall {:try_start_97 .. :try_end_ae} :catchall_ae

    :catchall_ae
    :cond_ae
    return-object v0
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

###### Class com.umeng.powersdk.c.a (com.umeng.powersdk.c$a)
.class final Lcom/umeng/powersdk/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/powersdk/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/umeng/powersdk/c;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/umeng/powersdk/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/umeng/powersdk/c;-><init>(B)V

    sput-object v0, Lcom/umeng/powersdk/c$a;->a:Lcom/umeng/powersdk/c;

    return-void
.end method

.method static synthetic a()Lcom/umeng/powersdk/c;
    .registers 1

    sget-object v0, Lcom/umeng/powersdk/c$a;->a:Lcom/umeng/powersdk/c;

    return-object v0
.end method
