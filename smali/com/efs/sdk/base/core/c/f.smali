###### Class com.efs.sdk.base.core.c.f (com.efs.sdk.base.core.c.f)
.class public final Lcom/efs/sdk/base/core/c/f;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/base/core/c/f$a;
    }
.end annotation


# static fields
.field static b:Ljava/nio/channels/FileLock;


# instance fields
.field volatile a:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput v0, p0, Lcom/efs/sdk/base/core/c/f;->a:I

    .line 60
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v0

    iget-object v0, v0, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->mAppContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/efs/sdk/base/core/c/f;->a(Landroid/content/Context;)V

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/efs/sdk/base/core/c/f;-><init>()V

    return-void
.end method

.method private declared-synchronized a(Landroid/content/Context;)V
    .registers 4

    monitor-enter p0

    :try_start_1
    const-string v0, "efs.send_log"

    const-string/jumbo v1, "tryFileLock start! "

    .line 81
    invoke-static {v0, v1}, Lcom/efs/sdk/base/core/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 82
    iput v0, p0, Lcom/efs/sdk/base/core/c/f;->a:I

    .line 83
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/efs/sdk/base/core/c/f$1;

    invoke-direct {v1, p0, p1}, Lcom/efs/sdk/base/core/c/f$1;-><init>(Lcom/efs/sdk/base/core/c/f;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 112
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1b

    .line 113
    monitor-exit p0

    return-void

    :catchall_1b
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public final a()Z
    .registers 3

    .line 68
    iget v0, p0, Lcom/efs/sdk/base/core/c/f;->a:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    .line 70
    :cond_7
    iget v0, p0, Lcom/efs/sdk/base/core/c/f;->a:I

    if-nez v0, :cond_14

    .line 71
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v0

    iget-object v0, v0, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->mAppContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/efs/sdk/base/core/c/f;->a(Landroid/content/Context;)V

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

###### Class com.efs.sdk.base.core.c.f.AnonymousClass1 (com.efs.sdk.base.core.c.f$1)
.class final Lcom/efs/sdk/base/core/c/f$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/efs/sdk/base/core/c/f;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/efs/sdk/base/core/c/f;


# direct methods
.method constructor <init>(Lcom/efs/sdk/base/core/c/f;Landroid/content/Context;)V
    .registers 3

    .line 83
    iput-object p1, p0, Lcom/efs/sdk/base/core/c/f$1;->b:Lcom/efs/sdk/base/core/c/f;

    iput-object p2, p0, Lcom/efs/sdk/base/core/c/f$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    const-string v0, "efs.send_log"

    .line 87
    :try_start_2
    iget-object v1, p0, Lcom/efs/sdk/base/core/c/f$1;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/efs/sdk/base/core/util/a;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 88
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_11

    .line 89
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 91
    :cond_11
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "sendlock"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 92
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_3c

    .line 93
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    .line 97
    :cond_3c
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 100
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->lock()Ljava/nio/channels/FileLock;

    move-result-object v1

    .line 2021
    sput-object v1, Lcom/efs/sdk/base/core/c/f;->b:Ljava/nio/channels/FileLock;

    .line 101
    invoke-virtual {v1}, Ljava/nio/channels/FileLock;->isValid()Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 102
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "tryFileLock sendlock sucess! processname: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/efs/sdk/base/core/util/ProcessUtil;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/efs/sdk/base/core/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    iget-object v1, p0, Lcom/efs/sdk/base/core/c/f$1;->b:Lcom/efs/sdk/base/core/c/f;

    const/4 v2, 0x2

    .line 3021
    iput v2, v1, Lcom/efs/sdk/base/core/c/f;->a:I
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_6d} :catch_6e

    return-void

    :catch_6e
    move-exception v1

    .line 108
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "tryFileLock fail! "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/efs/sdk/base/core/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    iget-object v0, p0, Lcom/efs/sdk/base/core/c/f$1;->b:Lcom/efs/sdk/base/core/c/f;

    const/4 v1, 0x0

    .line 4021
    iput v1, v0, Lcom/efs/sdk/base/core/c/f;->a:I

    return-void
.end method

###### Class com.efs.sdk.base.core.c.f.a (com.efs.sdk.base.core.c.f$a)
.class public final Lcom/efs/sdk/base/core/c/f$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/base/core/c/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/efs/sdk/base/core/c/f;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 52
    new-instance v0, Lcom/efs/sdk/base/core/c/f;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/efs/sdk/base/core/c/f;-><init>(B)V

    sput-object v0, Lcom/efs/sdk/base/core/c/f$a;->a:Lcom/efs/sdk/base/core/c/f;

    return-void
.end method

.method public static synthetic a()Lcom/efs/sdk/base/core/c/f;
    .registers 1

    .line 51
    sget-object v0, Lcom/efs/sdk/base/core/c/f$a;->a:Lcom/efs/sdk/base/core/c/f;

    return-object v0
.end method
