###### Class com.venter.hopweb.u.server.database.DatabaseServerHelper (com.venter.hopweb.u.server.database.DatabaseServerHelper)
.class public final Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;
.super Ljava/lang/Object;
.source "DatabaseServerHelper.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0006\u0010,\u001a\u00020#J\u0010\u0010-\u001a\u00020.2\u0008\u0008\u0002\u0010/\u001a\u00020#J\u0006\u00100\u001a\u000201J\u0016\u00102\u001a\u0002012\u0006\u00103\u001a\u0002042\u0006\u00105\u001a\u00020.J\u0006\u00106\u001a\u000201R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\t\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u0014X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u0019\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u000cR\u001a\u0010\u001b\u001a\u00020\u0014X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u0016\"\u0004\u0008\u001d\u0010\u0018R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u000cR\u001a\u0010\u001f\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008 \u0010\u0010\"\u0004\u0008!\u0010\u0012R\u001a\u0010\"\u001a\u00020#X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008$\u0010%\"\u0004\u0008&\u0010\'R\u0014\u0010(\u001a\u00020)8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008*\u0010+\u00a8\u00067"
    }
    d2 = {
        "Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;",
        "",
        "context",
        "Landroid/content/Context;",
        "projectDir",
        "Ljava/io/File;",
        "(Landroid/content/Context;Ljava/io/File;)V",
        "getContext",
        "()Landroid/content/Context;",
        "databaseFolder",
        "errFlagFile",
        "getErrFlagFile",
        "()Ljava/io/File;",
        "errorRunnable",
        "Ljava/lang/Runnable;",
        "getErrorRunnable",
        "()Ljava/lang/Runnable;",
        "setErrorRunnable",
        "(Ljava/lang/Runnable;)V",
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
        "runRunnable",
        "getRunRunnable",
        "setRunRunnable",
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
        "checkDatabase",
        "createAndGetCnfPath",
        "",
        "isCnfInProject",
        "initDatabase",
        "",
        "startServerSafely",
        "handler",
        "Landroid/os/Handler;",
        "cnfPath",
        "stopServer",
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
.field private final context:Landroid/content/Context;

.field private final databaseFolder:Ljava/io/File;

.field private final errFlagFile:Ljava/io/File;

.field private errorRunnable:Ljava/lang/Runnable;

.field private errorTryingTimes:I

.field private final pidFile:Ljava/io/File;

.field private processPID:I

.field private final projectDir:Ljava/io/File;

.field private runRunnable:Ljava/lang/Runnable;

.field private running:Z


# direct methods
.method public static synthetic $r8$lambda$OdbPkG-Mf7gaczYZ8HCNlmXuvYA(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;Landroid/os/Handler;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->startServerSafely$lambda$3(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;Landroid/os/Handler;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VU9qvzvVNwdN4hcAZR8GWZrhaPM(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->startServerSafely$lambda$3$lambda$2(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;)V

    return-void
.end method

.method public static synthetic $r8$lambda$d-iL6imJeuMPPclD-mLUv1X03HM()V
    .registers 0

    invoke-static {}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->runRunnable$lambda$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$jc_nOq5wjWo5roiAfjF7-MMoFFk()V
    .registers 0

    invoke-static {}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errorRunnable$lambda$0()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/io/File;)V
    .registers 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "projectDir"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->projectDir:Ljava/io/File;

    .line 18
    new-instance v0, Ljava/io/File;

    const-string v1, ".hopweb/mysql"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->databaseFolder:Ljava/io/File;

    .line 72
    new-instance p2, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda1;-><init>()V

    iput-object p2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errorRunnable:Ljava/lang/Runnable;

    .line 73
    new-instance p2, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda2;-><init>()V

    iput-object p2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->runRunnable:Ljava/lang/Runnable;

    .line 81
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "database_err_flag"

    invoke-direct {p2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errFlagFile:Ljava/io/File;

    .line 82
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v0, "database_pid"

    invoke-direct {p2, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->pidFile:Ljava/io/File;

    return-void
.end method

.method public static final synthetic access$getServiceIntent(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;)Landroid/content/Intent;
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getServiceIntent()Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic createAndGetCnfPath$default(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;ZILjava/lang/Object;)Ljava/lang/String;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 50
    :cond_5
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->createAndGetCnfPath(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final errorRunnable$lambda$0()V
    .registers 0

    return-void
.end method

.method private final getServiceIntent()Landroid/content/Intent;
    .registers 4

    .line 77
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    const-class v2, Lcom/venter/hopweb/u/server/database/DatabaseProcess;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    return-object v0
.end method

.method private static final runRunnable$lambda$1()V
    .registers 0

    return-void
.end method

.method private static final startServerSafely$lambda$3(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;Landroid/os/Handler;Ljava/lang/String;)V
    .registers 6

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$handler"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$cnfPath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 142
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mysql/mysql.sock"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 143
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 145
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->pidFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->pidFile:Ljava/io/File;

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49

    .line 147
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->pidFile:Ljava/io/File;

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "read(pidFile)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->processPID:I

    .line 148
    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->stopServer()V

    :cond_49
    const/4 v0, 0x1

    .line 150
    iput-boolean v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->running:Z

    .line 151
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errFlagFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const/4 v0, 0x0

    .line 152
    iput v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errorTryingTimes:I

    .line 153
    new-instance v0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;

    invoke-direct {v0, p0, p2, p1}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;-><init>(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;Ljava/lang/String;Landroid/os/Handler;)V

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->start()V

    .line 154
    new-instance p2, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final startServerSafely$lambda$3$lambda$2(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;)V
    .registers 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    iget-object p0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->runRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method public final checkDatabase()Z
    .registers 5

    .line 21
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->databaseFolder:Ljava/io/File;

    const-string v2, "data"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 22
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->databaseFolder:Ljava/io/File;

    const-string v3, "tmp"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 24
    iget-object v2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->databaseFolder:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 25
    iget-object v2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->databaseFolder:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 26
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 27
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 28
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 29
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3c

    const/4 v0, 0x1

    goto :goto_3d

    :cond_3c
    const/4 v0, 0x0

    :goto_3d
    return v0
.end method

.method public final createAndGetCnfPath(Z)Ljava/lang/String;
    .registers 10

    const-string v0, "my.cnf"

    if-eqz p1, :cond_26

    .line 55
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->projectDir:Ljava/io/File;

    const-string v2, ".hopweb/my.cnf"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 56
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1c

    .line 57
    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/venter/hopweb/u/Utils;->copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    :cond_1c
    invoke-static {p1}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "read(projCnf)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3e

    .line 62
    :cond_26
    new-instance p1, Ljava/io/InputStreamReader;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-static {p1}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/InputStreamReader;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "read(InputStreamReader(c\u2026t.assets.open(\"my.cnf\")))"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_3e
    move-object v2, p1

    const-string v3, "$PROJ_DATABASE_PATH"

    .line 64
    iget-object p1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->databaseFolder:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    const-string p1, "databaseFolder.path"

    invoke-static {v4, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 65
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 66
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    if-nez p1, :cond_69

    const-string p1, "cnfText"

    .line 67
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_69
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 69
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string v0, "processedCnf.path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getContext()Landroid/content/Context;
    .registers 2

    .line 17
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final getErrFlagFile()Ljava/io/File;
    .registers 2

    .line 81
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errFlagFile:Ljava/io/File;

    return-object v0
.end method

.method public final getErrorRunnable()Ljava/lang/Runnable;
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errorRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method public final getErrorTryingTimes()I
    .registers 2

    .line 84
    iget v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errorTryingTimes:I

    return v0
.end method

.method public final getPidFile()Ljava/io/File;
    .registers 2

    .line 82
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->pidFile:Ljava/io/File;

    return-object v0
.end method

.method public final getProcessPID()I
    .registers 2

    .line 80
    iget v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->processPID:I

    return v0
.end method

.method public final getProjectDir()Ljava/io/File;
    .registers 2

    .line 17
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->projectDir:Ljava/io/File;

    return-object v0
.end method

.method public final getRunRunnable()Ljava/lang/Runnable;
    .registers 2

    .line 73
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->runRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method public final getRunning()Z
    .registers 2

    .line 83
    iget-boolean v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->running:Z

    return v0
.end method

.method public final initDatabase()V
    .registers 5

    .line 35
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->databaseFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 36
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->databaseFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->delete(Ljava/lang/String;)Z

    .line 37
    :cond_11
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->databaseFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 38
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mysql_res.zip"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 39
    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    .line 40
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 39
    invoke-static {v1, v2, v3}, Lcom/venter/hopweb/u/Utils;->copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->databaseFolder:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->upZipFileDir(Ljava/io/File;Ljava/io/File;)Z

    return-void
.end method

.method public final setErrorRunnable(Ljava/lang/Runnable;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    iput-object p1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errorRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public final setErrorTryingTimes(I)V
    .registers 2

    .line 84
    iput p1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errorTryingTimes:I

    return-void
.end method

.method public final setProcessPID(I)V
    .registers 2

    .line 80
    iput p1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->processPID:I

    return-void
.end method

.method public final setRunRunnable(Ljava/lang/Runnable;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    iput-object p1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->runRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public final setRunning(Z)V
    .registers 2

    .line 83
    iput-boolean p1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->running:Z

    return-void
.end method

.method public final startServerSafely(Landroid/os/Handler;Ljava/lang/String;)V
    .registers 5

    const-string v0, "handler"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cnfPath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    iget-boolean v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->running:Z

    if-eqz v0, :cond_f

    return-void

    .line 141
    :cond_f
    new-instance v0, Ljava/lang/Thread;

    .line 157
    new-instance v1, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;Landroid/os/Handler;Ljava/lang/String;)V

    .line 141
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 157
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final stopServer()V
    .registers 3

    .line 162
    iget v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->processPID:I

    if-eqz v0, :cond_3c

    .line 164
    :goto_4
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    iget v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->processPID:I

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->isProcessExist(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_28

    .line 165
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    const-class v1, Lcom/venter/hopweb/u/server/database/DatabaseProcess;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->isServiceExisted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_28

    .line 171
    :cond_1d
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->errFlagFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 172
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->pidFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_3c

    .line 167
    :cond_28
    :goto_28
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getServiceIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    .line 168
    iget v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->processPID:I

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    const-wide/16 v0, 0x3e8

    .line 169
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_4

    :cond_3c
    :goto_3c
    return-void
.end method

###### Class com.venter.hopweb.u.server.database.DatabaseServerHelper.startServerSafely.ProtectionThread (com.venter.hopweb.u.server.database.DatabaseServerHelper$startServerSafely$ProtectionThread)
.class public final Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;
.super Ljava/lang/Thread;
.source "DatabaseServerHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->startServerSafely(Landroid/os/Handler;Ljava/lang/String;)V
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
        "com/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread",
        "Ljava/lang/Thread;",
        "(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;Ljava/lang/String;Landroid/os/Handler;)V",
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
.field final synthetic $cnfPath:Ljava/lang/String;

.field final synthetic $handler:Landroid/os/Handler;

.field final synthetic this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;


# direct methods
.method public constructor <init>(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;Ljava/lang/String;Landroid/os/Handler;)V
    .registers 5

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$cnfPath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$handler"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    iput-object p2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->$cnfPath:Ljava/lang/String;

    iput-object p3, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->$handler:Landroid/os/Handler;

    .line 91
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 105
    :goto_0
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getRunning()Z

    move-result v0

    if-eqz v0, :cond_ba

    .line 107
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getPidFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_b0

    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getPidFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto/16 :goto_b0

    .line 113
    :cond_28
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getPidFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "read(pidFile)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->setProcessPID(I)V

    .line 114
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getErrFlagFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_88

    .line 116
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getErrorTryingTimes()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_77

    .line 118
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->setRunning(Z)V

    .line 119
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getErrFlagFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 120
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getPidFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 121
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getErrorTryingTimes()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->setErrorTryingTimes(I)V

    goto :goto_b3

    .line 125
    :cond_77
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->$handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getErrorRunnable()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 126
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->stopServer()V

    goto :goto_b3

    .line 129
    :cond_88
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getProcessPID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->isProcessExist(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_b3

    .line 130
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/venter/hopweb/u/server/database/DatabaseProcess;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->isServiceExisted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b3

    .line 132
    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->startService()V

    goto :goto_b3

    .line 109
    :cond_b0
    :goto_b0
    invoke-virtual {p0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->startService()V

    :cond_b3
    :goto_b3
    const-wide/16 v0, 0x3e8

    .line 136
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    goto/16 :goto_0

    :cond_ba
    return-void
.end method

.method public final startService()V
    .registers 4

    .line 95
    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-static {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->access$getServiceIntent(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "cnfPath"

    .line 96
    iget-object v2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->$cnfPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 98
    :try_start_d
    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread;->this$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_16} :catch_16

    :catch_16
    return-void
.end method

###### Class com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda0 (com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-static {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->$r8$lambda$VU9qvzvVNwdN4hcAZR8GWZrhaPM(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;)V

    return-void
.end method

###### Class com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda1 (com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->$r8$lambda$jc_nOq5wjWo5roiAfjF7-MMoFFk()V

    return-void
.end method

###### Class com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda2 (com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->$r8$lambda$d-iL6imJeuMPPclD-mLUv1X03HM()V

    return-void
.end method

###### Class com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda3 (com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

.field public final synthetic f$1:Landroid/os/Handler;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;Landroid/os/Handler;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    iput-object p2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda3;->f$1:Landroid/os/Handler;

    iput-object p3, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    iget-object v1, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda3;->f$1:Landroid/os/Handler;

    iget-object v2, p0, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->$r8$lambda$OdbPkG-Mf7gaczYZ8HCNlmXuvYA(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;Landroid/os/Handler;Ljava/lang/String;)V

    return-void
.end method
