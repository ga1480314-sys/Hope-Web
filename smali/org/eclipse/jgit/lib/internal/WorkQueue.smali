###### Class org.eclipse.jgit.lib.internal.WorkQueue (org.eclipse.jgit.lib.internal.WorkQueue)
.class public Lorg/eclipse/jgit/lib/internal/WorkQueue;
.super Ljava/lang/Object;
.source "WorkQueue.java"


# static fields
.field private static final executor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field static final executorKiller:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 32
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 33
    new-instance v1, Lorg/eclipse/jgit/lib/internal/WorkQueue$1;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/internal/WorkQueue$1;-><init>()V

    const/4 v2, 0x1

    .line 32
    invoke-direct {v0, v2, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lorg/eclipse/jgit/lib/internal/WorkQueue;->executor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 46
    invoke-virtual {v0, v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->setRemoveOnCancelPolicy(Z)V

    const/4 v1, 0x0

    .line 47
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->setContinueExistingPeriodicTasksAfterShutdownPolicy(Z)V

    .line 48
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->setExecuteExistingDelayedTasksAfterShutdownPolicy(Z)V

    .line 49
    invoke-virtual {v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->prestartAllCoreThreads()I

    .line 55
    invoke-static {}, Ljava/util/concurrent/Executors;->defaultThreadFactory()Ljava/util/concurrent/ThreadFactory;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->setThreadFactory(Ljava/util/concurrent/ThreadFactory;)V

    .line 57
    new-instance v0, Lorg/eclipse/jgit/lib/internal/WorkQueue$2;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/internal/WorkQueue$2;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/lib/internal/WorkQueue;->executorKiller:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0()Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .registers 1

    .line 21
    sget-object v0, Lorg/eclipse/jgit/lib/internal/WorkQueue;->executor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object v0
.end method

.method public static getExecutor()Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .registers 1

    .line 71
    sget-object v0, Lorg/eclipse/jgit/lib/internal/WorkQueue;->executor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object v0
.end method

###### Class org.eclipse.jgit.lib.internal.WorkQueue.AnonymousClass1 (org.eclipse.jgit.lib.internal.WorkQueue$1)
.class Lorg/eclipse/jgit/lib/internal/WorkQueue$1;
.super Ljava/lang/Object;
.source "WorkQueue.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/internal/WorkQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final baseFactory:Ljava/util/concurrent/ThreadFactory;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-static {}, Ljava/util/concurrent/Executors;->defaultThreadFactory()Ljava/util/concurrent/ThreadFactory;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/internal/WorkQueue$1;->baseFactory:Ljava/util/concurrent/ThreadFactory;

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 39
    iget-object v0, p0, Lorg/eclipse/jgit/lib/internal/WorkQueue$1;->baseFactory:Ljava/util/concurrent/ThreadFactory;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ThreadFactory;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p1

    const-string v0, "JGit-WorkQueue"

    .line 40
    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    const/4 v0, 0x1

    .line 42
    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object p1
.end method

###### Class org.eclipse.jgit.lib.internal.WorkQueue.AnonymousClass2 (org.eclipse.jgit.lib.internal.WorkQueue$2)
.class Lorg/eclipse/jgit/lib/internal/WorkQueue$2;
.super Ljava/lang/Object;
.source "WorkQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/internal/WorkQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected finalize()V
    .registers 2

    .line 60
    invoke-static {}, Lorg/eclipse/jgit/lib/internal/WorkQueue;->access$0()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    return-void
.end method
