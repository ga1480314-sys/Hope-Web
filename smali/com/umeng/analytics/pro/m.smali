###### Class com.umeng.analytics.pro.m (com.umeng.analytics.pro.m)
.class public Lcom/umeng/analytics/pro/m;
.super Ljava/lang/Object;
.source "BackgroundMonitor.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/analytics/pro/m$a;
    }
.end annotation


# static fields
.field private static a:Lcom/umeng/analytics/pro/m;


# instance fields
.field private final b:I

.field private c:Z

.field private d:Z

.field private e:Landroid/os/Handler;

.field private f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/umeng/analytics/pro/n;",
            ">;"
        }
    .end annotation
.end field

.field private g:Lcom/umeng/analytics/pro/m$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    new-instance v0, Lcom/umeng/analytics/pro/m;

    invoke-direct {v0}, Lcom/umeng/analytics/pro/m;-><init>()V

    sput-object v0, Lcom/umeng/analytics/pro/m;->a:Lcom/umeng/analytics/pro/m;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xbb8

    .line 27
    iput v0, p0, Lcom/umeng/analytics/pro/m;->b:I

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/umeng/analytics/pro/m;->c:Z

    const/4 v0, 0x1

    .line 33
    iput-boolean v0, p0, Lcom/umeng/analytics/pro/m;->d:Z

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/umeng/analytics/pro/m;->e:Landroid/os/Handler;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/umeng/analytics/pro/m;->f:Ljava/util/ArrayList;

    .line 56
    new-instance v0, Lcom/umeng/analytics/pro/m$a;

    invoke-direct {v0, p0}, Lcom/umeng/analytics/pro/m$a;-><init>(Lcom/umeng/analytics/pro/m;)V

    iput-object v0, p0, Lcom/umeng/analytics/pro/m;->g:Lcom/umeng/analytics/pro/m$a;

    return-void
.end method

.method public static a()Lcom/umeng/analytics/pro/m;
    .registers 1

    .line 65
    sget-object v0, Lcom/umeng/analytics/pro/m;->a:Lcom/umeng/analytics/pro/m;

    return-object v0
.end method

.method public static a(Landroid/content/Context;)V
    .registers 2

    .line 59
    instance-of v0, p0, Landroid/app/Application;

    if-eqz v0, :cond_b

    .line 60
    check-cast p0, Landroid/app/Application;

    sget-object v0, Lcom/umeng/analytics/pro/m;->a:Lcom/umeng/analytics/pro/m;

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_b
    return-void
.end method

.method static synthetic a(Lcom/umeng/analytics/pro/m;)Z
    .registers 1

    .line 21
    iget-boolean p0, p0, Lcom/umeng/analytics/pro/m;->c:Z

    return p0
.end method

.method static synthetic a(Lcom/umeng/analytics/pro/m;Z)Z
    .registers 2

    .line 21
    iput-boolean p1, p0, Lcom/umeng/analytics/pro/m;->c:Z

    return p1
.end method

.method static synthetic b(Lcom/umeng/analytics/pro/m;)Z
    .registers 1

    .line 21
    iget-boolean p0, p0, Lcom/umeng/analytics/pro/m;->d:Z

    return p0
.end method

