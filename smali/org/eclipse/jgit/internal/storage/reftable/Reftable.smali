###### Class org.eclipse.jgit.internal.storage.reftable.Reftable (org.eclipse.jgit.internal.storage.reftable.Reftable)
.class public abstract Lorg/eclipse/jgit/internal/storage/reftable/Reftable;
.super Ljava/lang/Object;
.source "Reftable.java"


# instance fields
.field protected includeDeletes:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static from(Ljava/util/Collection;)Lorg/eclipse/jgit/internal/storage/reftable/Reftable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/reftable/Reftable;"
        }
    .end annotation

    .line 38
    :try_start_0
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;-><init>()V

    const/4 v1, 0x0

    .line 39
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->setIndexObjects(Z)V

    .line 40
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->setAlignBlocks(Z)V

    .line 41
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 42
    new-instance v2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;-><init>(Ljava/io/OutputStream;)V

    .line 43
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setConfig(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v0

    .line 44
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->begin()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v0

    .line 45
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->sortAndWriteRefs(Ljava/util/Collection;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object p0

    .line 46
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->finish()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 47
    new-instance p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->from([B)Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;-><init>(Lorg/eclipse/jgit/internal/storage/io/BlockSource;)V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_32} :catch_33

    return-object p0

    :catch_33
    move-exception p0

    .line 49
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private resolve(Lorg/eclipse/jgit/lib/Ref;I)Lorg/eclipse/jgit/lib/Ref;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 260
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-nez v0, :cond_7

    return-object p1

    .line 264
    :cond_7
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, 0x0

    if-gt v1, p2, :cond_10

    return-object v2

    .line 269
    :cond_10
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-nez v0, :cond_1b

    return-object p1

    :cond_1b
    add-int/lit8 p2, p2, 0x1

    .line 274
    invoke-direct {p0, v0, p2}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->resolve(Lorg/eclipse/jgit/lib/Ref;I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p2

    if-nez p2, :cond_24

    return-object v2

    .line 278
    :cond_24
    new-instance v0, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getUpdateIndex()J

    move-result-wide v2

    invoke-direct {v0, v1, p2, v2, v3}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;J)V

    return-object v0
.end method


# virtual methods
.method public abstract allLogs()Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract allRefs()Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract byObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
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

    const/4 v0, 0x0

    .line 194
    :try_start_1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->seekRef(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_1e

    .line 195
    :try_start_5
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_17

    goto :goto_11

    :cond_10
    move-object v1, v0

    :goto_11
    if-eqz p1, :cond_16

    .line 196
    :try_start_13
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_16
    return-object v1

    :catchall_17
    move-exception v0

    if-eqz p1, :cond_1d

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_1d
    throw v0
    :try_end_1e
    .catchall {:try_start_13 .. :try_end_1e} :catchall_1e

    :catchall_1e
    move-exception p1

    if-eqz v0, :cond_27

    if-eq v0, p1, :cond_26

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    move-object p1, v0

    :cond_27
    throw p1
.end method

.method public hasId(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 240
    :try_start_1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->byObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_16

    .line 241
    :try_start_5
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_f

    if-eqz p1, :cond_e

    .line 242
    :try_start_b
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_e
    return v1

    :catchall_f
    move-exception v0

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_15
    throw v0
    :try_end_16
    .catchall {:try_start_b .. :try_end_16} :catchall_16

    :catchall_16
    move-exception p1

    if-eqz v0, :cond_1f

    if-eq v0, p1, :cond_1e

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1e
    move-object p1, v0

    :cond_1f
    throw p1
.end method

.method public abstract hasObjectMap()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public hasRef(Ljava/lang/String;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 209
    :try_start_1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->seekRef(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_16

    .line 210
    :try_start_5
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_f

    if-eqz p1, :cond_e

    .line 211
    :try_start_b
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_e
    return v1

    :catchall_f
    move-exception v0

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_15
    throw v0
    :try_end_16
    .catchall {:try_start_b .. :try_end_16} :catchall_16

    :catchall_16
    move-exception p1

    if-eqz v0, :cond_1f

    if-eq v0, p1, :cond_1e

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1e
    move-object p1, v0

    :cond_1f
    throw p1
.end method

.method public hasRefsWithPrefix(Ljava/lang/String;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 224
    :try_start_1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->seekRefsWithPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_16

    .line 225
    :try_start_5
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_f

    if-eqz p1, :cond_e

    .line 226
    :try_start_b
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_e
    return v1

    :catchall_f
    move-exception v0

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_15
    throw v0
    :try_end_16
    .catchall {:try_start_b .. :try_end_16} :catchall_16

    :catchall_16
    move-exception p1

    if-eqz v0, :cond_1f

    if-eq v0, p1, :cond_1e

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1e
    move-object p1, v0

    :cond_1f
    throw p1
.end method

.method public abstract maxUpdateIndex()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract minUpdateIndex()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public resolve(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 256
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->resolve(Lorg/eclipse/jgit/lib/Ref;I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method public seekLog(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide v0, 0x7fffffffffffffffL

    .line 165
    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->seekLog(Ljava/lang/String;J)Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    move-result-object p1

    return-object p1
.end method

.method public abstract seekLog(Ljava/lang/String;J)Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract seekRef(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract seekRefsWithPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public setIncludeDeletes(Z)V
    .registers 2

    .line 65
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;->includeDeletes:Z

    return-void
.end method
