###### Class org.eclipse.jgit.internal.storage.reftable.ReftableReflogReader (org.eclipse.jgit.internal.storage.reftable.ReftableReflogReader)
.class public Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;
.super Ljava/lang/Object;
.source "ReftableReflogReader.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/ReflogReader;


# instance fields
.field private final lock:Ljava/util/concurrent/locks/Lock;

.field private final refname:Ljava/lang/String;

.field private final reftable:Lorg/eclipse/jgit/internal/storage/reftable/Reftable;


# direct methods
.method constructor <init>(Ljava/util/concurrent/locks/Lock;Lorg/eclipse/jgit/internal/storage/reftable/Reftable;Ljava/lang/String;)V
    .registers 4

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    .line 33
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->reftable:Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    .line 34
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->refname:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getLastEntry()Lorg/eclipse/jgit/lib/ReflogEntry;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 42
    :try_start_5
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->reftable:Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->refname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->seekLog(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->next()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getReflogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;

    move-result-object v0
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_1f

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 45
    :goto_19
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_1f
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 46
    throw v0
.end method

.method public getReverseEntries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ReflogEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x7fffffff

    .line 52
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->getReverseEntries(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getReverseEntries(I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ReflogEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 80
    :try_start_5
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->reftable:Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->refname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->seekLog(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    move-result-object v0

    .line 82
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 83
    :goto_12
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->next()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v2, p1, :cond_1f

    goto :goto_27

    .line 84
    :cond_1f
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getReflogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_26
    .catchall {:try_start_5 .. :try_end_26} :catchall_2d

    goto :goto_12

    .line 89
    :cond_27
    :goto_27
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v1

    :catchall_2d
    move-exception p1

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 90
    throw p1
.end method

.method public getReverseEntry(I)Lorg/eclipse/jgit/lib/ReflogEntry;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 60
    :try_start_5
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->reftable:Lorg/eclipse/jgit/internal/storage/reftable/Reftable;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->refname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->seekLog(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    move-result-object v0

    .line 62
    :goto_d
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->next()Z

    move-result v1

    if-eqz v1, :cond_25

    if-gez p1, :cond_16

    goto :goto_25

    :cond_16
    if-nez p1, :cond_22

    .line 66
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getReflogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;

    move-result-object p1
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_2c

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :cond_22
    add-int/lit8 p1, p1, -0x1

    goto :goto_d

    :cond_25
    :goto_25
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p1, 0x0

    return-object p1

    :catchall_2c
    move-exception p1

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReflogReader;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 72
    throw p1
.end method
