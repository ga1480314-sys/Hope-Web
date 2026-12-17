###### Class org.eclipse.jgit.util.io.TimeoutInputStream (org.eclipse.jgit.util.io.TimeoutInputStream)
.class public Lorg/eclipse/jgit/util/io/TimeoutInputStream;
.super Ljava/io/FilterInputStream;
.source "TimeoutInputStream.java"


# instance fields
.field private final myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

.field private timeout:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Lorg/eclipse/jgit/util/io/InterruptTimer;)V
    .registers 3

    .line 40
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 41
    iput-object p2, p0, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    return-void
.end method

.method private beginRead()V
    .registers 3

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    iget v1, p0, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->timeout:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/io/InterruptTimer;->begin(I)V

    return-void
.end method

.method private endRead()V
    .registers 2

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/InterruptTimer;->end()V

    return-void
.end method

.method private readTimedOut(Ljava/io/InterruptedIOException;)Ljava/io/InterruptedIOException;
    .registers 7

    .line 120
    new-instance v0, Ljava/io/InterruptedIOException;

    .line 121
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->readTimedOut:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 122
    iget v3, p0, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->timeout:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 121
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 120
    invoke-direct {v0, v1}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    .line 123
    invoke-virtual {v0, p1}, Ljava/io/InterruptedIOException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-object v0
.end method


# virtual methods
.method public getTimeout()I
    .registers 2

    .line 50
    iget v0, p0, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->timeout:I

    return v0
.end method

.method public read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->beginRead()V

    .line 71
    invoke-super {p0}, Ljava/io/FilterInputStream;->read()I

    move-result v0
    :try_end_7
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_7} :catch_d
    .catchall {:try_start_0 .. :try_end_7} :catchall_b

    .line 75
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->endRead()V

    return v0

    :catchall_b
    move-exception v0

    goto :goto_13

    :catch_d
    move-exception v0

    .line 73
    :try_start_e
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->readTimedOut(Ljava/io/InterruptedIOException;)Ljava/io/InterruptedIOException;

    move-result-object v0

    throw v0
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_b

    .line 75
    :goto_13
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->endRead()V

    .line 76
    throw v0
.end method

.method public read([B)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 82
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->beginRead()V

    .line 90
    invoke-super {p0, p1, p2, p3}, Ljava/io/FilterInputStream;->read([BII)I

    move-result p1
    :try_end_7
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_7} :catch_d
    .catchall {:try_start_0 .. :try_end_7} :catchall_b

    .line 94
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->endRead()V

    return p1

    :catchall_b
    move-exception p1

    goto :goto_13

    :catch_d
    move-exception p1

    .line 92
    :try_start_e
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->readTimedOut(Ljava/io/InterruptedIOException;)Ljava/io/InterruptedIOException;

    move-result-object p1

    throw p1
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_b

    .line 94
    :goto_13
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->endRead()V

    .line 95
    throw p1
.end method

.method public setTimeout(I)V
    .registers 6

    if-ltz p1, :cond_5

    .line 63
    iput p1, p0, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->timeout:I

    return-void

    .line 61
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 62
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidTimeout:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    .line 61
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public skip(J)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->beginRead()V

    .line 103
    invoke-super {p0, p1, p2}, Ljava/io/FilterInputStream;->skip(J)J

    move-result-wide p1
    :try_end_7
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_7} :catch_d
    .catchall {:try_start_0 .. :try_end_7} :catchall_b

    .line 107
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->endRead()V

    return-wide p1

    :catchall_b
    move-exception p1

    goto :goto_13

    :catch_d
    move-exception p1

    .line 105
    :try_start_e
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->readTimedOut(Ljava/io/InterruptedIOException;)Ljava/io/InterruptedIOException;

    move-result-object p1

    throw p1
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_b

    .line 107
    :goto_13
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->endRead()V

    .line 108
    throw p1
.end method