.method static synthetic c(Lcom/umeng/analytics/pro/m;)Ljava/util/ArrayList;
    .registers 1

    .line 21
    iget-object p0, p0, Lcom/umeng/analytics/pro/m;->f:Ljava/util/ArrayList;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized a(Lcom/umeng/analytics/pro/n;)V
    .registers 3

    monitor-enter p0

    if-eqz p1, :cond_c

    .line 72
    :try_start_3
    iget-object v0, p0, Lcom/umeng/analytics/pro/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_9

    goto :goto_c

    :catchall_9
    move-exception p1

    monitor-exit p0

    throw p1

    .line 74
    :cond_c
    :goto_c
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized b(Lcom/umeng/analytics/pro/n;)V
    .registers 4

    monitor-enter p0

    if-eqz p1, :cond_1f

    const/4 v0, 0x0

    .line 78
    :goto_4
    :try_start_4
    iget-object v1, p0, Lcom/umeng/analytics/pro/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1f

    .line 79
    iget-object v1, p0, Lcom/umeng/analytics/pro/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_19

    .line 80
    iget-object v1, p0, Lcom/umeng/analytics/pro/m;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    :try_end_19
    .catchall {:try_start_4 .. :try_end_19} :catchall_1c

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :catchall_1c
    move-exception p1

    monitor-exit p0

    throw p1

    .line 84
    :cond_1f
    monitor-exit p0

    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 5

    const/4 p1, 0x1

    .line 107
    iput-boolean p1, p0, Lcom/umeng/analytics/pro/m;->d:Z

    .line 108
    iget-object p1, p0, Lcom/umeng/analytics/pro/m;->g:Lcom/umeng/analytics/pro/m$a;

    if-eqz p1, :cond_15

    .line 109
    iget-object v0, p0, Lcom/umeng/analytics/pro/m;->e:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 110
    iget-object p1, p0, Lcom/umeng/analytics/pro/m;->e:Landroid/os/Handler;

    iget-object v0, p0, Lcom/umeng/analytics/pro/m;->g:Lcom/umeng/analytics/pro/m$a;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_15
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    const/4 p1, 0x0

    .line 98
    iput-boolean p1, p0, Lcom/umeng/analytics/pro/m;->d:Z

    const/4 p1, 0x1

    .line 99
    iput-boolean p1, p0, Lcom/umeng/analytics/pro/m;->c:Z

    .line 100
    iget-object p1, p0, Lcom/umeng/analytics/pro/m;->g:Lcom/umeng/analytics/pro/m$a;

    if-eqz p1, :cond_f

    .line 101
    iget-object v0, p0, Lcom/umeng/analytics/pro/m;->e:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_f
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

###### Class com.umeng.analytics.pro.m.a (com.umeng.analytics.pro.m$a)
.class Lcom/umeng/analytics/pro/m$a;
.super Ljava/lang/Object;
.source "BackgroundMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/analytics/pro/m;


# direct methods
.method constructor <init>(Lcom/umeng/analytics/pro/m;)V
    .registers 2

    .line 40
    iput-object p1, p0, Lcom/umeng/analytics/pro/m$a;->a:Lcom/umeng/analytics/pro/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 44
    iget-object v0, p0, Lcom/umeng/analytics/pro/m$a;->a:Lcom/umeng/analytics/pro/m;

    invoke-static {v0}, Lcom/umeng/analytics/pro/m;->a(Lcom/umeng/analytics/pro/m;)Z

    move-result v0

    const-string v1, "MobclickRT"

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/umeng/analytics/pro/m$a;->a:Lcom/umeng/analytics/pro/m;

    invoke-static {v0}, Lcom/umeng/analytics/pro/m;->b(Lcom/umeng/analytics/pro/m;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 45
    iget-object v0, p0, Lcom/umeng/analytics/pro/m$a;->a:Lcom/umeng/analytics/pro/m;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/umeng/analytics/pro/m;->a(Lcom/umeng/analytics/pro/m;Z)Z

    const-string v0, "--->>> went background."

    .line 46
    invoke-static {v1, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    :goto_1d
    iget-object v0, p0, Lcom/umeng/analytics/pro/m$a;->a:Lcom/umeng/analytics/pro/m;

    invoke-static {v0}, Lcom/umeng/analytics/pro/m;->c(Lcom/umeng/analytics/pro/m;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_40

    .line 48
    iget-object v0, p0, Lcom/umeng/analytics/pro/m$a;->a:Lcom/umeng/analytics/pro/m;

    invoke-static {v0}, Lcom/umeng/analytics/pro/m;->c(Lcom/umeng/analytics/pro/m;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/umeng/analytics/pro/n;

    invoke-interface {v0}, Lcom/umeng/analytics/pro/n;->n()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    :cond_3b
    const-string v0, "--->>> still foreground."

    .line 51
    invoke-static {v1, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_40
    return-void
.end method
