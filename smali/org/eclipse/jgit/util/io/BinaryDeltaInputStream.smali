###### Class org.eclipse.jgit.util.io.BinaryDeltaInputStream (org.eclipse.jgit.util.io.BinaryDeltaInputStream)
.class public Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;
.super Ljava/io/InputStream;
.source "BinaryDeltaInputStream.java"


# instance fields
.field private final base:[B

.field private baseOffset:I

.field private final delta:Ljava/io/InputStream;

.field private fromBase:I

.field private fromDelta:I

.field private resultLength:J

.field private toDeliver:J


# direct methods
.method public constructor <init>([BLjava/io/InputStream;)V
    .registers 5

    .line 71
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const-wide/16 v0, -0x1

    .line 54
    iput-wide v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->toDeliver:J

    const/4 v0, -0x1

    .line 60
    iput v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->baseOffset:I

    .line 72
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->base:[B

    .line 73
    iput-object p2, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->delta:Ljava/io/InputStream;

    return-void
.end method

.method private initialize()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->delta:Ljava/io/InputStream;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->readVarInt(Ljava/io/InputStream;)J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-gtz v2, :cond_37

    const-wide/16 v4, 0x0

    cmp-long v2, v0, v4

    if-ltz v2, :cond_37

    long-to-int v2, v0

    .line 93
    iget-object v6, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->base:[B

    array-length v6, v6

    if-ne v2, v6, :cond_37

    .line 98
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->delta:Ljava/io/InputStream;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->readVarInt(Ljava/io/InputStream;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->resultLength:J

    cmp-long v2, v0, v4

    if-ltz v2, :cond_2b

    .line 103
    iput-wide v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->toDeliver:J

    .line 104
    iput v3, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->baseOffset:I

    return-void

    .line 100
    :cond_2b
    new-instance v0, Ljava/io/StreamCorruptedException;

    .line 101
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->binaryDeltaInvalidResultLength:Ljava/lang/String;

    .line 100
    invoke-direct {v0, v1}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 94
    :cond_37
    new-instance v2, Ljava/io/IOException;

    .line 95
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->binaryDeltaBaseLengthMismatch:Ljava/lang/String;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    .line 96
    iget-object v6, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->base:[B

    array-length v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    const/4 v3, 0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v5, v3

    .line 94
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private next(Ljava/io/InputStream;)I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p1

    if-ltz p1, :cond_7

    return p1

    .line 161
    :cond_7
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method private readNext()I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    iget v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->baseOffset:I

    if-gez v0, :cond_7

    .line 109
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->initialize()V

    .line 111
    :cond_7
    iget v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->fromBase:I

    const/4 v1, 0x1

    if-lez v0, :cond_1c

    sub-int/2addr v0, v1

    .line 112
    iput v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->fromBase:I

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->base:[B

    iget v1, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->baseOffset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->baseOffset:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0

    .line 114
    :cond_1c
    iget v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->fromDelta:I

    if-lez v0, :cond_2a

    sub-int/2addr v0, v1

    .line 115
    iput v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->fromDelta:I

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->delta:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0

    .line 118
    :cond_2a
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->delta:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_34

    const/4 v0, -0x1

    return v0

    :cond_34
    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_a0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move v5, v1

    move v6, v2

    :goto_3d
    const/16 v7, 0x10

    if-lt v5, v7, :cond_8e

    move v5, v2

    move v6, v5

    :goto_43
    const/16 v8, 0x80

    if-lt v7, v8, :cond_7d

    if-nez v5, :cond_4b

    const/high16 v5, 0x10000

    .line 139
    :cond_4b
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->base:[B

    array-length v0, v0

    sub-int/2addr v0, v5

    int-to-long v6, v0

    cmp-long v0, v3, v6

    if-gtz v0, :cond_5e

    long-to-int v0, v3

    .line 144
    iput v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->baseOffset:I

    .line 145
    iput v5, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->fromBase:I

    .line 146
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->readNext()I

    move-result v0

    return v0

    .line 140
    :cond_5e
    new-instance v0, Ljava/io/StreamCorruptedException;

    .line 141
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->binaryDeltaInvalidOffset:Ljava/lang/String;

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    .line 142
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v7, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v7, v1

    .line 140
    invoke-static {v6, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7d
    and-int v8, v0, v7

    if-eqz v8, :cond_89

    .line 133
    iget-object v8, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->delta:Ljava/io/InputStream;

    invoke-direct {p0, v8}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->next(Ljava/io/InputStream;)I

    move-result v8

    shl-int/2addr v8, v6

    or-int/2addr v5, v8

    :cond_89
    mul-int/lit8 v7, v7, 0x2

    add-int/lit8 v6, v6, 0x8

    goto :goto_43

    :cond_8e
    and-int v7, v0, v5

    if-eqz v7, :cond_9b

    .line 127
    iget-object v7, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->delta:Ljava/io/InputStream;

    invoke-direct {p0, v7}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->next(Ljava/io/InputStream;)I

    move-result v7

    int-to-long v7, v7

    shl-long/2addr v7, v6

    or-long/2addr v3, v7

    :cond_9b
    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v6, v6, 0x8

    goto :goto_3d

    :cond_a0
    if-eqz v0, :cond_ac

    sub-int/2addr v0, v1

    .line 149
    iput v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->fromDelta:I

    .line 150
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->delta:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0

    .line 153
    :cond_ac
    new-instance v0, Ljava/io/StreamCorruptedException;

    .line 154
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unsupportedCommand0:Ljava/lang/String;

    .line 153
    invoke-direct {v0, v1}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readVarInt(Ljava/io/InputStream;)J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 171
    :cond_3
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->next(Ljava/io/InputStream;)I

    move-result v3

    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    add-int/lit8 v2, v2, 0x7

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_3

    return-wide v0
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->delta:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public getExpectedResultSize()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    iget v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->baseOffset:I

    if-gez v0, :cond_7

    .line 187
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->initialize()V

    .line 189
    :cond_7
    iget-wide v0, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->resultLength:J

    return-wide v0
.end method

.method public isFullyConsumed()Z
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    .line 201
    :try_start_4
    iget-wide v4, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->toDeliver:J

    cmp-long v4, v4, v2

    if-nez v4, :cond_13

    iget-object v4, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->delta:Ljava/io/InputStream;

    invoke-virtual {v4}, Ljava/io/InputStream;->read()I

    move-result v2
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_10} :catch_14

    if-gez v2, :cond_13

    return v0

    :cond_13
    return v1

    .line 203
    :catch_14
    iget-wide v4, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->toDeliver:J

    cmp-long v2, v4, v2

    if-nez v2, :cond_1b

    return v0

    :cond_1b
    return v1
.end method

.method public read()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->readNext()I

    move-result v0

    if-ltz v0, :cond_d

    .line 80
    iget-wide v1, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->toDeliver:J

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->toDeliver:J

    :cond_d
    return v0
.end method

.method public read([BII)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-super {p0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    return p1
.end method
