###### Class org.eclipse.jgit.internal.storage.pack.ThreadSafeDeltaCache (org.eclipse.jgit.internal.storage.pack.ThreadSafeDeltaCache)
.class Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;
.super Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;
.source "ThreadSafeDeltaCache.java"


# instance fields
.field private final lock:Ljava/util/concurrent/locks/ReentrantLock;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/storage/pack/PackConfig;)V
    .registers 2

    .line 21
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;)V

    .line 22
    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method


# virtual methods
.method cache([BII)Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;
    .registers 5

    .line 47
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->resize([BI)[B

    move-result-object p1

    .line 48
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 50
    :try_start_9
    invoke-super {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->cache([BII)Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    move-result-object p1
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_13

    .line 52
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p1

    :catchall_13
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 53
    throw p1
.end method

.method canCache(ILorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)Z
    .registers 5

    .line 27
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 29
    :try_start_5
    invoke-super {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->canCache(ILorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)Z

    move-result p1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_f

    .line 31
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return p1

    :catchall_f
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 32
    throw p1
.end method

.method credit(I)V
    .registers 3

    .line 37
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 39
    :try_start_5
    invoke-super {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->credit(I)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_e

    .line 41
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_e
    move-exception p1

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 42
    throw p1
.end method
