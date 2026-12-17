###### Class com.efs.sdk.memoryinfo.d (com.efs.sdk.memoryinfo.d)
.class final Lcom/efs/sdk/memoryinfo/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/efs/sdk/memoryinfo/UMMemoryMonitorApi;


# instance fields
.field private A:Z

.field private u:Z

.field private v:Z

.field private w:Lcom/efs/sdk/memoryinfo/b;

.field private x:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private y:Z

.field private z:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 17
    iput-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->v:Z

    return-void
.end method


# virtual methods
.method public final getCurrentActivity()Ljava/lang/String;
    .registers 3

    .line 106
    iget-object v0, p0, Lcom/efs/sdk/memoryinfo/d;->x:Ljava/lang/ref/WeakReference;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    .line 110
    :cond_7
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_10

    return-object v1

    .line 114
    :cond_10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final isEnable()Z
    .registers 3

    .line 34
    iget-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->v:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 37
    :cond_6
    iget-object v0, p0, Lcom/efs/sdk/memoryinfo/d;->w:Lcom/efs/sdk/memoryinfo/b;

    if-eqz v0, :cond_10

    .line 1040
    iget-boolean v0, v0, Lcom/efs/sdk/memoryinfo/b;->b:Z

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    return v1
.end method

.method public final isForeground()Z
    .registers 2

    .line 101
    iget-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->y:Z

    return v0
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    .line 74
    iget-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->v:Z

    if-nez v0, :cond_5

    return-void

    .line 77
    :cond_5
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/efs/sdk/memoryinfo/d;->x:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .registers 3

    .line 55
    iget-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->v:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-nez p1, :cond_8

    return-void

    .line 61
    :cond_8
    iget-boolean p1, p0, Lcom/efs/sdk/memoryinfo/d;->A:Z

    if-eqz p1, :cond_10

    const/4 p1, 0x0

    .line 62
    iput-boolean p1, p0, Lcom/efs/sdk/memoryinfo/d;->A:Z

    return-void

    .line 65
    :cond_10
    iget p1, p0, Lcom/efs/sdk/memoryinfo/d;->z:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    .line 66
    iput p1, p0, Lcom/efs/sdk/memoryinfo/d;->z:I

    if-ne p1, v0, :cond_1a

    .line 68
    iput-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->y:Z

    :cond_1a
    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .registers 3

    .line 82
    iget-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->v:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-nez p1, :cond_8

    return-void

    .line 88
    :cond_8
    invoke-virtual {p1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_12

    .line 89
    iput-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->A:Z

    return-void

    .line 92
    :cond_12
    iget p1, p0, Lcom/efs/sdk/memoryinfo/d;->z:I

    sub-int/2addr p1, v0

    .line 93
    iput p1, p0, Lcom/efs/sdk/memoryinfo/d;->z:I

    if-nez p1, :cond_1c

    const/4 p1, 0x0

    .line 95
    iput-boolean p1, p0, Lcom/efs/sdk/memoryinfo/d;->y:Z

    :cond_1c
    return-void
.end method

.method public final setEnable(Z)V
    .registers 2

    .line 29
    iput-boolean p1, p0, Lcom/efs/sdk/memoryinfo/d;->v:Z

    return-void
.end method

.method public final start(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V
    .registers 5

    .line 42
    iget-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->v:Z

    if-nez v0, :cond_b

    invoke-static {}, Lcom/efs/sdk/base/integrationtesting/IntegrationTestingUtil;->isIntegrationTestingInPeriod()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 45
    :cond_b
    iget-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->u:Z

    if-eqz v0, :cond_10

    return-void

    :cond_10
    const/4 v0, 0x1

    .line 48
    iput-boolean v0, p0, Lcom/efs/sdk/memoryinfo/d;->u:Z

    .line 49
    new-instance v0, Lcom/efs/sdk/memoryinfo/b;

    invoke-direct {v0, p1, p2}, Lcom/efs/sdk/memoryinfo/b;-><init>(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V

    iput-object v0, p0, Lcom/efs/sdk/memoryinfo/d;->w:Lcom/efs/sdk/memoryinfo/b;

    const-string p1, "apm_memperf_collect_interval"

    const-string p2, "apm_memperf_collect_max_period_sec"

    const-string v1, "apm_memperf_sampling_rate"

    .line 1047
    filled-new-array {v1, p1, p2}, [Ljava/lang/String;

    move-result-object p1

    .line 1052
    iget-object p2, v0, Lcom/efs/sdk/memoryinfo/b;->a:Lcom/efs/sdk/base/EfsReporter;

    new-instance v1, Lcom/efs/sdk/memoryinfo/b$1;

    invoke-direct {v1, v0}, Lcom/efs/sdk/memoryinfo/b$1;-><init>(Lcom/efs/sdk/memoryinfo/b;)V

    invoke-virtual {p2, p1, v1}, Lcom/efs/sdk/base/EfsReporter;->getAllSdkConfig([Ljava/lang/String;Lcom/efs/sdk/base/observer/IConfigCallback;)V

    return-void
.end method

###### Class com.efs.sdk.memoryinfo.b.AnonymousClass1 (com.efs.sdk.memoryinfo.b$1)
.class final Lcom/efs/sdk/memoryinfo/b$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/efs/sdk/base/observer/IConfigCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/memoryinfo/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic c:Lcom/efs/sdk/memoryinfo/b;


# direct methods
.method constructor <init>(Lcom/efs/sdk/memoryinfo/b;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcom/efs/sdk/memoryinfo/b$1;->c:Lcom/efs/sdk/memoryinfo/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChange(Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 57
    :try_start_0
    iget-object v0, p0, Lcom/efs/sdk/memoryinfo/b$1;->c:Lcom/efs/sdk/memoryinfo/b;

    .line 1024
    iget-boolean v0, v0, Lcom/efs/sdk/memoryinfo/b;->b:Z

    if-eqz v0, :cond_7

    return-void

    :cond_7
    const-string v0, "apm_memperf_sampling_rate"

    .line 64
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_10

    return-void

    .line 69
    :cond_10
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_34

    const/16 v2, 0x64

    if-ne v0, v2, :cond_21

    :goto_1f
    move v0, v1

    goto :goto_35

    .line 2157
    :cond_21
    invoke-static {}, Lcom/efs/sdk/base/samplingwhitelist/SamplingWhiteListUtil;->isHitWL()Z

    move-result v3

    if-eqz v3, :cond_28

    goto :goto_1f

    .line 2162
    :cond_28
    new-instance v3, Ljava/util/Random;

    invoke-direct {v3}, Ljava/util/Random;-><init>()V

    .line 2163
    invoke-virtual {v3, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    if-gt v2, v0, :cond_34

    goto :goto_1f

    :cond_34
    const/4 v0, 0x0

    :goto_35
    if-nez v0, :cond_3e

    .line 69
    invoke-static {}, Lcom/efs/sdk/base/integrationtesting/IntegrationTestingUtil;->isIntegrationTestingInPeriod()Z

    move-result v0

    if-nez v0, :cond_3e

    return-void

    :cond_3e
    const-string v0, "apm_memperf_collect_interval"

    .line 72
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_47

    return-void

    :cond_47
    const-string v2, "apm_memperf_collect_max_period_sec"

    .line 76
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_50

    return-void

    .line 82
    :cond_50
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 83
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 84
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "mem-info"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 85
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 86
    new-instance v3, Lcom/efs/sdk/memoryinfo/b$1$1;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, p0, v4, v2}, Lcom/efs/sdk/memoryinfo/b$1$1;-><init>(Lcom/efs/sdk/memoryinfo/b$1;Landroid/os/Looper;Landroid/os/HandlerThread;)V

    .line 98
    new-instance v2, Lcom/efs/sdk/memoryinfo/b$1$2;

    invoke-direct {v2, p0, v3, v0, p1}, Lcom/efs/sdk/memoryinfo/b$1$2;-><init>(Lcom/efs/sdk/memoryinfo/b$1;Landroid/os/Handler;II)V

    .line 111
    invoke-virtual {v3, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 112
    iget-object p1, p0, Lcom/efs/sdk/memoryinfo/b$1;->c:Lcom/efs/sdk/memoryinfo/b;

    .line 3024
    iput-boolean v1, p1, Lcom/efs/sdk/memoryinfo/b;->b:Z
    :try_end_7f
    .catchall {:try_start_0 .. :try_end_7f} :catchall_80

    return-void

    :catchall_80
    move-exception p1

    const-string v0, "collect "

    .line 114
    invoke-static {v0, p1}, Lcom/efs/sdk/memoryinfo/f;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.efs.sdk.memoryinfo.b.AnonymousClass1.HandlerC00131 (com.efs.sdk.memoryinfo.b$1$1)
.class final Lcom/efs/sdk/memoryinfo/b$1$1;
.super Landroid/os/Handler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/efs/sdk/memoryinfo/b$1;->onChange(Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic d:Landroid/os/HandlerThread;

.field final synthetic e:Lcom/efs/sdk/memoryinfo/b$1;


# direct methods
.method constructor <init>(Lcom/efs/sdk/memoryinfo/b$1;Landroid/os/Looper;Landroid/os/HandlerThread;)V
    .registers 4

    .line 86
    iput-object p1, p0, Lcom/efs/sdk/memoryinfo/b$1$1;->e:Lcom/efs/sdk/memoryinfo/b$1;

    iput-object p3, p0, Lcom/efs/sdk/memoryinfo/b$1$1;->d:Landroid/os/HandlerThread;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 3

    .line 89
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 90
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_d

    .line 92
    :try_start_8
    iget-object p1, p0, Lcom/efs/sdk/memoryinfo/b$1$1;->d:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->quit()Z
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_d

    :catchall_d
    :cond_d
    return-void
.end method

###### Class com.efs.sdk.memoryinfo.b.AnonymousClass1.AnonymousClass2 (com.efs.sdk.memoryinfo.b$1$2)
.class final Lcom/efs/sdk/memoryinfo/b$1$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/efs/sdk/memoryinfo/b$1;->onChange(Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic e:Lcom/efs/sdk/memoryinfo/b$1;

.field final synthetic f:Landroid/os/Handler;

.field final synthetic g:I

.field final synthetic h:I


# direct methods
.method constructor <init>(Lcom/efs/sdk/memoryinfo/b$1;Landroid/os/Handler;II)V
    .registers 5

    .line 98
    iput-object p1, p0, Lcom/efs/sdk/memoryinfo/b$1$2;->e:Lcom/efs/sdk/memoryinfo/b$1;

    iput-object p2, p0, Lcom/efs/sdk/memoryinfo/b$1$2;->f:Landroid/os/Handler;

    iput p3, p0, Lcom/efs/sdk/memoryinfo/b$1$2;->g:I

    iput p4, p0, Lcom/efs/sdk/memoryinfo/b$1$2;->h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    .line 102
    :try_start_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 104
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/commonsdk/utils/UMUtils;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 105
    iget-object v0, p0, Lcom/efs/sdk/memoryinfo/b$1$2;->e:Lcom/efs/sdk/memoryinfo/b$1;

    iget-object v2, v0, Lcom/efs/sdk/memoryinfo/b$1;->c:Lcom/efs/sdk/memoryinfo/b;

    iget-object v0, p0, Lcom/efs/sdk/memoryinfo/b$1$2;->f:Landroid/os/Handler;

    iget v9, p0, Lcom/efs/sdk/memoryinfo/b$1$2;->g:I

    iget v5, p0, Lcom/efs/sdk/memoryinfo/b$1$2;->h:I

    .line 1122
    new-instance v7, Lcom/efs/sdk/memoryinfo/e;

    iget-object v1, v2, Lcom/efs/sdk/memoryinfo/b;->mContext:Landroid/content/Context;

    iget-object v3, v2, Lcom/efs/sdk/memoryinfo/b;->a:Lcom/efs/sdk/base/EfsReporter;

    invoke-direct {v7, v1, v3}, Lcom/efs/sdk/memoryinfo/e;-><init>(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V

    .line 1123
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 1124
    new-instance v10, Lcom/efs/sdk/memoryinfo/b$2;

    move-object v1, v10

    move-object v6, v0

    invoke-direct/range {v1 .. v9}, Lcom/efs/sdk/memoryinfo/b$2;-><init>(Lcom/efs/sdk/memoryinfo/b;JILandroid/os/Handler;Lcom/efs/sdk/memoryinfo/e;Ljava/lang/String;I)V

    .line 1140
    invoke-virtual {v0, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_46
    .catchall {:try_start_0 .. :try_end_46} :catchall_47

    return-void

    .line 107
    :catchall_47
    iget-object v0, p0, Lcom/efs/sdk/memoryinfo/b$1$2;->f:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

###### Class com.efs.sdk.memoryinfo.b.AnonymousClass2 (com.efs.sdk.memoryinfo.b$2)
.class final Lcom/efs/sdk/memoryinfo/b$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/memoryinfo/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic c:Lcom/efs/sdk/memoryinfo/b;

.field final synthetic f:Landroid/os/Handler;

.field final synthetic i:J

.field final synthetic j:I

.field final synthetic k:Lcom/efs/sdk/memoryinfo/e;

.field final synthetic l:Ljava/lang/String;

.field final synthetic m:I


# direct methods
.method constructor <init>(Lcom/efs/sdk/memoryinfo/b;JILandroid/os/Handler;Lcom/efs/sdk/memoryinfo/e;Ljava/lang/String;I)V
    .registers 9

    .line 124
    iput-object p1, p0, Lcom/efs/sdk/memoryinfo/b$2;->c:Lcom/efs/sdk/memoryinfo/b;

    iput-wide p2, p0, Lcom/efs/sdk/memoryinfo/b$2;->i:J

    iput p4, p0, Lcom/efs/sdk/memoryinfo/b$2;->j:I

    iput-object p5, p0, Lcom/efs/sdk/memoryinfo/b$2;->f:Landroid/os/Handler;

    iput-object p6, p0, Lcom/efs/sdk/memoryinfo/b$2;->k:Lcom/efs/sdk/memoryinfo/e;

    iput-object p7, p0, Lcom/efs/sdk/memoryinfo/b$2;->l:Ljava/lang/String;

    iput p8, p0, Lcom/efs/sdk/memoryinfo/b$2;->m:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 127
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 128
    iget-wide v2, p0, Lcom/efs/sdk/memoryinfo/b$2;->i:J

    sub-long/2addr v0, v2

    iget v2, p0, Lcom/efs/sdk/memoryinfo/b$2;->j:I

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_17

    .line 129
    iget-object v0, p0, Lcom/efs/sdk/memoryinfo/b$2;->f:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void

    .line 133
    :cond_17
    :try_start_17
    iget-object v0, p0, Lcom/efs/sdk/memoryinfo/b$2;->c:Lcom/efs/sdk/memoryinfo/b;

    iget-object v1, p0, Lcom/efs/sdk/memoryinfo/b$2;->k:Lcom/efs/sdk/memoryinfo/e;

    iget-object v2, p0, Lcom/efs/sdk/memoryinfo/b$2;->l:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/efs/sdk/memoryinfo/b;->a(Lcom/efs/sdk/memoryinfo/b;Lcom/efs/sdk/memoryinfo/e;Ljava/lang/String;)V
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_21

    goto :goto_27

    :catchall_21
    move-exception v0

    const-string v1, "collect "

    .line 135
    invoke-static {v1, v0}, Lcom/efs/sdk/memoryinfo/f;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 137
    :goto_27
    iget-object v0, p0, Lcom/efs/sdk/memoryinfo/b$2;->f:Landroid/os/Handler;

    iget v1, p0, Lcom/efs/sdk/memoryinfo/b$2;->m:I

    mul-int/lit16 v1, v1, 0x3e8

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
