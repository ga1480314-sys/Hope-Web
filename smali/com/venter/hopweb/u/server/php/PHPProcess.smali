###### Class com.venter.hopweb.u.server.php.PHPProcess (com.venter.hopweb.u.server.php.PHPProcess)
.class public final Lcom/venter/hopweb/u/server/php/PHPProcess;
.super Landroid/app/Service;
.source "PHPProcess.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016J \u0010\u000c\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\rH\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0003\u0010\u0005\"\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/venter/hopweb/u/server/php/PHPProcess;",
        "Landroid/app/Service;",
        "()V",
        "isStarted",
        "",
        "()Z",
        "setStarted",
        "(Z)V",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onStartCommand",
        "",
        "flags",
        "startId",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private isStarted:Z


# direct methods
.method public static synthetic $r8$lambda$1FhIZu176qw9F17LxANhJ4E1Pcs(Ljava/io/File;Ljava/io/File;ILjava/lang/String;Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/u/server/php/PHPProcess;)V
    .registers 7

    invoke-static/range {p0 .. p6}, Lcom/venter/hopweb/u/server/php/PHPProcess;->onStartCommand$lambda$0(Ljava/io/File;Ljava/io/File;ILjava/lang/String;Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/u/server/php/PHPProcess;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private static final onStartCommand$lambda$0(Ljava/io/File;Ljava/io/File;ILjava/lang/String;Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/u/server/php/PHPProcess;)V
    .registers 12

    const-string v0, "export LD_LIBRARY_PATH=\""

    const-string v1, "$lib"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$php"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$phpIni"

    invoke-static {p4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$errorFile"

    invoke-static {p5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "this$0"

    invoke-static {p6, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x3

    :try_start_1c
    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "/system/bin/sh"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "-c"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 35
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 36
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 38
    invoke-virtual {p4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\" && \""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\" -S 0.0.0.0:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " -t \""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\" -c \""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x2

    aput-object p0, v1, p1

    .line 31
    invoke-static {v1}, Lcom/venter/hopweb/u/Utils;->runCommand([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "processOutput"

    .line 42
    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "Error: "

    const/4 p3, 0x0

    invoke-static {p0, p2, v3, p1, p3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_92

    .line 44
    invoke-virtual {p5}, Ljava/io/File;->createNewFile()Z

    .line 45
    invoke-static {p0, p5}, Lcom/venter/hopweb/u/Utils;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 46
    invoke-virtual {p6}, Lcom/venter/hopweb/u/server/php/PHPProcess;->stopSelf()V
    :try_end_8d
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_8d} :catch_8e

    goto :goto_92

    :catch_8e
    move-exception p0

    .line 50
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_92
    :goto_92
    return-void
.end method


# virtual methods
.method public final isStarted()Z
    .registers 2

    .line 11
    iget-boolean v0, p0, Lcom/venter/hopweb/u/server/php/PHPProcess;->isStarted:Z

    return v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 14

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    iget-boolean v0, p0, Lcom/venter/hopweb/u/server/php/PHPProcess;->isStarted:Z

    if-eqz v0, :cond_e

    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1

    :cond_e
    const/4 v0, 0x1

    .line 15
    iput-boolean v0, p0, Lcom/venter/hopweb/u/server/php/PHPProcess;->isStarted:Z

    const-string v0, "port"

    const/4 v1, -0x1

    .line 16
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    const-string v0, "projectPath"

    .line 17
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 18
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/php/PHPProcess;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v1, "libphp-8.2.8.so"

    invoke-direct {v4, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/php/PHPProcess;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/lib"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 20
    new-instance v8, Ljava/io/File;

    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/php/PHPProcess;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "php_error"

    invoke-direct {v8, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 21
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/php/PHPProcess;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "php_pid"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 22
    new-instance v7, Ljava/io/File;

    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/php/PHPProcess;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "php.ini"

    invoke-direct {v7, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 24
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 26
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 27
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/venter/hopweb/u/Utils;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 29
    new-instance v0, Ljava/lang/Thread;

    .line 52
    new-instance v1, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;

    move-object v2, v1

    move-object v9, p0

    invoke-direct/range {v2 .. v9}, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;-><init>(Ljava/io/File;Ljava/io/File;ILjava/lang/String;Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/u/server/php/PHPProcess;)V

    .line 29
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 52
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 54
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method

.method public final setStarted(Z)V
    .registers 2

    .line 11
    iput-boolean p1, p0, Lcom/venter/hopweb/u/server/php/PHPProcess;->isStarted:Z

    return-void
.end method

###### Class com.venter.hopweb.u.server.php.PHPProcess$$ExternalSyntheticLambda0 (com.venter.hopweb.u.server.php.PHPProcess$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/io/File;

.field public final synthetic f$5:Ljava/io/File;

.field public final synthetic f$6:Lcom/venter/hopweb/u/server/php/PHPProcess;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Ljava/io/File;ILjava/lang/String;Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/u/server/php/PHPProcess;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    iput-object p2, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput p3, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$4:Ljava/io/File;

    iput-object p6, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$5:Ljava/io/File;

    iput-object p7, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$6:Lcom/venter/hopweb/u/server/php/PHPProcess;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget v2, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$4:Ljava/io/File;

    iget-object v5, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$5:Ljava/io/File;

    iget-object v6, p0, Lcom/venter/hopweb/u/server/php/PHPProcess$$ExternalSyntheticLambda0;->f$6:Lcom/venter/hopweb/u/server/php/PHPProcess;

    invoke-static/range {v0 .. v6}, Lcom/venter/hopweb/u/server/php/PHPProcess;->$r8$lambda$1FhIZu176qw9F17LxANhJ4E1Pcs(Ljava/io/File;Ljava/io/File;ILjava/lang/String;Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/u/server/php/PHPProcess;)V

    return-void
.end method
