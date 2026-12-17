###### Class org.eclipse.jgit.util.io.BinaryHunkInputStream (org.eclipse.jgit.util.io.BinaryHunkInputStream)
.class public Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;
.super Ljava/io/InputStream;
.source "BinaryHunkInputStream.java"


# instance fields
.field private buffer:[B

.field private final in:Ljava/io/InputStream;

.field private lineNumber:I

.field private pos:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->pos:I

    .line 44
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->in:Ljava/io/InputStream;

    return-void
.end method

.method private fillBuffer()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_e

    .line 75
    iput v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->pos:I

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->buffer:[B

    return-void

    .line 79
    :cond_e
    iget v1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->lineNumber:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->lineNumber:I

    const/16 v1, 0x41

    const/4 v3, 0x0

    if-gt v1, v0, :cond_20

    const/16 v4, 0x5a

    if-gt v0, v4, :cond_20

    sub-int/2addr v0, v1

    add-int/2addr v0, v2

    goto :goto_2b

    :cond_20
    const/16 v1, 0x61

    if-gt v1, v0, :cond_ac

    const/16 v4, 0x7a

    if-gt v0, v4, :cond_ac

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1b

    .line 90
    :goto_2b
    invoke-static {v0}, Lorg/eclipse/jgit/util/Base85;->encodedLength(I)I

    move-result v1

    new-array v4, v1, [B

    move v5, v3

    :goto_32
    const/16 v6, 0xa

    if-lt v5, v1, :cond_82

    .line 101
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    if-ltz v1, :cond_5b

    if-ne v1, v6, :cond_41

    goto :goto_5b

    .line 103
    :cond_41
    new-instance v0, Ljava/io/StreamCorruptedException;

    .line 104
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->binaryHunkMissingNewline:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 105
    iget v4, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->lineNumber:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    .line 103
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 108
    :cond_5b
    :goto_5b
    :try_start_5b
    invoke-static {v4, v0}, Lorg/eclipse/jgit/util/Base85;->decode([BI)[B

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->buffer:[B
    :try_end_61
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5b .. :try_end_61} :catch_64

    .line 116
    iput v3, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->pos:I

    return-void

    :catch_64
    move-exception v0

    .line 110
    new-instance v1, Ljava/io/StreamCorruptedException;

    .line 111
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->binaryHunkDecodeError:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 112
    iget v5, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->lineNumber:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v3

    .line 111
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 110
    invoke-direct {v1, v2}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    .line 113
    invoke-virtual {v1, v0}, Ljava/io/StreamCorruptedException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 114
    throw v1

    .line 92
    :cond_82
    iget-object v7, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v7}, Ljava/io/InputStream;->read()I

    move-result v7

    if-ltz v7, :cond_92

    if-eq v7, v6, :cond_92

    int-to-byte v6, v7

    .line 98
    aput-byte v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    .line 94
    :cond_92
    new-instance v0, Ljava/io/EOFException;

    .line 95
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->binaryHunkInvalidLength:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 96
    iget v4, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->lineNumber:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    .line 94
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 86
    :cond_ac
    new-instance v1, Ljava/io/StreamCorruptedException;

    .line 87
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->binaryHunkInvalidLength:Ljava/lang/String;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    .line 88
    iget v6, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->lineNumber:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v2

    .line 86
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    const/4 v0, 0x0

    .line 69
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->buffer:[B

    return-void
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    iget v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->pos:I

    const/4 v1, -0x1

    if-gez v0, :cond_6

    return v1

    .line 52
    :cond_6
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->buffer:[B

    if-eqz v2, :cond_d

    array-length v2, v2

    if-ne v0, v2, :cond_10

    .line 53
    :cond_d
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->fillBuffer()V

    .line 55
    :cond_10
    iget v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->pos:I

    if-ltz v0, :cond_1f

    .line 56
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->buffer:[B

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;->pos:I

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    return v0

    :cond_1f
    return v1
.end method

.method public read([BII)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-super {p0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    return p1
.end method
