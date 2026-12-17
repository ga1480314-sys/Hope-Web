###### Class org.eclipse.jgit.lib.BatchingProgressMonitor (org.eclipse.jgit.lib.BatchingProgressMonitor)
.class public abstract Lorg/eclipse/jgit/lib/BatchingProgressMonitor;
.super Ljava/lang/Object;
.source "BatchingProgressMonitor.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/ProgressMonitor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;
    }
.end annotation


# instance fields
.field private delayStartTime:J

.field private delayStartUnit:Ljava/util/concurrent/TimeUnit;

.field private task:Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->delayStartUnit:Ljava/util/concurrent/TimeUnit;

    return-void
.end method


# virtual methods
.method public beginTask(Ljava/lang/String;I)V
    .registers 6

    .line 51
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->endTask()V

    .line 52
    new-instance v0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->task:Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;

    .line 53
    iget-wide p1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->delayStartTime:J

    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-eqz v1, :cond_17

    .line 54
    iget-object v1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->delayStartUnit:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p1, p2, v1}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->delay(JLjava/util/concurrent/TimeUnit;)V

    :cond_17
    return-void
.end method

.method public endTask()V
    .registers 2

    .line 67
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->task:Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;

    if-eqz v0, :cond_a

    .line 68
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->end(Lorg/eclipse/jgit/lib/BatchingProgressMonitor;)V

    const/4 v0, 0x0

    .line 69
    iput-object v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->task:Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;

    :cond_a
    return-void
.end method

.method public isCancelled()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected abstract onEndTask(Ljava/lang/String;I)V
.end method

.method protected abstract onEndTask(Ljava/lang/String;III)V
.end method

.method protected abstract onUpdate(Ljava/lang/String;I)V
.end method

.method protected abstract onUpdate(Ljava/lang/String;III)V
.end method

.method public setDelayStart(JLjava/util/concurrent/TimeUnit;)V
    .registers 4

    .line 38
    iput-wide p1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->delayStartTime:J

    .line 39
    iput-object p3, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->delayStartUnit:Ljava/util/concurrent/TimeUnit;

    return-void
.end method

.method public start(I)V
    .registers 2

    return-void
.end method

.method public update(I)V
    .registers 3

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->task:Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;

    if-eqz v0, :cond_7

    .line 61
    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->update(Lorg/eclipse/jgit/lib/BatchingProgressMonitor;I)V

    :cond_7
    return-void
.end method

###### Class org.eclipse.jgit.lib.BatchingProgressMonitor.Task (org.eclipse.jgit.lib.BatchingProgressMonitor$Task)
.class Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;
.super Ljava/lang/Object;
.source "BatchingProgressMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/BatchingProgressMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Task"
.end annotation


# instance fields
.field private volatile display:Z

.field private lastPercent:I

.field private lastWork:I

.field private output:Z

.field private final taskName:Ljava/lang/String;

.field private timerFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private final totalWork:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->taskName:Ljava/lang/String;

    .line 153
    iput p2, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->totalWork:I

    const/4 p1, 0x1

    .line 154
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->display:Z

    return-void
.end method

.method private restartTimer()V
    .registers 5

    const/4 v0, 0x0

    .line 194
    iput-boolean v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->display:Z

    .line 195
    invoke-static {}, Lorg/eclipse/jgit/lib/internal/WorkQueue;->getExecutor()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    const-wide/16 v1, 0x1

    .line 196
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 195
    invoke-virtual {v0, p0, v1, v2, v3}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->timerFuture:Ljava/util/concurrent/Future;

    return-void
.end method


# virtual methods
.method delay(JLjava/util/concurrent/TimeUnit;)V
    .registers 5

    const/4 v0, 0x0

    .line 158
    iput-boolean v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->display:Z

    .line 159
    invoke-static {}, Lorg/eclipse/jgit/lib/internal/WorkQueue;->getExecutor()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2, p3}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->timerFuture:Ljava/util/concurrent/Future;

    return-void
.end method

.method end(Lorg/eclipse/jgit/lib/BatchingProgressMonitor;)V
    .registers 6

    .line 200
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->output:Z

    if-eqz v0, :cond_1a

    .line 201
    iget v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->totalWork:I

    if-nez v0, :cond_10

    .line 202
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->taskName:Ljava/lang/String;

    iget v1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->lastWork:I

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->onEndTask(Ljava/lang/String;I)V

    goto :goto_1a

    .line 204
    :cond_10
    iget v1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->lastWork:I

    mul-int/lit8 v2, v1, 0x64

    div-int/2addr v2, v0

    .line 205
    iget-object v3, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->taskName:Ljava/lang/String;

    invoke-virtual {p1, v3, v1, v0, v2}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->onEndTask(Ljava/lang/String;III)V

    .line 208
    :cond_1a
    :goto_1a
    iget-object p1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->timerFuture:Ljava/util/concurrent/Future;

    if-eqz p1, :cond_22

    const/4 v0, 0x0

    .line 209
    invoke-interface {p1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_22
    return-void
.end method

.method public run()V
    .registers 2

    const/4 v0, 0x1

    .line 164
    iput-boolean v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->display:Z

    return-void
.end method

.method update(Lorg/eclipse/jgit/lib/BatchingProgressMonitor;I)V
    .registers 7

    .line 168
    iget v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->lastWork:I

    add-int/2addr v0, p2

    iput v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->lastWork:I

    .line 170
    iget p2, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->totalWork:I

    const/4 v1, 0x1

    if-nez p2, :cond_1b

    .line 172
    iget-boolean p2, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->display:Z

    if-eqz p2, :cond_44

    .line 173
    iget-object p2, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->taskName:Ljava/lang/String;

    iget v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->lastWork:I

    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->onUpdate(Ljava/lang/String;I)V

    .line 174
    iput-boolean v1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->output:Z

    .line 175
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->restartTimer()V

    goto :goto_44

    :cond_1b
    mul-int/lit8 v0, v0, 0x64

    .line 179
    div-int/2addr v0, p2

    .line 180
    iget-boolean p2, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->display:Z

    if-eqz p2, :cond_33

    .line 181
    iget-object p2, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->taskName:Ljava/lang/String;

    iget v2, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->lastWork:I

    iget v3, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->totalWork:I

    invoke-virtual {p1, p2, v2, v3, v0}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->onUpdate(Ljava/lang/String;III)V

    .line 182
    iput-boolean v1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->output:Z

    .line 183
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->restartTimer()V

    .line 184
    iput v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->lastPercent:I

    goto :goto_44

    .line 185
    :cond_33
    iget p2, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->lastPercent:I

    if-eq v0, p2, :cond_44

    .line 186
    iget-object p2, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->taskName:Ljava/lang/String;

    iget v2, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->lastWork:I

    iget v3, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->totalWork:I

    invoke-virtual {p1, p2, v2, v3, v0}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->onUpdate(Ljava/lang/String;III)V

    .line 187
    iput-boolean v1, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->output:Z

    .line 188
    iput v0, p0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor$Task;->lastPercent:I

    :cond_44
    :goto_44
    return-void
.end method
