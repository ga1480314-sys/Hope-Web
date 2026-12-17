###### Class org.eclipse.jgit.internal.storage.reftable.ReftableDatabase (org.eclipse.jgit.internal.storage.reftable.ReftableDatabase)
.class public abstract Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;
.super Ljava/lang/Object;
.source "ReftableDatabase.java"


# instance fields
.field private final lock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mergedTables:Lorg/eclipse/jgit/internal/storage/reftable/Reftable;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>(Z)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method

.method private reader()Lorg/eclipse/jgit/internal/storage/reftable/Reftable;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->isLocked()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 157
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->mergedTables:Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    if-nez v0, :cond_12

    .line 158
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->openMergedReftable()Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->mergedTables:Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    .line 160
    :cond_12
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->mergedTables:Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    return-object v0

    .line 154
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "must hold lock to access merged table"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static toCommand(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/transport/ReceiveCommand;
    .registers 6

    .line 93
    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->toId(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 94
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->toId(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz p0, :cond_f

    .line 95
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_13

    :cond_f
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_13
    if-eqz p0, :cond_56

    .line 97
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v3

    if-eqz v3, :cond_56

    if-eqz p1, :cond_45

    .line 99
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 100
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p0

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    .line 101
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    .line 100
    invoke-static {p0, p1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->link(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object p0

    return-object p0

    .line 105
    :cond_38
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p0

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->unlink(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object p0

    return-object p0

    .line 108
    :cond_45
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p0

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    .line 109
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 108
    invoke-static {p0, p1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->unlink(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object p0

    return-object p0

    :cond_56
    if-eqz p1, :cond_99

    .line 112
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v3

    if-eqz v3, :cond_99

    if-eqz p0, :cond_88

    .line 114
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v1

    if-eqz v1, :cond_7b

    .line 115
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p0

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    .line 116
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    .line 115
    invoke-static {p0, p1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->link(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object p0

    return-object p0

    .line 119
    :cond_7b
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p0

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    .line 118
    invoke-static {v0, p0, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->link(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object p0

    return-object p0

    .line 121
    :cond_88
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    .line 122
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    .line 121
    invoke-static {p0, p1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->link(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object p0

    return-object p0

    .line 125
    :cond_99
    new-instance p0, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-direct {p0, v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    return-object p0
.end method

.method private static toId(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 1

    if-eqz p0, :cond_9

    .line 130
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    if-eqz p0, :cond_9

    return-object p0

    .line 135
    :cond_9
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public clearCache()V
    .registers 3

    .line 360
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v0, 0x0

    .line 362
    :try_start_6
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->mergedTables:Lorg/eclipse/jgit/internal/storage/reftable/Reftable;
    :try_end_8
    .catchall {:try_start_6 .. :try_end_8} :catchall_e

    .line 364
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_e
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 365
    throw v0
.end method

.method public exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 226
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 228
    :try_start_5
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->reader()Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    move-result-object v0

    .line 229
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    if-eqz p1, :cond_19

    .line 230
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 231
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->resolve(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_1f

    .line 235
    :cond_19
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p1

    :catchall_1f
    move-exception p1

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 236
    throw p1
.end method

.method public getLock()Ljava/util/concurrent/locks/ReentrantLock;
    .registers 2

    .line 143
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object v0
.end method

.method public getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 79
    :try_start_5
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->reader()Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;-><init>(Ljava/util/concurrent/locks/Lock;Lorg/eclipse/jgit/internal/storage/reftable/Reftable;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_16

    .line 81
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :catchall_16
    move-exception p1

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 82
    throw p1
.end method

.method public getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 251
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 253
    :try_start_a
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->reader()Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    move-result-object v1
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_5b

    const/4 v2, 0x0

    :try_start_f
    const-string v3, ""

    .line 254
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->allRefs()Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object p1

    goto :goto_20

    .line 255
    :cond_1c
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->seekRefsWithPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object p1
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_51

    .line 256
    :cond_20
    :goto_20
    :try_start_20
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v3
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_49

    if-nez v3, :cond_35

    if-eqz p1, :cond_2b

    .line 262
    :try_start_28
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_51

    .line 264
    :cond_2b
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 267
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 257
    :cond_35
    :try_start_35
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->resolve(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    if-eqz v3, :cond_20

    .line 258
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    if-eqz v4, :cond_20

    .line 259
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_48
    .catchall {:try_start_35 .. :try_end_48} :catchall_49

    goto :goto_20

    :catchall_49
    move-exception v0

    move-object v2, v0

    if-eqz p1, :cond_50

    .line 262
    :try_start_4d
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_50
    throw v2
    :try_end_51
    .catchall {:try_start_4d .. :try_end_51} :catchall_51

    :catchall_51
    move-exception p1

    if-eqz v2, :cond_5a

    if-eq v2, p1, :cond_59

    :try_start_56
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_59
    move-object p1, v2

    :cond_5a
    throw p1
    :try_end_5b
    .catchall {:try_start_56 .. :try_end_5b} :catchall_5b

    :catchall_5b
    move-exception p1

    .line 264
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 265
    throw p1
.end method

.method public getRefsByPrefixWithExclusions(Ljava/lang/String;Ljava/util/Set;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 281
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 282
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 284
    :cond_b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 285
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 287
    :try_start_15
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->reader()Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    move-result-object v1

    .line 289
    invoke-interface {p2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/stream/Stream;->sorted()Ljava/util/stream/Stream;

    move-result-object p2

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 290
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_3c
    .catchall {:try_start_15 .. :try_end_3c} :catchall_bd

    goto :goto_3e

    :cond_3d
    move-object v2, v3

    :goto_3e
    :try_start_3e
    const-string v4, ""

    .line 291
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4b

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->allRefs()Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object p1

    goto :goto_4f

    :cond_4b
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->seekRefsWithPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object p1
    :try_end_4f
    .catchall {:try_start_3e .. :try_end_4f} :catchall_b3

    .line 292
    :cond_4f
    :goto_4f
    :try_start_4f
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v4
    :try_end_53
    .catchall {:try_start_4f .. :try_end_53} :catchall_ab

    if-nez v4, :cond_64

    if-eqz p1, :cond_5a

    .line 310
    :try_start_57
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_b3

    .line 312
    :cond_5a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 315
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 293
    :cond_64
    :try_start_64
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->resolve(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    if-eqz v4, :cond_4f

    .line 294
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    if-nez v5, :cond_75

    goto :goto_4f

    .line 299
    :cond_75
    :goto_75
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_97

    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_97

    .line 300
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    if-gtz v5, :cond_90

    goto :goto_97

    .line 301
    :cond_90
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_75

    :cond_97
    :goto_97
    if-eqz v2, :cond_a7

    .line 304
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a7

    .line 305
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->seekPastPrefix(Ljava/lang/String;)V

    goto :goto_4f

    .line 308
    :cond_a7
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_aa
    .catchall {:try_start_64 .. :try_end_aa} :catchall_ab

    goto :goto_4f

    :catchall_ab
    move-exception p2

    move-object v3, p2

    if-eqz p1, :cond_b2

    .line 310
    :try_start_af
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_b2
    throw v3
    :try_end_b3
    .catchall {:try_start_af .. :try_end_b3} :catchall_b3

    :catchall_b3
    move-exception p1

    if-eqz v3, :cond_bc

    if-eq v3, p1, :cond_bb

    :try_start_b8
    invoke-virtual {v3, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_bb
    move-object p1, v3

    :cond_bc
    throw p1
    :try_end_bd
    .catchall {:try_start_b8 .. :try_end_bd} :catchall_bd

    :catchall_bd
    move-exception p1

    .line 312
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 313
    throw p1
.end method

.method public getTipsWithSha1(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ")",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 343
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 345
    :try_start_5
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->reader()Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->byObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object p1

    .line 346
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 347
    :goto_12
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v1
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_26

    if-nez v1, :cond_1e

    .line 352
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    .line 348
    :cond_1e
    :try_start_1e
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_25
    .catchall {:try_start_1e .. :try_end_25} :catchall_26

    goto :goto_12

    :catchall_26
    move-exception p1

    .line 352
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 353
    throw p1
.end method

.method public hasFastTipsWithSha1()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 323
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 325
    :try_start_5
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->reader()Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->hasObjectMap()Z

    move-result v0
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_13

    .line 327
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0

    :catchall_13
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 328
    throw v0
.end method

.method public isNameConflicting(Ljava/lang/String;Ljava/util/TreeSet;Ljava/util/Set;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/TreeSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 180
    :try_start_5
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->reader()Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    move-result-object v0

    const/16 v1, 0x2f

    .line 183
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    :goto_f
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-gtz v2, :cond_68

    .line 194
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 195
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->seekRefsWithPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object v0

    .line 196
    :cond_28
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v5

    if-nez v5, :cond_59

    .line 202
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/TreeSet;->ceiling(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_53

    .line 203
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1
    :try_end_4b
    .catchall {:try_start_5 .. :try_end_4b} :catchall_86

    if-eqz p1, :cond_53

    .line 208
    :cond_4d
    :goto_4d
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v4

    :cond_53
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v3

    .line 197
    :cond_59
    :try_start_59
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v5

    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_28

    goto :goto_4d

    .line 185
    :cond_68
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 186
    invoke-interface {p3, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7f

    .line 187
    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->hasRef(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4d

    invoke-virtual {p2, v3}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7f

    goto :goto_4d

    :cond_7f
    add-int/lit8 v2, v2, -0x1

    .line 190
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v2
    :try_end_85
    .catchall {:try_start_59 .. :try_end_85} :catchall_86

    goto :goto_f

    :catchall_86
    move-exception p1

    .line 208
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 209
    throw p1
.end method

.method public nextUpdateIndex()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 63
    :try_start_5
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->reader()Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->maxUpdateIndex()J

    move-result-wide v0
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_16

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    .line 65
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-wide v0

    :catchall_16
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 66
    throw v0
.end method

.method protected abstract openMergedReftable()Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
