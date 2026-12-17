###### Class com.venter.hopweb.CrashHandler (com.venter.hopweb.CrashHandler)
.class public Lcom/venter/hopweb/CrashHandler;
.super Ljava/lang/Object;
.source "CrashHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static instance:Lcom/venter/hopweb/CrashHandler;


# instance fields
.field private ctx:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private declared-synchronized err(Ljava/lang/Throwable;)V
    .registers 5

    monitor-enter p0

    .line 34
    :try_start_1
    invoke-static {p1}, Lorg/apache/commons/lang3/exception/ExceptionUtils;->getStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    .line 35
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 36
    iget-object v1, p0, Lcom/venter/hopweb/CrashHandler;->ctx:Landroid/content/Context;

    const-class v2, Lcom/venter/hopweb/ErrorActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "ErrorMsg"

    .line 37
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x20000

    .line 39
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 41
    iget-object p1, p0, Lcom/venter/hopweb/CrashHandler;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_22

    .line 44
    monitor-exit p0

    return-void

    :catchall_22
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public static getInstance()Lcom/venter/hopweb/CrashHandler;
    .registers 1

    .line 15
    sget-object v0, Lcom/venter/hopweb/CrashHandler;->instance:Lcom/venter/hopweb/CrashHandler;

    if-nez v0, :cond_b

    .line 17
    new-instance v0, Lcom/venter/hopweb/CrashHandler;

    invoke-direct {v0}, Lcom/venter/hopweb/CrashHandler;-><init>()V

    sput-object v0, Lcom/venter/hopweb/CrashHandler;->instance:Lcom/venter/hopweb/CrashHandler;

    .line 19
    :cond_b
    sget-object v0, Lcom/venter/hopweb/CrashHandler;->instance:Lcom/venter/hopweb/CrashHandler;

    return-object v0
.end method


# virtual methods
.method public init(Landroid/content/Context;)V
    .registers 2

    .line 23
    iput-object p1, p0, Lcom/venter/hopweb/CrashHandler;->ctx:Landroid/content/Context;

    .line 24
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 3

    .line 29
    invoke-direct {p0, p2}, Lcom/venter/hopweb/CrashHandler;->err(Ljava/lang/Throwable;)V

    .line 30
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method
