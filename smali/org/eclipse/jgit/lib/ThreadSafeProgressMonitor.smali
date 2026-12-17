###### Class org.eclipse.jgit.lib.ThreadSafeProgressMonitor (org.eclipse.jgit.lib.ThreadSafeProgressMonitor)
.class public Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;
.super Ljava/lang/Object;
.source "ThreadSafeProgressMonitor.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/ProgressMonitor;


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final lock:Ljava/util/concurrent/locks/ReentrantLock;

.field private final mainThread:Ljava/lang/Thread;

.field private final pendingUpdates:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private final process:Ljava/util/concurrent/Semaphore;

.field private final workers:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 51
    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 52
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->mainThread:Ljava/lang/Thread;

    .line 53
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->workers:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 54
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->pendingUpdates:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 55
    new-instance p1, Ljava/util/concurrent/Semaphore;

    invoke-direct {p1, v0}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->process:Ljava/util/concurrent/Semaphore;

    return-void
.end method

.method private doUpdates()V
    .registers 3

    .line 130
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->pendingUpdates:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    move-result v0

    if-lez v0, :cond_e

    .line 132
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v1, v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    :cond_e
    return-void
.end method

.method private isMainThread()Z
    .registers 3

    .line 162
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->mainThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public beginTask(Ljava/lang/String;I)V
    .registers 4

    .line 69
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0, p1, p2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    return-void

    .line 70
    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public endTask()V
    .registers 2

    .line 156
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    .line 157
    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public endWorker()V
    .registers 2

    .line 95
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->workers:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-nez v0, :cond_d

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->process:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    :cond_d
    return-void
.end method

.method public isCancelled()Z
    .registers 3

    .line 145
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 147
    :try_start_5
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v0
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_11

    .line 149
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0

    :catchall_11
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 150
    throw v0
.end method

.method public pollForUpdates()V
    .registers 1

    .line 107
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->doUpdates()V

    return-void
.end method

.method public start(I)V
    .registers 3

    .line 61
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->start(I)V

    return-void

    .line 62
    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public startWorker()V
    .registers 2

    const/4 v0, 0x1

    .line 78
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->startWorkers(I)V

    return-void
.end method

.method public startWorkers(I)V
    .registers 3

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->workers:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    return-void
.end method

.method public update(I)V
    .registers 3

    .line 138
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->pendingUpdates:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndAdd(I)I

    move-result p1

    if-nez p1, :cond_d

    .line 139
    iget-object p1, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->process:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    :cond_d
    return-void
.end method

.method public waitForCompletion()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 122
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->workers:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-gtz v0, :cond_c

    .line 126
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->doUpdates()V

    return-void

    .line 123
    :cond_c
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->doUpdates()V

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->process:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->acquire()V

    goto :goto_0
.end method
