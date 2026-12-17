###### Class com.efs.sdk.launch.LaunchManager (com.efs.sdk.launch.LaunchManager)
.class public Lcom/efs/sdk/launch/LaunchManager;
.super Ljava/lang/Object;


# static fields
.field public static final APP_ATTACH_BASE_CONTEXT:Ljava/lang/String; = "app_attachBaseContext"

.field public static final APP_CONSTRUCT:Ljava/lang/String; = "app_<init>"

.field public static final APP_ON_CREATE:Ljava/lang/String; = "app_onCreate"

.field public static final PAGE_ON_CREATE:Ljava/lang/String; = "page_onCreate"

.field public static final PAGE_ON_RESUME:Ljava/lang/String; = "page_onResume"

.field public static final PAGE_ON_RE_START:Ljava/lang/String; = "page_onReStart"

.field public static final PAGE_ON_START:Ljava/lang/String; = "page_onStart"

.field public static final PAGE_ON_STOP:Ljava/lang/String; = "page_onStop"

.field public static final PAGE_ON_WINDOW:Ljava/lang/String; = "page_on_window"

.field private static a:Lcom/efs/sdk/launch/LaunchConfigManager; = null

.field private static b:Landroid/content/Context; = null

.field private static c:Lcom/efs/sdk/base/EfsReporter; = null

.field private static d:Z = false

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

.method static synthetic a(Lcom/efs/sdk/launch/LaunchConfigManager;)Lcom/efs/sdk/launch/LaunchConfigManager;
    .registers 1

    sput-object p0, Lcom/efs/sdk/launch/LaunchManager;->a:Lcom/efs/sdk/launch/LaunchConfigManager;

    return-object p0
.end method

.method static synthetic a()Z
    .registers 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->d:Z

    return v0
.end method

.method public static getLaunchConfigManager()Lcom/efs/sdk/launch/LaunchConfigManager;
    .registers 1

    sget-object v0, Lcom/efs/sdk/launch/LaunchManager;->a:Lcom/efs/sdk/launch/LaunchConfigManager;

    return-object v0
.end method

.method public static getReporter()Lcom/efs/sdk/base/EfsReporter;
    .registers 1

    sget-object v0, Lcom/efs/sdk/launch/LaunchManager;->c:Lcom/efs/sdk/base/EfsReporter;

    return-object v0
.end method

