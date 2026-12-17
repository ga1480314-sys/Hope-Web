###### Class org.eclipse.jgit.lib.ObjectDatabase (org.eclipse.jgit.lib.ObjectDatabase)
.class public abstract Lorg/eclipse/jgit/lib/ObjectDatabase;
.super Ljava/lang/Object;
.source "ObjectDatabase.java"


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract close()V
.end method

.method public create()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public exists()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 92
    :try_start_1
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectDatabase;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_16

    .line 93
    :try_start_5
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_f

    if-eqz v1, :cond_e

    .line 94
    :try_start_b
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_e
    return p1

    :catchall_f
    move-exception v0

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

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

.method public newCachedDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;
    .registers 1

    return-object p0
.end method

.method public abstract newInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
.end method

.method public abstract newReader()Lorg/eclipse/jgit/lib/ObjectReader;
.end method

.method public open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, -0x1

    .line 113
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/lib/ObjectDatabase;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method public open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 142
    :try_start_1
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectDatabase;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_16

    .line 143
    :try_start_5
    invoke-virtual {v1, p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_f

    if-eqz v1, :cond_e

    .line 144
    :try_start_b
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_e
    return-object p1

    :catchall_f
    move-exception v0

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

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
