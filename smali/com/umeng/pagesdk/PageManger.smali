###### Class com.umeng.pagesdk.PageManger (com.umeng.pagesdk.PageManger)
.class public Lcom/umeng/pagesdk/PageManger;
.super Ljava/lang/Object;


# static fields
.field public static final TAG:Ljava/lang/String; = "PageManger"

.field private static a:Landroid/content/Context; = null

.field private static b:Z = false

.field private static c:Lcom/efs/sdk/base/EfsReporter; = null

.field private static d:Lcom/umeng/pagesdk/PageConfigManger; = null

.field private static e:Z = true

.field private static f:F = 0.0f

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

    sget-object v0, Lcom/umeng/pagesdk/PageManger;->a:Landroid/content/Context;

    return-object v0
.end method

.method public static getPageConfigManger()Lcom/umeng/pagesdk/PageConfigManger;
    .registers 1

    sget-object v0, Lcom/umeng/pagesdk/PageManger;->d:Lcom/umeng/pagesdk/PageConfigManger;

    return-object v0
.end method

.method public static getRefreshRate()F
    .registers 1

    sget v0, Lcom/umeng/pagesdk/PageManger;->f:F

    return v0
.end method

.method public static getReporter()Lcom/efs/sdk/base/EfsReporter;
    .registers 1

    sget-object v0, Lcom/umeng/pagesdk/PageManger;->c:Lcom/efs/sdk/base/EfsReporter;

    return-object v0
.end method

.method public static init(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V
    .registers 4

    const-string v0, "PageManger"

    if-eqz p0, :cond_6

    if-nez p1, :cond_10

    :cond_6
    :try_start_6
    sget-boolean v1, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz v1, :cond_10

    const-string p0, "init page manager error! parameter is null!"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_10
    invoke-static {}, Lcom/umeng/pagesdk/PageManger;->isInit()Z

    move-result v1

    if-eqz v1, :cond_20

    sget-boolean p0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz p0, :cond_1f

    const-string p0, "invalid init \uff01"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    return-void

    :cond_20
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/umeng/pagesdk/PageManger;->a:Landroid/content/Context;

    sput-object p1, Lcom/umeng/pagesdk/PageManger;->c:Lcom/efs/sdk/base/EfsReporter;

    new-instance v0, Lcom/umeng/pagesdk/PageConfigManger;

    invoke-direct {v0, p0, p1}, Lcom/umeng/pagesdk/PageConfigManger;-><init>(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V

    sput-object v0, Lcom/umeng/pagesdk/PageManger;->d:Lcom/umeng/pagesdk/PageConfigManger;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/umeng/pagesdk/PageManger;->b:Z
    :try_end_32
    .catchall {:try_start_6 .. :try_end_32} :catchall_33

    return-void

    :catchall_33
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static isControlMainThread()Z
    .registers 1

    sget-boolean v0, Lcom/umeng/pagesdk/PageManger;->e:Z

    return v0
.end method

.method public static isInit()Z
    .registers 1

    sget-boolean v0, Lcom/umeng/pagesdk/PageManger;->b:Z

    return v0
.end method

.method public static onTracePageBegin(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, p1, v0}, Lcom/umeng/pagesdk/PageManger;->onTracePageBegin(Landroid/app/Activity;Ljava/lang/String;Z)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-void

    :catchall_5
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static onTracePageBegin(Landroid/app/Activity;Ljava/lang/String;Z)V
    .registers 6

    const-string v0, "PageManger"

    if-eqz p0, :cond_b8

    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_b8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_b8

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto/16 :goto_b8

    :cond_1c
    if-nez p2, :cond_49

    const-string v1, "onCreate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v1, "onStart"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v1, "onResume"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v1, "onPause"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    :cond_3e
    sget-boolean p0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz p0, :cond_48

    const-string/jumbo p0, "tracePageBegin. parameter illegality!"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_48
    return-void

    :cond_49
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-le v1, v2, :cond_6f

    sget-boolean p0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz p0, :cond_6e

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "tracePageBegin. method name is "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "method name over length !"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6e
    return-void

    :cond_6f
    sget-boolean v1, Lcom/umeng/pagesdk/PageManger;->e:Z

    if-eqz v1, :cond_87

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/pagesdk/e;->a(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_87

    sget-boolean v1, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz v1, :cond_87

    const-string/jumbo v1, "tracePageBegin. Non main process !"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_87
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/umeng/pagesdk/PageManger;->f:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_b4

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_a7

    invoke-virtual {p0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRefreshRate()F

    move-result p0

    :goto_a4
    sput p0, Lcom/umeng/pagesdk/PageManger;->f:F

    goto :goto_b4

    :cond_a7
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRefreshRate()F

    move-result p0

    goto :goto_a4

    :cond_b4
    :goto_b4
    invoke-static {v0, p1, p2}, Lcom/umeng/pagesdk/d;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :cond_b8
    :goto_b8
    sget-boolean p0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz p0, :cond_c2

    const-string/jumbo p0, "tracePageBegin. parameter null!"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c2
    .catchall {:try_start_4 .. :try_end_c2} :catchall_c3

    :cond_c2
    return-void

    :catchall_c3
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static onTracePageEnd(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, p1, v0}, Lcom/umeng/pagesdk/PageManger;->onTracePageEnd(Landroid/app/Activity;Ljava/lang/String;Z)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-void

    :catchall_5
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static onTracePageEnd(Landroid/app/Activity;Ljava/lang/String;Z)V
    .registers 6

    const-string v0, "PageManger"

    if-eqz p0, :cond_93

    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_93

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_93

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto/16 :goto_93

    :cond_1c
    if-nez p2, :cond_49

    const-string v1, "onCreate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v1, "onStart"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v1, "onResume"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v1, "onPause"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    :cond_3e
    sget-boolean p0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz p0, :cond_48

    const-string/jumbo p0, "tracePageEnd. parameter illegality!"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_48
    return-void

    :cond_49
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-le v1, v2, :cond_6f

    sget-boolean p0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz p0, :cond_6e

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "tracePageEnd. method name is "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "method name over length !"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6e
    return-void

    :cond_6f
    sget-boolean v1, Lcom/umeng/pagesdk/PageManger;->e:Z

    if-eqz v1, :cond_87

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/pagesdk/e;->a(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_87

    sget-boolean v1, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz v1, :cond_87

    const-string/jumbo v1, "tracePageBegin. Non main process !"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_87
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/umeng/pagesdk/d;->b(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :cond_93
    :goto_93
    sget-boolean p0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz p0, :cond_9d

    const-string/jumbo p0, "tracePageEnd. parameter null!"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9d
    .catchall {:try_start_4 .. :try_end_9d} :catchall_9e

    :cond_9d
    return-void

    :catchall_9e
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static setControlMainThread(Z)V
    .registers 1

    sput-boolean p0, Lcom/umeng/pagesdk/PageManger;->e:Z

    return-void
.end method