.method public static init(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V
    .registers 5

    const-string v0, "LaunchManager"

    if-eqz p0, :cond_6

    if-nez p1, :cond_10

    :cond_6
    :try_start_6
    sget-boolean v1, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v1, :cond_10

    const-string p0, "init launch manager error! parameter is null!"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_10
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/efs/sdk/launch/c;->e(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_24

    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_23

    const-string p0, "Non main process !"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_23
    return-void

    :cond_24
    invoke-static {}, Lcom/efs/sdk/launch/LaunchManager;->isInit()Z

    move-result v2

    if-eqz v2, :cond_34

    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_33

    const-string p0, "invalid init \uff01"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_33
    return-void

    :cond_34
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/efs/sdk/launch/LaunchManager;->b:Landroid/content/Context;

    sput-object p1, Lcom/efs/sdk/launch/LaunchManager;->c:Lcom/efs/sdk/base/EfsReporter;

    new-instance p0, Lcom/efs/sdk/launch/LaunchManager$1;

    invoke-direct {p0, v1, p1}, Lcom/efs/sdk/launch/LaunchManager$1;-><init>(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V

    invoke-static {p0}, Lcom/efs/sdk/launch/a;->a(Ljava/lang/Runnable;)V
    :try_end_44
    .catchall {:try_start_6 .. :try_end_44} :catchall_45

    return-void

    :catchall_45
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static isInit()Z
    .registers 1

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->d:Z

    return v0
.end method

.method public static onTraceApp(Landroid/app/Application;Ljava/lang/String;Z)V
    .registers 5

    const-string v0, "LaunchManager"

    if-eqz p0, :cond_2b

    :try_start_4
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_b

    goto :goto_2b

    :cond_b
    const-string p0, "app_attachBaseContext"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_27

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq p0, v1, :cond_27

    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_26

    const-string p0, "Non main thread \uff01"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_26
    return-void

    :cond_27
    invoke-static {p1, p2}, Lcom/efs/sdk/launch/b;->a(Ljava/lang/String;Z)V

    return-void

    :cond_2b
    :goto_2b
    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_34

    const-string p0, "--->>> onTrace parameter is Illegal !"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_34
    .catchall {:try_start_4 .. :try_end_34} :catchall_35

    :cond_34
    return-void

    :catchall_35
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static onTraceBegin(Landroid/content/Context;Ljava/lang/String;J)V
    .registers 6

    const-string v0, "LaunchManager"

    if-eqz p0, :cond_38

    :try_start_4
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_38

    :cond_b
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq p0, v1, :cond_22

    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_21

    const-string p0, "Non main thread \uff01"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_21
    return-void

    :cond_22
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0xa

    if-le p0, v1, :cond_34

    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_33

    const-string p0, "--->>> method name over length !"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_33
    return-void

    :cond_34
    invoke-static {p1, p2, p3}, Lcom/efs/sdk/launch/b;->a(Ljava/lang/String;J)V

    return-void

    :cond_38
    :goto_38
    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_41

    const-string p0, "--->>> onTraceBegin parameter is Illegal !"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_41
    .catchall {:try_start_4 .. :try_end_41} :catchall_42

    :cond_41
    return-void

    :catchall_42
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static onTraceEnd(Landroid/content/Context;Ljava/lang/String;J)V
    .registers 6

    const-string v0, "LaunchManager"

    if-eqz p0, :cond_38

    :try_start_4
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_38

    :cond_b
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq p0, v1, :cond_22

    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_21

    const-string p0, "Non main thread \uff01"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_21
    return-void

    :cond_22
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0xa

    if-le p0, v1, :cond_34

    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_33

    const-string p0, "--->>> method name over length !"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_33
    return-void

    :cond_34
    invoke-static {p1, p2, p3}, Lcom/efs/sdk/launch/b;->b(Ljava/lang/String;J)V

    return-void

    :cond_38
    :goto_38
    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_41

    const-string p0, "--->>> onTraceBegin parameter is Illegal !"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_41
    .catchall {:try_start_4 .. :try_end_41} :catchall_42

    :cond_41
    return-void

    :catchall_42
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static onTracePage(Landroid/app/Activity;Ljava/lang/String;Z)V
    .registers 6

    const-string v0, "LaunchManager"

    if-eqz p0, :cond_26

    :try_start_4
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_26

    :cond_b
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_22

    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_21

    const-string p0, "Non main thread \uff01"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_21
    return-void

    :cond_22
    invoke-static {p0, p1, p2}, Lcom/efs/sdk/launch/b;->a(Landroid/app/Activity;Ljava/lang/String;Z)V

    return-void

    :cond_26
    :goto_26
    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_2f

    const-string p0, "--->>> onTrace parameter is Illegal !"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2f
    .catchall {:try_start_4 .. :try_end_2f} :catchall_30

    :cond_2f
    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static sendLaunchCache(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_13

    if-eqz p1, :cond_13

    :try_start_4
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_13

    :cond_b
    invoke-static {p0, p1}, Lcom/efs/sdk/launch/b;->a(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_f

    return-void

    :catchall_f
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_13
    :goto_13
    return-void
.end method

###### Class com.efs.sdk.launch.LaunchManager.AnonymousClass1 (com.efs.sdk.launch.LaunchManager$1)
.class final Lcom/efs/sdk/launch/LaunchManager$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/efs/sdk/launch/LaunchManager;->init(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/efs/sdk/base/EfsReporter;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V
    .registers 3

    iput-object p1, p0, Lcom/efs/sdk/launch/LaunchManager$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/efs/sdk/launch/LaunchManager$1;->b:Lcom/efs/sdk/base/EfsReporter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    new-instance v0, Lcom/efs/sdk/launch/LaunchConfigManager;

    iget-object v1, p0, Lcom/efs/sdk/launch/LaunchManager$1;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/efs/sdk/launch/LaunchManager$1;->b:Lcom/efs/sdk/base/EfsReporter;

    invoke-direct {v0, v1, v2}, Lcom/efs/sdk/launch/LaunchConfigManager;-><init>(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V

    invoke-static {v0}, Lcom/efs/sdk/launch/LaunchManager;->a(Lcom/efs/sdk/launch/LaunchConfigManager;)Lcom/efs/sdk/launch/LaunchConfigManager;

    invoke-static {}, Lcom/efs/sdk/launch/LaunchManager;->a()Z

    iget-object v0, p0, Lcom/efs/sdk/launch/LaunchManager$1;->a:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/efs/sdk/launch/b;->a(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
