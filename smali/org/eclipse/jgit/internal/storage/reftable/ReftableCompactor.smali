###### Class org.eclipse.jgit.internal.storage.reftable.ReftableCompactor (org.eclipse.jgit.internal.storage.reftable.ReftableCompactor)
.class public Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;
.super Ljava/lang/Object;
.source "ReftableCompactor.java"


# instance fields
.field private includeDeletes:Z

.field private reflogExpireMaxUpdateIndex:J

.field private reflogExpireMinUpdateIndex:J

.field private reflogExpireOldestReflogTimeMillis:J

.field private stats:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

.field private final tables:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;",
            ">;"
        }
    .end annotation
.end field

.field private final writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 4

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->tables:Ljava/util/ArrayDeque;

    const-wide/16 v0, 0x0

    .line 42
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->reflogExpireMinUpdateIndex:J

    const-wide v0, 0x7fffffffffffffffL

    .line 43
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->reflogExpireMaxUpdateIndex:J

    .line 55
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    return-void
.end method

.method private mergeLogs(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->reflogExpireOldestReflogTimeMillis:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-nez v0, :cond_c

    return-void

    :cond_c
    const/4 v0, 0x0

    .line 189
    :try_start_d
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->allLogs()Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    move-result-object p1
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_71

    .line 190
    :cond_11
    :goto_11
    :try_start_11
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->next()Z

    move-result v1
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_6a

    if-nez v1, :cond_1d

    if-eqz p1, :cond_1c

    .line 216
    :try_start_19
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_71

    :cond_1c
    return-void

    .line 191
    :cond_1d
    :try_start_1d
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getUpdateIndex()J

    move-result-wide v3

    .line 192
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->reflogExpireMaxUpdateIndex:J

    cmp-long v1, v3, v1

    if-gtz v1, :cond_11

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->reflogExpireMinUpdateIndex:J

    cmp-long v1, v3, v1

    if-gez v1, :cond_2e

    goto :goto_11

    .line 196
    :cond_2e
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getRefName()Ljava/lang/String;

    move-result-object v2

    .line 197
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getReflogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;

    move-result-object v1

    if-nez v1, :cond_42

    .line 199
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->includeDeletes:Z

    if-eqz v1, :cond_11

    .line 200
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-virtual {v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->deleteLog(Ljava/lang/String;J)V

    goto :goto_11

    .line 205
    :cond_42
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getWho()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v5

    .line 206
    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    iget-wide v8, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->reflogExpireOldestReflogTimeMillis:J

    cmp-long v6, v6, v8

    if-ltz v6, :cond_11

    .line 207
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 211
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    .line 212
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    .line 213
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getComment()Ljava/lang/String;

    move-result-object v9

    move-object v1, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    .line 207
    invoke-virtual/range {v1 .. v8}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeLog(Ljava/lang/String;JLorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V
    :try_end_69
    .catchall {:try_start_1d .. :try_end_69} :catchall_6a

    goto :goto_11

    :catchall_6a
    move-exception v0

    if-eqz p1, :cond_70

    .line 216
    :try_start_6d
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->close()V

    :cond_70
    throw v0
    :try_end_71
    .catchall {:try_start_6d .. :try_end_71} :catchall_71

    :catchall_71
    move-exception p1

    if-eqz v0, :cond_7a

    if-eq v0, p1, :cond_79

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_79
    move-object p1, v0

    :cond_7a
    throw p1
.end method

.method private mergeRefs(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 177
    :try_start_1
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->allRefs()Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_2a

    .line 178
    :goto_5
    :try_start_5
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_23

    if-nez v1, :cond_11

    if-eqz p1, :cond_10

    .line 181
    :try_start_d
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_2a

    :cond_10
    return-void

    .line 179
    :cond_11
    :try_start_11
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getUpdateIndex()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeRef(Lorg/eclipse/jgit/lib/Ref;J)V
    :try_end_22
    .catchall {:try_start_11 .. :try_end_22} :catchall_23

    goto :goto_5

    :catchall_23
    move-exception v0

    if-eqz p1, :cond_29

    .line 181
    :try_start_26
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_29
    throw v0
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2a

    :catchall_2a
    move-exception p1

    if-eqz v0, :cond_33

    if-eq v0, p1, :cond_32

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_32
    move-object p1, v0

    :cond_33
    throw p1
.end method


# virtual methods
.method public addAll(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    .line 143
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->tables:Ljava/util/ArrayDeque;

    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_4
.end method

.method public compact()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->tables:Ljava/util/ArrayDeque;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;-><init>(Ljava/util/List;)V

    .line 155
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->includeDeletes:Z

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->setIncludeDeletes(Z)V

    .line 157
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->maxUpdateIndex()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 158
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->minUpdateIndex()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 160
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->begin()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 161
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->mergeRefs(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V

    .line 162
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->mergeLogs(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V

    .line 163
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->finish()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 164
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->stats:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    return-void
.end method

.method public getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;
    .registers 2

    .line 173
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->stats:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    return-object v0
.end method

.method public setConfig(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;
    .registers 3

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->writer:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setConfig(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    return-object p0
.end method

.method public setIncludeDeletes(Z)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;
    .registers 2

    .line 80
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->includeDeletes:Z

    return-object p0
.end method

.method public setReflogExpireMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;
    .registers 3

    .line 112
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->reflogExpireMaxUpdateIndex:J

    return-object p0
.end method

.method public setReflogExpireMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;
    .registers 3

    .line 96
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->reflogExpireMinUpdateIndex:J

    return-object p0
.end method

.method public setReflogExpireOldestReflogTimeMillis(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;
    .registers 3

    .line 127
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->reflogExpireOldestReflogTimeMillis:J

    return-object p0
.end method
