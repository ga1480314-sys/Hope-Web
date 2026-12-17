###### Class org.eclipse.jgit.util.TemporaryBuffer (org.eclipse.jgit.util.TemporaryBuffer)
.class public abstract Lorg/eclipse/jgit/util/TemporaryBuffer;
.super Ljava/io/OutputStream;
.source "TemporaryBuffer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/TemporaryBuffer$Block;,
        Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;,
        Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;,
        Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;
    }
.end annotation


# static fields
.field protected static final DEFAULT_IN_CORE_LIMIT:I = 0x100000


# instance fields
.field blocks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/eclipse/jgit/util/TemporaryBuffer$Block;",
            ">;"
        }
    .end annotation
.end field

.field private inCoreLimit:I

.field private initialBlocks:I

.field private overflow:Ljava/io/OutputStream;


# direct methods
.method protected constructor <init>(I)V
    .registers 2

    .line 63
    invoke-direct {p0, p1, p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;-><init>(II)V

    return-void
.end method

.method protected constructor <init>(II)V
    .registers 3

    .line 77
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    if-gt p1, p2, :cond_13

    .line 80
    iput p2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->inCoreLimit:I

    add-int/lit8 p1, p1, -0x1

    .line 81
    div-int/lit16 p1, p1, 0x2000

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->initialBlocks:I

    .line 82
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->reset()V

    return-void

    .line 79
    :cond_13
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method private inCoreLength()J
    .registers 6

    .line 190
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->last()Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    move-result-object v0

    .line 191
    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2000

    mul-long/2addr v1, v3

    iget v0, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    int-to-long v3, v0

    add-long/2addr v1, v3

    return-wide v1
.end method

.method private last()Lorg/eclipse/jgit/util/TemporaryBuffer$Block;
    .registers 3

    .line 352
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    return-object v0
.end method

.method private reachedInCoreLimit()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 356
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->inCoreLength()J

    move-result-wide v0

    iget v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->inCoreLimit:I

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_d

    const/4 v0, 0x0

    return v0

    .line 359
    :cond_d
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->switchToOverflow()V

    const/4 v0, 0x1

    return v0
.end method

.method private switchToOverflow()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 364
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    .line 366
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    .line 367
    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_37

    const/4 v1, 0x0

    .line 369
    iput-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    .line 371
    new-instance v1, Ljava/io/BufferedOutputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    const/16 v4, 0x2000

    invoke-direct {v1, v2, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iput-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    .line 372
    iget-object v2, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    iget v0, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    invoke-virtual {v1, v2, v3, v0}, Ljava/io/OutputStream;->write([BII)V

    return-void

    .line 367
    :cond_37
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    .line 368
    iget-object v4, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    iget-object v5, v2, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    iget v2, v2, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    invoke-virtual {v4, v5, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1a
.end method


# virtual methods
.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 378
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    if-eqz v0, :cond_f

    const/4 v1, 0x0

    .line 380
    :try_start_5
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_b

    .line 382
    iput-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    goto :goto_f

    :catchall_b
    move-exception v0

    iput-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    .line 383
    throw v0

    :cond_f
    :goto_f
    return-void
.end method

.method public copy(Ljava/io/InputStream;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    if-eqz v0, :cond_37

    .line 157
    :goto_4
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->last()Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    move-result-object v0

    .line 158
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->isFull()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 159
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->reachedInCoreLimit()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_37

    .line 161
    :cond_15
    new-instance v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;-><init>()V

    .line 162
    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 165
    :cond_1f
    iget-object v1, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    iget v2, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    iget-object v3, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    array-length v3, v3

    iget v4, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    sub-int/2addr v3, v4

    invoke-virtual {p1, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_31

    return-void

    .line 168
    :cond_31
    iget v2, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    add-int/2addr v2, v1

    iput v2, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    goto :goto_4

    :cond_37
    :goto_37
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 174
    :goto_3b
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-gtz v1, :cond_42

    return-void

    .line 175
    :cond_42
    iget-object v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_3b
.end method

.method public destroy()V
    .registers 3

    const/4 v0, 0x0

    .line 391
    iput-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    .line 393
    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    if-eqz v1, :cond_11

    .line 395
    :try_start_7
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_a} :catch_f
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_f

    :catchall_b
    move-exception v1

    .line 399
    iput-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    .line 400
    throw v1

    .line 399
    :catch_f
    :goto_f
    iput-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    :cond_11
    return-void
.end method

.method protected doFlush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    if-nez v0, :cond_7

    .line 141
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->switchToOverflow()V

    .line 142
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public length()J
    .registers 3

    .line 186
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->inCoreLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public openInputStream()Ljava/io/InputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 304
    new-instance v0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;-><init>(Lorg/eclipse/jgit/util/TemporaryBuffer;)V

    return-object v0
.end method

.method public openInputStreamWithAutoDestroy()Ljava/io/InputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 318
    new-instance v0, Lorg/eclipse/jgit/util/TemporaryBuffer$1;

    invoke-direct {v0, p0, p0}, Lorg/eclipse/jgit/util/TemporaryBuffer$1;-><init>(Lorg/eclipse/jgit/util/TemporaryBuffer;Lorg/eclipse/jgit/util/TemporaryBuffer;)V

    return-object v0
.end method

.method protected abstract overflow()Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public reset()V
    .registers 5

    .line 331
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    if-eqz v0, :cond_7

    .line 332
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    .line 334
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    if-eqz v0, :cond_f

    .line 335
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    goto :goto_18

    .line 337
    :cond_f
    new-instance v0, Ljava/util/ArrayList;

    iget v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->initialBlocks:I

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    .line 338
    :goto_18
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    new-instance v1, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    iget v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->inCoreLimit:I

    const/16 v3, 0x2000

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public toByteArray()[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v2, v0

    if-ltz v2, :cond_2e

    long-to-int v0, v0

    .line 207
    new-array v0, v0, [B

    .line 209
    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1d

    return-object v0

    :cond_1d
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    .line 210
    iget-object v5, v4, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    iget v6, v4, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    invoke-static {v5, v2, v0, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 211
    iget v4, v4, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    add-int/2addr v3, v4

    goto :goto_16

    .line 206
    :cond_2e
    new-instance v0, Ljava/lang/OutOfMemoryError;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->lengthExceedsMaximumArraySize:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toByteArray(I)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->length()J

    move-result-wide v0

    int-to-long v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long p1, v2, v0

    if-ltz p1, :cond_39

    long-to-int p1, v0

    .line 253
    new-array v0, p1, [B

    .line 255
    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :cond_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_22

    goto :goto_38

    :cond_22
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    sub-int v5, p1, v3

    .line 256
    iget v6, v4, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 257
    iget-object v4, v4, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    invoke-static {v4, v2, v0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v3, v5

    if-ne v3, p1, :cond_1b

    :goto_38
    return-object v0

    .line 250
    :cond_39
    new-instance p1, Ljava/lang/OutOfMemoryError;

    .line 251
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->lengthExceedsMaximumArraySize:Ljava/lang/String;

    .line 250
    invoke-direct {p1, v0}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString(I)Ljava/lang/String;
    .registers 3

    .line 228
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toByteArray(I)[B

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object p1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    .line 230
    new-instance v0, Ljava/io/UncheckedIOException;

    invoke-direct {v0, p1}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public write(I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    if-eqz v0, :cond_8

    .line 89
    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void

    .line 93
    :cond_8
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->last()Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    move-result-object v0

    .line 94
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->isFull()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 95
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->reachedInCoreLimit()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void

    .line 100
    :cond_1e
    new-instance v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;-><init>()V

    .line 101
    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    :cond_28
    iget-object v1, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    iget v2, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    add-int/lit8 v3, v2, 0x1

    iput v3, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    int-to-byte p1, p1

    aput-byte p1, v1, v2

    return-void
.end method

.method public write([BII)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    if-nez v0, :cond_3b

    :goto_4
    if-gtz p3, :cond_7

    goto :goto_3b

    .line 111
    :cond_7
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->last()Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    move-result-object v0

    .line 112
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->isFull()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 113
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->reachedInCoreLimit()Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_3b

    .line 116
    :cond_18
    new-instance v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;-><init>()V

    .line 117
    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    :cond_22
    iget-object v1, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    array-length v1, v1

    iget v2, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    sub-int/2addr v1, v2

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 121
    iget-object v2, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    iget v3, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    invoke-static {p1, p2, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 122
    iget v2, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    add-int/2addr v2, v1

    iput v2, v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    sub-int/2addr p3, v1

    add-int/2addr p2, v1

    goto :goto_4

    :cond_3b
    :goto_3b
    if-lez p3, :cond_42

    .line 129
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->overflow:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    :cond_42
    return-void
.end method

.method public writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_4

    .line 285
    sget-object p2, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 286
    :cond_4
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_11

    return-void

    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    .line 287
    iget-object v2, v1, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    const/4 v3, 0x0

    iget v4, v1, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    invoke-virtual {p1, v2, v3, v4}, Ljava/io/OutputStream;->write([BII)V

    .line 288
    iget v1, v1, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    div-int/lit16 v1, v1, 0x400

    invoke-interface {p2, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_a
.end method

###### Class org.eclipse.jgit.util.TemporaryBuffer.AnonymousClass1 (org.eclipse.jgit.util.TemporaryBuffer$1)
.class Lorg/eclipse/jgit/util/TemporaryBuffer$1;
.super Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;
.source "TemporaryBuffer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/util/TemporaryBuffer;->openInputStreamWithAutoDestroy()Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/util/TemporaryBuffer;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/TemporaryBuffer;Lorg/eclipse/jgit/util/TemporaryBuffer;)V
    .registers 3

    .line 318
    iput-object p2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$1;->this$0:Lorg/eclipse/jgit/util/TemporaryBuffer;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;-><init>(Lorg/eclipse/jgit/util/TemporaryBuffer;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 321
    invoke-super {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->close()V

    .line 322
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$1;->this$0:Lorg/eclipse/jgit/util/TemporaryBuffer;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    return-void
.end method

###### Class org.eclipse.jgit.util.TemporaryBuffer.Block (org.eclipse.jgit.util.TemporaryBuffer$Block)
.class Lorg/eclipse/jgit/util/TemporaryBuffer$Block;
.super Ljava/lang/Object;
.source "TemporaryBuffer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/TemporaryBuffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Block"
.end annotation


# static fields
.field static final SZ:I = 0x2000


# instance fields
.field final buffer:[B

.field count:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 614
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 615
    iput-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    return-void
.end method

.method constructor <init>(I)V
    .registers 2

    .line 618
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 619
    new-array p1, p1, [B

    iput-object p1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    return-void
.end method


# virtual methods
.method isFull()Z
    .registers 3

    .line 623
    iget v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    array-length v1, v1

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.util.TemporaryBuffer.BlockInputStream (org.eclipse.jgit.util.TemporaryBuffer$BlockInputStream)
.class Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;
.super Ljava/io/InputStream;
.source "TemporaryBuffer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/TemporaryBuffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BlockInputStream"
.end annotation


# instance fields
.field private block:Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

.field private blockIndex:I

.field private blockPos:I

.field private singleByteBuffer:[B

.field final synthetic this$0:Lorg/eclipse/jgit/util/TemporaryBuffer;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/TemporaryBuffer;)V
    .registers 3

    .line 633
    iput-object p1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->this$0:Lorg/eclipse/jgit/util/TemporaryBuffer;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 634
    iget-object p1, p1, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    iget v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockIndex:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    iput-object p1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->block:Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    return-void
.end method

.method private nextBlock()Z
    .registers 5

    .line 684
    iget v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockIndex:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockIndex:I

    iget-object v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->this$0:Lorg/eclipse/jgit/util/TemporaryBuffer;

    iget-object v2, v2, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    if-ge v0, v2, :cond_22

    .line 685
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->this$0:Lorg/eclipse/jgit/util/TemporaryBuffer;

    iget-object v0, v0, Lorg/eclipse/jgit/util/TemporaryBuffer;->blocks:Ljava/util/ArrayList;

    iget v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockIndex:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    iput-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->block:Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    .line 686
    iput v3, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockPos:I

    return v1

    :cond_22
    return v3
.end method


# virtual methods
.method public read()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 639
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->singleByteBuffer:[B

    const/4 v1, 0x1

    if-nez v0, :cond_9

    new-array v0, v1, [B

    .line 640
    iput-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->singleByteBuffer:[B

    .line 641
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->singleByteBuffer:[B

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->read([B)I

    move-result v0

    if-ne v0, v1, :cond_19

    .line 642
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->singleByteBuffer:[B

    const/4 v1, 0x0

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_1a

    :cond_19
    const/4 v0, -0x1

    :goto_1a
    return v0
.end method

.method public read([BII)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_4

    return v0

    :cond_4
    :goto_4
    if-gtz p3, :cond_7

    goto :goto_2d

    .line 668
    :cond_7
    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->block:Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    iget v1, v1, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    iget v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockPos:I

    sub-int/2addr v1, v2

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lez v1, :cond_26

    .line 670
    iget-object v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->block:Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    iget-object v2, v2, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->buffer:[B

    iget v3, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockPos:I

    invoke-static {v2, v3, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 671
    iget v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockPos:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockPos:I

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    add-int/2addr v0, v1

    goto :goto_4

    .line 675
    :cond_26
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->nextBlock()Z

    move-result v1

    if-eqz v1, :cond_2d

    goto :goto_4

    :cond_2d
    :goto_2d
    if-lez v0, :cond_30

    goto :goto_31

    :cond_30
    const/4 v0, -0x1

    :goto_31
    return v0
.end method

.method public skip(J)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    move-wide v2, v0

    :goto_3
    cmp-long v4, v0, p1

    if-ltz v4, :cond_8

    goto :goto_27

    .line 649
    :cond_8
    iget-object v4, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->block:Lorg/eclipse/jgit/util/TemporaryBuffer$Block;

    iget v4, v4, Lorg/eclipse/jgit/util/TemporaryBuffer$Block;->count:I

    iget v5, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockPos:I

    sub-int/2addr v4, v5

    int-to-long v4, v4

    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    if-lez v4, :cond_20

    .line 651
    iget v5, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockPos:I

    add-int/2addr v5, v4

    iput v5, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->blockPos:I

    int-to-long v4, v4

    add-long/2addr v2, v4

    sub-long/2addr p1, v4

    goto :goto_3

    .line 654
    :cond_20
    invoke-direct {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer$BlockInputStream;->nextBlock()Z

    move-result v4

    if-eqz v4, :cond_27

    goto :goto_3

    :cond_27
    :goto_27
    return-wide v2
.end method

###### Class org.eclipse.jgit.util.TemporaryBuffer.Heap (org.eclipse.jgit.util.TemporaryBuffer$Heap)
.class public Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;
.super Lorg/eclipse/jgit/util/TemporaryBuffer;
.source "TemporaryBuffer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/TemporaryBuffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Heap"
.end annotation


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 582
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;-><init>(I)V

    return-void
.end method

.method public constructor <init>(II)V
    .registers 3

    .line 598
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/util/TemporaryBuffer;-><init>(II)V

    return-void
.end method


# virtual methods
.method protected overflow()Ljava/io/OutputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 603
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->inMemoryBufferLimitExceeded:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class org.eclipse.jgit.util.TemporaryBuffer.LocalFile (org.eclipse.jgit.util.TemporaryBuffer$LocalFile)
.class public Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;
.super Lorg/eclipse/jgit/util/TemporaryBuffer;
.source "TemporaryBuffer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/TemporaryBuffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LocalFile"
.end annotation


# instance fields
.field private final directory:Ljava/io/File;

.field private onDiskFile:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 3

    const/high16 v0, 0x100000

    .line 437
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;-><init>(Ljava/io/File;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;I)V
    .registers 3

    .line 453
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/util/TemporaryBuffer;-><init>(I)V

    .line 454
    iput-object p1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->directory:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public destroy()V
    .registers 3

    .line 553
    invoke-super {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    .line 555
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    if-eqz v0, :cond_1a

    const/4 v1, 0x0

    .line 557
    :try_start_8
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_13

    .line 558
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_16

    .line 560
    :cond_13
    iput-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    goto :goto_1a

    :catchall_16
    move-exception v0

    iput-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    .line 561
    throw v0

    :cond_1a
    :goto_1a
    return-void
.end method

.method public length()J
    .registers 3

    .line 465
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    if-nez v0, :cond_9

    .line 466
    invoke-super {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->length()J

    move-result-wide v0

    return-wide v0

    .line 468
    :cond_9
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0
.end method

.method public openInputStream()Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 532
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    if-nez v0, :cond_9

    .line 533
    invoke-super {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->openInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    .line 534
    :cond_9
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public openInputStreamWithAutoDestroy()Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 539
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    if-nez v0, :cond_9

    .line 540
    invoke-super {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->openInputStreamWithAutoDestroy()Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    .line 542
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile$1;

    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile$1;-><init>(Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;Ljava/io/File;)V

    return-object v0
.end method

.method protected overflow()Ljava/io/OutputStream;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ".buf"

    .line 459
    iget-object v1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->directory:Ljava/io/File;

    const-string v2, "jgit_"

    invoke-static {v2, v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    .line 460
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-object v0
.end method

.method public toByteArray()[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 473
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    if-nez v0, :cond_9

    .line 474
    invoke-super {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toByteArray()[B

    move-result-object v0

    return-object v0

    .line 477
    :cond_9
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v2, v0

    if-ltz v2, :cond_36

    long-to-int v0, v0

    .line 480
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 481
    :try_start_18
    new-instance v3, Ljava/io/FileInputStream;

    iget-object v4, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_2c

    const/4 v4, 0x0

    .line 482
    :try_start_20
    invoke-static {v3, v1, v4, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_27

    .line 483
    :try_start_23
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    return-object v1

    :catchall_27
    move-exception v2

    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    throw v2
    :try_end_2c
    .catchall {:try_start_23 .. :try_end_2c} :catchall_2c

    :catchall_2c
    move-exception v0

    if-eqz v2, :cond_35

    if-eq v2, v0, :cond_34

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_34
    move-object v0, v2

    :cond_35
    throw v0

    .line 479
    :cond_36
    new-instance v0, Ljava/lang/OutOfMemoryError;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->lengthExceedsMaximumArraySize:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toByteArray(I)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 489
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    if-nez v0, :cond_9

    .line 490
    invoke-super {p0, p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toByteArray(I)[B

    move-result-object p1

    return-object p1

    .line 492
    :cond_9
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->length()J

    move-result-wide v0

    int-to-long v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long p1, v2, v0

    if-ltz p1, :cond_44

    long-to-int p1, v0

    .line 497
    new-array v0, p1, [B

    const/4 v1, 0x0

    .line 498
    :try_start_1d
    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_24
    .catchall {:try_start_1d .. :try_end_24} :catchall_3a

    const/4 v3, 0x0

    :cond_25
    sub-int v4, p1, v3

    .line 501
    :try_start_27
    invoke-virtual {v2, v0, v3, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_35

    if-gez v4, :cond_2e

    goto :goto_31

    :cond_2e
    add-int/2addr v3, v4

    if-ne v3, p1, :cond_25

    .line 507
    :goto_31
    :try_start_31
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return-object v0

    :catchall_35
    move-exception v1

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    throw v1
    :try_end_3a
    .catchall {:try_start_31 .. :try_end_3a} :catchall_3a

    :catchall_3a
    move-exception p1

    if-eqz v1, :cond_43

    if-eq v1, p1, :cond_42

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_42
    move-object p1, v1

    :cond_43
    throw p1

    .line 494
    :cond_44
    new-instance p1, Ljava/lang/OutOfMemoryError;

    .line 495
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->lengthExceedsMaximumArraySize:Ljava/lang/String;

    .line 494
    invoke-direct {p1, v0}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 514
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    if-nez v0, :cond_8

    .line 515
    invoke-super {p0, p1, p2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return-void

    :cond_8
    if-nez p2, :cond_c

    .line 519
    sget-object p2, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    :cond_c
    const/4 v0, 0x0

    .line 520
    :try_start_d
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->onDiskFile:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_32

    const/16 v2, 0x2000

    :try_start_16
    new-array v2, v2, [B

    .line 523
    :goto_18
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3
    :try_end_1c
    .catchall {:try_start_16 .. :try_end_1c} :catchall_2c

    if-gez v3, :cond_22

    .line 527
    :try_start_1e
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_32

    return-void

    :cond_22
    const/4 v4, 0x0

    .line 524
    :try_start_23
    invoke-virtual {p1, v2, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 525
    div-int/lit16 v3, v3, 0x400

    invoke-interface {p2, v3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_2c

    goto :goto_18

    :catchall_2c
    move-exception p1

    move-object v0, p1

    .line 527
    :try_start_2e
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    throw v0
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_32

    :catchall_32
    move-exception p1

    if-eqz v0, :cond_3b

    if-eq v0, p1, :cond_3a

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3a
    move-object p1, v0

    :cond_3b
    throw p1
.end method

###### Class org.eclipse.jgit.util.TemporaryBuffer.LocalFile.AnonymousClass1 (org.eclipse.jgit.util.TemporaryBuffer$LocalFile$1)
.class Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile$1;
.super Ljava/io/FileInputStream;
.source "TemporaryBuffer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->openInputStreamWithAutoDestroy()Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 542
    iput-object p1, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile$1;->this$1:Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;

    invoke-direct {p0, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 545
    invoke-super {p0}, Ljava/io/FileInputStream;->close()V

    .line 546
    iget-object v0, p0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile$1;->this$1:Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->destroy()V

    return-void
.end method
