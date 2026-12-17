###### Class org.eclipse.jgit.internal.storage.file.WindowCursor (org.eclipse.jgit.internal.storage.file.WindowCursor)
.class final Lorg/eclipse/jgit/internal/storage/file/WindowCursor;
.super Lorg/eclipse/jgit/lib/ObjectReader;
.source "WindowCursor.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;


# instance fields
.field private baseCache:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;

.field private final createdFromInserter:Lorg/eclipse/jgit/lib/ObjectInserter;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end field

.field final db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

.field private inf:Ljava/util/zip/Inflater;

.field final tempId:[B

.field private window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;)V
    .registers 3

    .line 61
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectReader;-><init>()V

    const/16 v0, 0x14

    new-array v0, v0, [B

    .line 48
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->tempId:[B

    .line 62
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    const/4 p1, 0x0

    .line 63
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->createdFromInserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    .line 64
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->getStreamFileThreshold()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->streamFileThreshold:I

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;)V
    .registers 4
    .param p2    # Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 67
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectReader;-><init>()V

    const/16 v0, 0x14

    new-array v0, v0, [B

    .line 48
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->tempId:[B

    .line 69
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    .line 70
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->createdFromInserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    .line 71
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->getStreamFileThreshold()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->streamFileThreshold:I

    return-void
.end method

.method private prepareInflater()V
    .registers 2

    .line 311
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    if-nez v0, :cond_b

    .line 312
    invoke-static {}, Lorg/eclipse/jgit/lib/InflaterCache;->get()Ljava/util/zip/Inflater;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    goto :goto_e

    .line 314
    :cond_b
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->reset()V

    :goto_e
    return-void
.end method


# virtual methods
.method public close()V
    .registers 3

    const/4 v0, 0x0

    .line 345
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    .line 346
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->baseCache:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;

    .line 348
    :try_start_5
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    invoke-static {v1}, Lorg/eclipse/jgit/lib/InflaterCache;->release(Ljava/util/zip/Inflater;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_d

    .line 350
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    return-void

    :catchall_d
    move-exception v1

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    .line 351
    throw v1
.end method

.method copy(Lorg/eclipse/jgit/internal/storage/file/Pack;J[BII)I
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    iget-wide v0, p1, Lorg/eclipse/jgit/internal/storage/file/Pack;->length:J

    move v8, p6

    :goto_3
    if-lez v8, :cond_1c

    cmp-long v2, p2, v0

    if-ltz v2, :cond_a

    goto :goto_1c

    .line 226
    :cond_a
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->pin(Lorg/eclipse/jgit/internal/storage/file/Pack;J)V

    .line 227
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    move-wide v3, p2

    move-object v5, p4

    move v6, p5

    move v7, v8

    invoke-virtual/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->copy(J[BII)I

    move-result v2

    int-to-long v3, v2

    add-long/2addr p2, v3

    add-int/2addr p5, v2

    sub-int/2addr v8, v2

    goto :goto_3

    :cond_1c
    :goto_1c
    sub-int/2addr p6, v8

    return p6
.end method

.method public copyObjectAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;
        }
    .end annotation

    .line 187
    check-cast p2, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;

    .line 188
    iget-object v0, p2, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    invoke-virtual {v0, p1, p2, p3, p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->copyAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;ZLorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    return-void
.end method

.method copyPackAsIs(Lorg/eclipse/jgit/internal/storage/file/Pack;JLorg/eclipse/jgit/internal/storage/pack/PackOutputStream;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x20

    sub-long/2addr p2, v0

    const-wide/16 v0, 0xc

    :goto_5
    const-wide/16 v2, 0x0

    cmp-long v2, v2, p2

    if-ltz v2, :cond_c

    return-void

    .line 247
    :cond_c
    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->pin(Lorg/eclipse/jgit/internal/storage/file/Pack;J)V

    .line 249
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    iget-wide v2, v2, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->start:J

    sub-long v2, v0, v2

    long-to-int v2, v2

    .line 250
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->size()I

    move-result v3

    sub-int/2addr v3, v2

    int-to-long v2, v3

    invoke-static {v2, v3, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 251
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    invoke-virtual {v3, p4, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->write(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;JI)V

    int-to-long v2, v2

    add-long/2addr v0, v2

    sub-long/2addr p2, v2

    goto :goto_5
.end method

.method public copyPackAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/CachedPack;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    check-cast p2, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;

    invoke-virtual {p2, p1, p0}, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->copyAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    return-void
.end method

.method public getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getPacks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_12

    const/4 v0, 0x0

    return-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 90
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getBitmapIndex()Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 92
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)V

    return-object v0
.end method

.method public getCachedPacksAndUpdate(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)Ljava/util/Collection;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;",
            ")",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPack;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getPacks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_15

    .line 107
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 101
    :cond_15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 102
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getBitmapIndex()Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    move-result-object v2

    .line 103
    invoke-interface {p1, v2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->removeAllOrNone(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 105
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;-><init>(Ljava/util/List;)V

    .line 104
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getCreatedFromInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 335
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->createdFromInserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    return-object v0
.end method

.method getDeltaBaseCache()Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;
    .registers 2

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->baseCache:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;

    if-nez v0, :cond_b

    .line 76
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->baseCache:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;

    .line 77
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->baseCache:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;

    return-object v0
.end method

.method public getObjectSize(Lorg/eclipse/jgit/lib/AnyObjectId;I)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getObjectSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_29

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1f

    .line 158
    new-instance p2, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 159
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType2:Ljava/lang/String;

    .line 158
    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p2

    .line 160
    :cond_1f
    new-instance v0, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v0

    :cond_29
    return-wide v0
.end method

.method public getShallowCommits()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getShallowCommits()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method

.method inflate(Lorg/eclipse/jgit/internal/storage/file/Pack;J[BZ)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 280
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->prepareInflater()V

    .line 281
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->pin(Lorg/eclipse/jgit/internal/storage/file/Pack;J)V

    .line 282
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v0, p2, p3, v1}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->setInput(JLjava/util/zip/Inflater;)I

    move-result v0

    int-to-long v0, v0

    add-long/2addr p2, v0

    const/4 v0, 0x0

    .line 284
    :goto_11
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    array-length v2, p4

    sub-int/2addr v2, v0

    invoke-virtual {v1, p4, v0, v2}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v1

    add-int/2addr v0, v1

    .line 286
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v2}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_47

    if-eqz p5, :cond_28

    array-length v2, p4

    if-ne v0, v2, :cond_28

    goto :goto_47

    .line 288
    :cond_28
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v2}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 289
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->pin(Lorg/eclipse/jgit/internal/storage/file/Pack;J)V

    .line 290
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v1, p2, p3, v2}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->setInput(JLjava/util/zip/Inflater;)I

    move-result v1

    int-to-long v1, v1

    add-long/2addr p2, v1

    goto :goto_11

    :cond_3e
    if-eqz v1, :cond_41

    goto :goto_11

    .line 292
    :cond_41
    new-instance p1, Ljava/util/zip/DataFormatException;

    invoke-direct {p1}, Ljava/util/zip/DataFormatException;-><init>()V

    throw p1

    :cond_47
    :goto_47
    return v0
.end method

.method inflater()Ljava/util/zip/Inflater;
    .registers 2

    .line 306
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->prepareInflater()V

    .line 307
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inf:Ljava/util/zip/Inflater;

    return-object v0
.end method

.method public newObjectToPack(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;
    .registers 4

    .line 168
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V

    return-object v0
.end method

.method public bridge synthetic newObjectToPack(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->newObjectToPack(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;

    move-result-object p1

    return-object p1
.end method

.method public newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 3

    .line 83
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;)V

    return-object v0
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

    .line 132
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->openObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    const/4 v1, -0x1

    if-nez v0, :cond_25

    if-ne p2, v1, :cond_1b

    .line 135
    new-instance p2, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 136
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType2:Ljava/lang/String;

    .line 135
    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p2

    .line 137
    :cond_1b
    new-instance v0, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v0

    :cond_25
    if-eq p2, v1, :cond_38

    .line 139
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getType()I

    move-result v1

    if-ne v1, p2, :cond_2e

    goto :goto_38

    .line 140
    :cond_2e
    new-instance v0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v0

    :cond_38
    :goto_38
    return-object v0
.end method

.method pin(Lorg/eclipse/jgit/internal/storage/file/Pack;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 319
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    if-eqz v0, :cond_a

    .line 320
    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->contains(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Z

    move-result v0

    if-nez v0, :cond_13

    :cond_a
    const/4 v0, 0x0

    .line 326
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    .line 327
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->get(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    :cond_13
    return-void
.end method

.method quickCopy(Lorg/eclipse/jgit/internal/storage/file/Pack;JJ)Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 298
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->pin(Lorg/eclipse/jgit/internal/storage/file/Pack;J)V

    .line 299
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    instance-of v1, v0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;

    if-eqz v1, :cond_18

    const-wide/16 v1, 0x1

    sub-long/2addr p4, v1

    add-long/2addr p2, p4

    .line 300
    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->contains(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 301
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->window:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;

    return-object p1

    :cond_18
    const/4 p1, 0x0

    return-object p1
.end method

.method public resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            ")",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->isComplete()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 115
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 116
    :cond_f
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 117
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v1, v0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)V

    return-object v0
.end method

.method public selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/Iterable;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/pack/PackWriter;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    .line 176
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_4
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 177
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v1, p1, v0, p0}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    const/4 v0, 0x1

    .line 178
    invoke-interface {p2, v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_4
.end method

.method public writeObjects(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 196
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeObject(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    goto :goto_4
.end method
