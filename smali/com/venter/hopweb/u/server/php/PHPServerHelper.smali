###### Class com.venter.hopweb.u.server.php.PHPServerHelper (com.venter.hopweb.u.server.php.PHPServerHelper)
.class public final Lcom/venter/hopweb/u/server/php/PHPServerHelper;
.super Ljava/lang/Object;
.source "PHPServerHelper.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 )2\u00020\u0001:\u0001)B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0016\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020\'J\u0006\u0010(\u001a\u00020#R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u001a\u0010\u000c\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0012\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000bR\u001a\u0010\u0014\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u000f\"\u0004\u0008\u0016\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u000bR\u001a\u0010\u0018\u001a\u00020\u0019X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u001b\"\u0004\u0008\u001c\u0010\u001dR\u0014\u0010\u001e\u001a\u00020\u001f8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008 \u0010!\u00a8\u0006*"
    }
    d2 = {
        "Lcom/venter/hopweb/u/server/php/PHPServerHelper;",
        "",
        "context",
        "Landroid/content/Context;",
        "projectDir",
        "Ljava/io/File;",
        "(Landroid/content/Context;Ljava/io/File;)V",
        "getContext",
        "()Landroid/content/Context;",
        "errorFile",
        "getErrorFile",
        "()Ljava/io/File;",
        "errorTryingTimes",
        "",
        "getErrorTryingTimes",
        "()I",
        "setErrorTryingTimes",
        "(I)V",
        "pidFile",
        "getPidFile",
        "processPID",
        "getProcessPID",
        "setProcessPID",
        "getProjectDir",
        "running",
        "",
        "getRunning",
        "()Z",
        "setRunning",
        "(Z)V",
        "serviceIntent",
        "Landroid/content/Intent;",
        "getServiceIntent",
        "()Landroid/content/Intent;",
        "startServer",
        "",
        "handler",
        "Landroid/os/Handler;",
        "runnable",
        "Ljava/lang/Runnable;",
        "stopServer",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;


# instance fields
.field private final context:Landroid/content/Context;

.field private final errorFile:Ljava/io/File;

.field private errorTryingTimes:I

.field private final pidFile:Ljava/io/File;

.field private processPID:I

.field private final projectDir:Ljava/io/File;

.field private running:Z


# direct methods
.method public static synthetic $r8$lambda$7LIbzaBA_ggchgXp2mjErIvhO0k(Lcom/venter/hopweb/u/server/php/PHPServerHelper;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->startServer$lambda$0(Lcom/venter/hopweb/u/server/php/PHPServerHelper;Landroid/os/Handler;Ljava/lang/Runnable;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->Companion:Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/io/File;)V
    .registers 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "projectDir"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->projectDir:Ljava/io/File;

    .line 23
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "php_error"

    invoke-direct {p2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->errorFile:Ljava/io/File;

    .line 24
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v0, "php_pid"

    invoke-direct {p2, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->pidFile:Ljava/io/File;

    return-void
.end method

.method public static final synthetic access$getServiceIntent(Lcom/venter/hopweb/u/server/php/PHPServerHelper;)Landroid/content/Intent;
    .registers 1

    .line 14
    invoke-direct {p0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getServiceIntent()Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private final getServiceIntent()Landroid/content/Intent;
    .registers 4

    .line 18
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->context:Landroid/content/Context;

    const-class v2, Lcom/venter/hopweb/u/server/php/PHPProcess;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    return-object v0
.end method

.method private static final startServer$lambda$0(Lcom/venter/hopweb/u/server/php/PHPServerHelper;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "this$0"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$handler"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$runnable"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    new-instance v3, Ljava/io/File;

    iget-object v4, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "php.ini"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 90
    iget-object v4, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->context:Landroid/content/Context;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/venter/hopweb/u/Utils;->copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    invoke-static {v3}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    const-string v4, "read(phpIni)"

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "$MEMORY$"

    .line 92
    sget-object v4, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v4, v4, Lcom/venter/hopweb/u/Settings;->phpMaxMemory:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "$PRIVATE_FILES_PATH$"

    .line 93
    iget-object v4, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v15

    const-string v4, "context.filesDir.path"

    invoke-static {v15, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v16, 0x0

    const/16 v17, 0x4

    const/16 v18, 0x0

    invoke-static/range {v13 .. v18}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 94
    invoke-static {v4, v3}, Lcom/venter/hopweb/u/Utils;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 95
    new-instance v3, Ljava/io/File;

    iget-object v4, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "php/tmp"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 96
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 98
    iget-object v3, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->pidFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_9d

    iget-object v3, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->pidFile:Ljava/io/File;

    invoke-static {v3}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9d

    .line 100
    iget-object v3, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->pidFile:Ljava/io/File;

    invoke-static {v3}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "read(pidFile)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->processPID:I

    .line 101
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->stopServer()V

    :cond_9d
    const/4 v3, 0x1

    .line 103
    iput-boolean v3, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->running:Z

    .line 104
    iget-object v3, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->errorFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    const/4 v3, 0x0

    .line 105
    iput v3, v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->errorTryingTimes:I

    .line 106
    new-instance v3, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;

    invoke-direct {v3, v0, v1, v2}, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;-><init>(Lcom/venter/hopweb/u/server/php/PHPServerHelper;Landroid/os/Handler;Ljava/lang/Runnable;)V

    invoke-virtual {v3}, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->start()V

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final getErrorFile()Ljava/io/File;
    .registers 2

    .line 23
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->errorFile:Ljava/io/File;

    return-object v0
.end method

.method public final getErrorTryingTimes()I
    .registers 2

    .line 26
    iget v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->errorTryingTimes:I

    return v0
.end method

.method public final getPidFile()Ljava/io/File;
    .registers 2

    .line 24
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->pidFile:Ljava/io/File;

    return-object v0
.end method

.method public final getProcessPID()I
    .registers 2

    .line 21
    iget v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->processPID:I

    return v0
.end method

.method public final getProjectDir()Ljava/io/File;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->projectDir:Ljava/io/File;

    return-object v0
.end method

.method public final getRunning()Z
    .registers 2

    .line 25
    iget-boolean v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->running:Z

    return v0
.end method

.method public final setErrorTryingTimes(I)V
    .registers 2

    .line 26
    iput p1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->errorTryingTimes:I

    return-void
.end method

.method public final setProcessPID(I)V
    .registers 2

    .line 21
    iput p1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->processPID:I

    return-void
.end method

.method public final setRunning(Z)V
    .registers 2

    .line 25
    iput-boolean p1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->running:Z

    return-void
.end method

.method public final startServer(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    const-string v0, "handler"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "runnable"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    iget-boolean v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->running:Z

    if-eqz v0, :cond_f

    return-void

    .line 88
    :cond_f
    new-instance v0, Ljava/lang/Thread;

    .line 107
    new-instance v1, Lcom/venter/hopweb/u/server/php/PHPServerHelper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/venter/hopweb/u/server/php/PHPServerHelper$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/u/server/php/PHPServerHelper;Landroid/os/Handler;Ljava/lang/Runnable;)V

    .line 88
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 107
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final stopServer()V
    .registers 3

    .line 112
    iget v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->processPID:I

    if-eqz v0, :cond_3c

    .line 114
    :goto_4
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->context:Landroid/content/Context;

    iget v1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->processPID:I

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->isProcessExist(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_28

    .line 115
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->context:Landroid/content/Context;

    const-class v1, Lcom/venter/hopweb/u/server/php/PHPProcess;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->isServiceExisted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_28

    .line 121
    :cond_1d
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->errorFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 122
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->pidFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_3c

    .line 117
    :cond_28
    :goto_28
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getServiceIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    .line 118
    iget v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->processPID:I

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    const-wide/16 v0, 0x3e8

    .line 119
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_4

    :cond_3c
    :goto_3c
    return-void
.end method

###### Class com.venter.hopweb.u.server.php.PHPServerHelper.Companion (com.venter.hopweb.u.server.php.PHPServerHelper$Companion)
.class public final Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;
.super Ljava/lang/Object;
.source "PHPServerHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/u/server/php/PHPServerHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;",
        "",
        "()V",
        "runOffline",
        "",
        "context",
        "Landroid/content/Context;",
        "phpFile",
        "Ljava/io/File;",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final runOffline(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .registers 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "phpFile"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v2, "libphp-8.2.8.so"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/lib"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "/system/bin/sh"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "-c"

    aput-object v4, v2, v3

    .line 135
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 136
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 137
    new-instance v3, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v4, "php.ini"

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "export LD_LIBRARY_PATH=\""

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\" && \""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\" -f \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\" -c \""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v2, p2

    .line 131
    invoke-static {v2}, Lcom/venter/hopweb/u/Utils;->runCommand([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "runCommand(\n            \u2026          )\n            )"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

###### Class com.venter.hopweb.u.server.php.PHPServerHelper.startServer.ProtectionThread (com.venter.hopweb.u.server.php.PHPServerHelper$startServer$ProtectionThread)
.class public final Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;
.super Ljava/lang/Thread;
.source "PHPServerHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/u/server/php/PHPServerHelper;->startServer(Landroid/os/Handler;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ProtectionThread"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0016J\u0006\u0010\u0005\u001a\u00020\u0004\u00a8\u0006\u0006"
    }
    d2 = {
        "com/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread",
        "Ljava/lang/Thread;",
        "(Lcom/venter/hopweb/u/server/php/PHPServerHelper;Landroid/os/Handler;Ljava/lang/Runnable;)V",
        "run",
        "",
        "startService",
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
.field final synthetic $handler:Landroid/os/Handler;

.field final synthetic $runnable:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;


# direct methods
.method public constructor <init>(Lcom/venter/hopweb/u/server/php/PHPServerHelper;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$handler"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$runnable"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    iput-object p2, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->$handler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->$runnable:Ljava/lang/Runnable;

    .line 31
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 46
    :goto_0
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getRunning()Z

    move-result v0

    if-eqz v0, :cond_e6

    .line 48
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getPidFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_dc

    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getPidFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto/16 :goto_dc

    .line 54
    :cond_28
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getPidFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "read(pidFile)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->setProcessPID(I)V

    .line 55
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getErrorFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_84

    .line 57
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getErrorTryingTimes()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_77

    .line 59
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->setRunning(Z)V

    .line 60
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getErrorFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 61
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getPidFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 62
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getErrorTryingTimes()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->setErrorTryingTimes(I)V

    goto :goto_df

    .line 66
    :cond_77
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->$handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->$runnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 67
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->stopServer()V

    goto :goto_df

    .line 70
    :cond_84
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getProcessPID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->isProcessExist(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_ac

    .line 71
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/venter/hopweb/u/server/php/PHPProcess;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->isServiceExisted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ac

    .line 73
    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->startService()V

    goto :goto_df

    .line 75
    :cond_ac
    sget-object v0, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget-boolean v0, v0, Lcom/venter/hopweb/u/Settings;->autoRestartPHP:Z

    if-eqz v0, :cond_df

    sget-object v0, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v0, v0, Lcom/venter/hopweb/u/Settings;->phpPort:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "http://0.0.0.0:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/hopweb_test_is_php_is_alive.php"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xbb8

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->isConnected(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_df

    .line 78
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->stopServer()V

    .line 79
    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->startService()V

    goto :goto_df

    .line 50
    :cond_dc
    :goto_dc
    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->startService()V

    :cond_df
    :goto_df
    const-wide/16 v0, 0x3e8

    .line 83
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    goto/16 :goto_0

    :cond_e6
    return-void
.end method

.method public final startService()V
    .registers 4

    .line 35
    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-static {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->access$getServiceIntent(Lcom/venter/hopweb/u/server/php/PHPServerHelper;)Landroid/content/Intent;

    move-result-object v0

    .line 36
    sget-object v1, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v1, v1, Lcom/venter/hopweb/u/Settings;->phpPort:I

    const-string v2, "port"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 37
    iget-object v1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getProjectDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "projectPath"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 39
    :try_start_1e
    iget-object v1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    return-void
.end method

###### Class com.venter.hopweb.u.server.php.PHPServerHelper$$ExternalSyntheticLambda0 (com.venter.hopweb.u.server.php.PHPServerHelper$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/u/server/php/PHPServerHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

.field public final synthetic f$1:Landroid/os/Handler;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/u/server/php/PHPServerHelper;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    iput-object p2, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$$ExternalSyntheticLambda0;->f$1:Landroid/os/Handler;

    iput-object p3, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$$ExternalSyntheticLambda0;->f$1:Landroid/os/Handler;

    iget-object v2, p0, Lcom/venter/hopweb/u/server/php/PHPServerHelper$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->$r8$lambda$7LIbzaBA_ggchgXp2mjErIvhO0k(Lcom/venter/hopweb/u/server/php/PHPServerHelper;Landroid/os/Handler;Ljava/lang/Runnable;)V

    return-void
.end method
