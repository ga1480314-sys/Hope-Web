###### Class org.eclipse.jgit.internal.storage.pack.DeltaWindow (org.eclipse.jgit.internal.storage.pack.DeltaWindow)
.class final Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;
.super Ljava/lang/Object;
.source "DeltaWindow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;,
        Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;
    }
.end annotation


# static fields
.field private static final NEXT_RES:Z = false

.field private static final NEXT_SRC:Z = true


# instance fields
.field private bestBase:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

.field private final bytesPerUnit:J

.field private bytesProcessed:J

.field private final config:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field private cur:I

.field private deflater:Ljava/util/zip/Deflater;

.field private deltaBuf:Ljava/lang/Object;

.field private final deltaCache:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;

.field private deltaLen:I

.field private end:I

.field private loaded:J

.field private final maxDepth:I

.field private final maxMemory:J

.field private final monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private final reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

.field private final toSearch:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ProgressMonitor;J[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;II)V
    .registers 10

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    .line 67
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaCache:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;

    .line 68
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 69
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 70
    iput-wide p5, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bytesPerUnit:J

    .line 71
    iput-object p7, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->toSearch:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 72
    iput p8, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->cur:I

    .line 73
    iput p9, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->end:I

    const-wide/16 p2, 0x0

    .line 75
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaSearchMemoryLimit()J

    move-result-wide p4

    invoke-static {p2, p3, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxMemory:J

    .line 76
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getMaxDeltaDepth()I

    move-result p2

    iput p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxDepth:I

    .line 77
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaSearchWindowSize()I

    move-result p1

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->createWindow(I)Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    return-void
.end method

.method private buffer(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    .line 373
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->buffer:[B

    if-nez v0, :cond_27

    .line 375
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->size()I

    move-result v0

    int-to-long v0, v0

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->checkLoadable(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;J)V

    .line 377
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    iget-object v2, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->buffer(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)[B

    move-result-object v0

    .line 378
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxMemory:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_25

    .line 379
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    array-length v3, v0

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    .line 380
    :cond_25
    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->buffer:[B

    :cond_27
    return-object v0
.end method

.method private cacheDelta(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V
    .registers 8

    .line 322
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaCache:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaLen:I

    invoke-virtual {v0, v1, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->canCache(ILorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)Z

    move-result p1

    if-eqz p1, :cond_4e

    .line 324
    :try_start_a
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaLen:I

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deflateBound(I)I

    move-result p1

    new-array p1, p1, [B

    .line 325
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deflater()Ljava/util/zip/Deflater;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;-><init>(Ljava/util/zip/Deflater;[B)V

    .line 326
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaBuf:Ljava/lang/Object;

    instance-of v2, v1, [B

    const/4 v3, 0x0

    if-eqz v2, :cond_2b

    .line 327
    check-cast v1, [B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaLen:I

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->write([BII)V

    goto :goto_30

    .line 329
    :cond_2b
    check-cast v1, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {v1, v0, v3}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 330
    :goto_30
    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaBuf:Ljava/lang/Object;

    .line 331
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->finish()I

    move-result v0

    .line 333
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaCache:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaLen:I

    invoke-virtual {v1, p1, v0, v2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->cache([BII)Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setCachedDelta(Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;)V

    .line 334
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaLen:I

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setCachedSize(I)V
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_46} :catch_47
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_46} :catch_47

    goto :goto_4e

    .line 336
    :catch_47
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaCache:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;

    iget p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaLen:I

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->credit(I)V

    :cond_4e
    :goto_4e
    return-void
.end method

.method private checkLoadable(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;J)V
    .registers 9

    .line 386
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxMemory:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_9

    return-void

    .line 389
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 390
    :goto_d
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxMemory:J

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    add-long/2addr v3, p2

    cmp-long v1, v1, v3

    if-ltz v1, :cond_17

    return-void

    .line 391
    :cond_17
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->clear(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)V

    if-eq v0, p1, :cond_1f

    .line 390
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    goto :goto_d

    .line 393
    :cond_1f
    new-instance p1, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;

    .line 394
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxMemory:J

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    add-long/2addr v2, p2

    .line 393
    invoke-direct {p1, v0, v1, v2, v3}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;-><init>(JJ)V

    throw p1
.end method

.method private clear(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)V
    .registers 6

    .line 175
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->index:Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;

    if-eqz v0, :cond_10

    .line 176
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    iget-object v2, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->index:Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;->getIndexSize()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    goto :goto_1d

    .line 177
    :cond_10
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->buffer:[B

    if-eqz v0, :cond_1d

    .line 178
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    iget-object v2, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->buffer:[B

    array-length v2, v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    :cond_1d
    :goto_1d
    const/4 v0, 0x0

    .line 179
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->set(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    return-void
.end method

.method private clearWindowOnTypeSwitch()V
    .registers 4

    .line 166
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->prev:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 167
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->empty()Z

    move-result v1

    if-nez v1, :cond_21

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->type()I

    move-result v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->type()I

    move-result v2

    if-eq v1, v2, :cond_21

    .line 168
    :goto_16
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    if-ne v0, v1, :cond_1b

    goto :goto_21

    .line 169
    :cond_1b
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->clear(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)V

    .line 168
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->prev:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    goto :goto_16

    :cond_21
    :goto_21
    return-void
.end method

.method private static deflateBound(I)I
    .registers 2

    add-int/lit8 v0, p0, 0x7

    shr-int/lit8 v0, v0, 0x3

    add-int/2addr v0, p0

    add-int/lit8 p0, p0, 0x3f

    shr-int/lit8 p0, p0, 0x6

    add-int/2addr v0, p0

    add-int/lit8 v0, v0, 0xb

    return v0
.end method

.method private deflater()Ljava/util/zip/Deflater;
    .registers 3

    .line 399
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deflater:Ljava/util/zip/Deflater;

    if-nez v0, :cond_12

    .line 400
    new-instance v0, Ljava/util/zip/Deflater;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getCompressionLevel()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deflater:Ljava/util/zip/Deflater;

    goto :goto_15

    .line 402
    :cond_12
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->reset()V

    .line 403
    :goto_15
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deflater:Ljava/util/zip/Deflater;

    return-object v0
.end method

.method private delta(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->size()I

    move-result v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->size()I

    move-result v1

    ushr-int/lit8 v1, v1, 0x4

    const/4 v2, 0x1

    if-ge v0, v1, :cond_10

    return v2

    .line 242
    :cond_10
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaSizeLimit(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)I

    move-result v0

    const/16 v1, 0x8

    if-gt v0, v1, :cond_19

    return v2

    .line 247
    :cond_19
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->size()I

    move-result v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->size()I

    move-result v3

    sub-int/2addr v1, v3

    if-le v1, v0, :cond_27

    return v2

    .line 252
    :cond_27
    :try_start_27
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->index(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;

    move-result-object v1
    :try_end_2b
    .catch Lorg/eclipse/jgit/errors/LargeObjectException; {:try_start_27 .. :try_end_2b} :catch_57
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2b} :catch_4c

    .line 264
    :try_start_2b
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    invoke-direct {p0, v3}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->buffer(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)[B

    move-result-object v3
    :try_end_31
    .catch Lorg/eclipse/jgit/errors/LargeObjectException; {:try_start_2b .. :try_end_31} :catch_4a

    const/16 v4, 0x2000

    if-gt v0, v4, :cond_3b

    .line 272
    :try_start_35
    new-instance v4, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;

    invoke-direct {v4, v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;-><init>(I)V

    goto :goto_40

    .line 273
    :cond_3b
    new-instance v4, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-direct {v4, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(I)V

    .line 274
    :goto_40
    invoke-virtual {v1, v4, v3, v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;->encode(Ljava/io/OutputStream;[BI)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 275
    invoke-direct {p0, p1, v4}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->selectDeltaBase(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;Ljava/io/OutputStream;)V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_49} :catch_49

    :catch_49
    :cond_49
    return v2

    :catch_4a
    const/4 p1, 0x0

    return p1

    :catch_4c
    move-exception v0

    .line 257
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result p1

    if-eqz p1, :cond_56

    return v2

    .line 259
    :cond_56
    throw v0

    :catch_57
    return v2
.end method

.method private deltaSizeLimit(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)I
    .registers 5

    .line 297
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bestBase:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    if-nez v0, :cond_18

    .line 300
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->size()I

    move-result v0

    ushr-int/lit8 v0, v0, 0x1

    .line 305
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxDepth:I

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->depth()I

    move-result p1

    sub-int/2addr v1, p1

    mul-int/2addr v0, v1

    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxDepth:I

    div-int/2addr v0, p1

    return v0

    .line 310
    :cond_18
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->depth()I

    move-result v0

    .line 311
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaLen:I

    .line 318
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxDepth:I

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->depth()I

    move-result p1

    sub-int/2addr v2, p1

    mul-int/2addr v1, v2

    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxDepth:I

    sub-int/2addr p1, v0

    div-int/2addr v1, p1

    return v1
.end method

.method private static estimateIndexSize(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)J
    .registers 5

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->buffer:[B

    if-nez v0, :cond_b

    .line 159
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->estimateSize(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)J

    move-result-wide v0

    return-wide v0

    .line 161
    :cond_b
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->buffer:[B

    array-length p0, p0

    .line 162
    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;->estimateIndexSize(I)J

    move-result-wide v0

    int-to-long v2, p0

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private static estimateSize(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)J
    .registers 3

    .line 154
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getWeight()I

    move-result p0

    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;->estimateIndexSize(I)J

    move-result-wide v0

    return-wide v0
.end method

.method private index(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    .line 352
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->index:Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;

    if-nez v0, :cond_39

    .line 354
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->estimateIndexSize(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->checkLoadable(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;J)V

    .line 357
    :try_start_b
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->buffer(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;-><init>([B)V
    :try_end_14
    .catch Ljava/lang/OutOfMemoryError; {:try_start_b .. :try_end_14} :catch_2d

    .line 364
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxMemory:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_2a

    .line 365
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;->getIndexSize()J

    move-result-wide v3

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;->getSourceSize()J

    move-result-wide v5

    sub-long/2addr v3, v5

    add-long/2addr v1, v3

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    .line 366
    :cond_2a
    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->index:Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;

    goto :goto_39

    :catch_2d
    move-exception v0

    .line 360
    new-instance v1, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;-><init>(Ljava/lang/OutOfMemoryError;)V

    .line 361
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 362
    throw v1

    :cond_39
    :goto_39
    return-object v0
.end method

.method private keepInWindow()V
    .registers 2

    .line 346
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    return-void
.end method

.method private searchInWindow()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    :goto_2
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->prev:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_a

    goto :goto_10

    .line 186
    :cond_a
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->empty()Z

    move-result v1

    if-eqz v1, :cond_54

    .line 197
    :goto_10
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bestBase:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    if-nez v0, :cond_18

    .line 198
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->keepInWindow()V

    return-void

    .line 204
    :cond_18
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 205
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 206
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 212
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setDeltaBase(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_2f

    .line 216
    :cond_2c
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setDeltaBase(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 219
    :goto_2f
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaDepth()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    .line 220
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setDeltaDepth(I)V

    .line 221
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearReuseAsIs()V

    .line 222
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->cacheDelta(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    .line 224
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxDepth:I

    if-ge v3, v0, :cond_4f

    .line 228
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bestBase:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->makeNext(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)V

    .line 229
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bestBase:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 232
    :cond_4f
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bestBase:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 233
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaBuf:Ljava/lang/Object;

    return-void

    .line 188
    :cond_54
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->delta(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)Z

    move-result v1

    if-eqz v1, :cond_5b

    goto :goto_2

    .line 190
    :cond_5b
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bestBase:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 191
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaBuf:Ljava/lang/Object;

    return-void
.end method

.method private selectDeltaBase(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;Ljava/io/OutputStream;)V
    .registers 3

    .line 283
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bestBase:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 285
    instance-of p1, p2, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;

    if-eqz p1, :cond_11

    .line 286
    check-cast p2, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;

    .line 287
    iget-object p1, p2, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;->buf:[B

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaBuf:Ljava/lang/Object;

    .line 288
    iget p1, p2, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;->cnt:I

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaLen:I

    goto :goto_1c

    .line 290
    :cond_11
    check-cast p2, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    .line 291
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaBuf:Ljava/lang/Object;

    .line 292
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->length()J

    move-result-wide p1

    long-to-int p1, p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deltaLen:I

    :goto_1c
    return-void
.end method


# virtual methods
.method declared-synchronized remaining()Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;
    .registers 7

    monitor-enter p0

    .line 81
    :try_start_1
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->end:I

    .line 82
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->cur:I
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_5b

    sub-int v1, v0, v1

    ushr-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    if-nez v1, :cond_e

    .line 84
    monitor-exit p0

    return-object v2

    :cond_e
    sub-int v1, v0, v1

    .line 87
    :try_start_10
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->toSearch:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v3

    add-int/lit8 v4, v1, 0x1

    :goto_1a
    if-lt v4, v0, :cond_47

    .line 95
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->toSearch:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    iget v5, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->cur:I

    aget-object v4, v4, v5

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v4

    if-eq v3, v4, :cond_45

    add-int/lit8 v1, v1, -0x1

    .line 98
    :goto_2a
    iget v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->cur:I

    if-lt v4, v1, :cond_2f

    goto :goto_45

    .line 99
    :cond_2f
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->toSearch:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    aget-object v4, v4, v1

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v4

    if-eq v3, v4, :cond_42

    .line 100
    new-instance v2, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v2, v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;-><init>(II)V
    :try_end_40
    .catchall {:try_start_10 .. :try_end_40} :catchall_5b

    monitor-exit p0

    return-object v2

    :cond_42
    add-int/lit8 v1, v1, -0x1

    goto :goto_2a

    .line 103
    :cond_45
    :goto_45
    monitor-exit p0

    return-object v2

    .line 91
    :cond_47
    :try_start_47
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->toSearch:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v5

    if-eq v3, v5, :cond_58

    .line 92
    new-instance v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    invoke-direct {v1, v4, v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;-><init>(II)V
    :try_end_56
    .catchall {:try_start_47 .. :try_end_56} :catchall_5b

    monitor-exit p0

    return-object v1

    :cond_58
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :catchall_5b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method search()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    :goto_0
    :try_start_0
    monitor-enter p0
    :try_end_1
    .catchall {:try_start_0 .. :try_end_1} :catchall_8e

    .line 118
    :try_start_1
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->end:I

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->cur:I

    if-gt v0, v1, :cond_10

    .line 119
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_8b

    .line 148
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deflater:Ljava/util/zip/Deflater;

    if-eqz v0, :cond_f

    .line 149
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    :cond_f
    return-void

    .line 120
    :cond_10
    :try_start_10
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->toSearch:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->cur:I

    aget-object v0, v0, v1

    .line 117
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_10 .. :try_end_19} :catchall_8b

    .line 122
    :try_start_19
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxMemory:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_42

    .line 123
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->clear(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)V

    .line 124
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->estimateSize(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)J

    move-result-wide v1

    .line 125
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 126
    :goto_2e
    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->maxMemory:J

    iget-wide v6, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->loaded:J

    add-long/2addr v6, v1

    cmp-long v4, v4, v6

    if-gez v4, :cond_42

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    if-ne v3, v4, :cond_3c

    goto :goto_42

    .line 127
    :cond_3c
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->clear(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)V

    .line 126
    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    goto :goto_2e

    .line 129
    :cond_42
    :goto_42
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->set(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    .line 130
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->clearWindowOnTypeSwitch()V

    .line 132
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v1

    if-nez v1, :cond_86

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->res:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->doNotAttemptDelta()Z

    move-result v1

    if-eqz v1, :cond_5f

    goto :goto_86

    .line 139
    :cond_5f
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bytesPerUnit:J

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bytesProcessed:J

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getWeight()I

    move-result v0

    int-to-long v5, v0

    add-long/2addr v3, v5

    iput-wide v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bytesProcessed:J

    cmp-long v0, v1, v3

    if-gtz v0, :cond_81

    .line 140
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bytesPerUnit:J

    div-long/2addr v3, v0

    long-to-int v0, v3

    .line 141
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v1, v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 142
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bytesProcessed:J

    int-to-long v3, v0

    iget-wide v5, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bytesPerUnit:J

    mul-long/2addr v3, v5

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->bytesProcessed:J

    .line 144
    :cond_81
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->searchInWindow()V

    goto/16 :goto_0

    .line 136
    :cond_86
    :goto_86
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->keepInWindow()V
    :try_end_89
    .catchall {:try_start_19 .. :try_end_89} :catchall_8e

    goto/16 :goto_0

    :catchall_8b
    move-exception v0

    .line 117
    :try_start_8c
    monitor-exit p0
    :try_end_8d
    .catchall {:try_start_8c .. :try_end_8d} :catchall_8b

    :try_start_8d
    throw v0
    :try_end_8e
    .catchall {:try_start_8d .. :try_end_8e} :catchall_8e

    :catchall_8e
    move-exception v0

    .line 148
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->deflater:Ljava/util/zip/Deflater;

    if-eqz v1, :cond_96

    .line 149
    invoke-virtual {v1}, Ljava/util/zip/Deflater;->end()V

    .line 150
    :cond_96
    throw v0
.end method

.method declared-synchronized tryStealWork(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)Z
    .registers 4

    monitor-enter p0

    .line 107
    :try_start_1
    iget v0, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->cur:I

    if-le v0, v1, :cond_15

    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->end:I

    iget v1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    if-gt v0, v1, :cond_e

    goto :goto_15

    .line 109
    :cond_e
    iget p1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->end:I
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_18

    .line 110
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 108
    :cond_15
    :goto_15
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :catchall_18
    move-exception p1

    monitor-exit p0

    throw p1
.end method

###### Class org.eclipse.jgit.internal.storage.pack.DeltaWindow.ArrayStream (org.eclipse.jgit.internal.storage.pack.DeltaWindow$ArrayStream)
.class final Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;
.super Ljava/io/OutputStream;
.source "DeltaWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ArrayStream"
.end annotation


# instance fields
.field final buf:[B

.field cnt:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 461
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 462
    new-array p1, p1, [B

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;->buf:[B

    return-void
.end method


# virtual methods
.method public write(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 467
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;->cnt:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;->buf:[B

    array-length v2, v1

    if-eq v0, v2, :cond_f

    add-int/lit8 v2, v0, 0x1

    .line 469
    iput v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;->cnt:I

    int-to-byte p1, p1

    aput-byte p1, v1, v0

    return-void

    .line 468
    :cond_f
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method public write([BII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 474
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;->buf:[B

    array-length v1, v0

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;->cnt:I

    sub-int/2addr v1, v2

    if-gt p3, v1, :cond_11

    .line 476
    invoke-static {p1, p2, v0, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 477
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;->cnt:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ArrayStream;->cnt:I

    return-void

    .line 475
    :cond_11
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

###### Class org.eclipse.jgit.internal.storage.pack.DeltaWindow.ZipStream (org.eclipse.jgit.internal.storage.pack.DeltaWindow$ZipStream)
.class final Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;
.super Ljava/io/OutputStream;
.source "DeltaWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ZipStream"
.end annotation


# instance fields
.field private final deflater:Ljava/util/zip/Deflater;

.field private outPtr:I

.field private final zbuf:[B


# direct methods
.method constructor <init>(Ljava/util/zip/Deflater;[B)V
    .registers 3

    .line 413
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 414
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->deflater:Ljava/util/zip/Deflater;

    .line 415
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->zbuf:[B

    return-void
.end method


# virtual methods
.method finish()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 419
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    .line 421
    :goto_5
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->outPtr:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->zbuf:[B

    array-length v2, v1

    if-eq v0, v2, :cond_2d

    .line 424
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->deflater:Ljava/util/zip/Deflater;

    array-length v3, v1

    sub-int/2addr v3, v0

    invoke-virtual {v2, v1, v0, v3}, Ljava/util/zip/Deflater;->deflate([BII)I

    move-result v0

    if-nez v0, :cond_27

    .line 426
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 427
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->outPtr:I

    return v0

    .line 428
    :cond_21
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    .line 430
    :cond_27
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->outPtr:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->outPtr:I

    goto :goto_5

    .line 422
    :cond_2d
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public write(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 453
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 436
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/Deflater;->setInput([BII)V

    .line 438
    :goto_5
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->outPtr:I

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->zbuf:[B

    array-length p3, p2

    if-eq p1, p3, :cond_2b

    .line 441
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->deflater:Ljava/util/zip/Deflater;

    array-length v0, p2

    sub-int/2addr v0, p1

    invoke-virtual {p3, p2, p1, v0}, Ljava/util/zip/Deflater;->deflate([BII)I

    move-result p1

    if-nez p1, :cond_25

    .line 443
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {p1}, Ljava/util/zip/Deflater;->needsInput()Z

    move-result p1

    if-eqz p1, :cond_1f

    return-void

    .line 445
    :cond_1f
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    .line 447
    :cond_25
    iget p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->outPtr:I

    add-int/2addr p2, p1

    iput p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow$ZipStream;->outPtr:I

    goto :goto_5

    .line 439
    :cond_2b
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method
