###### Class org.eclipse.jgit.util.io.TimeoutOutputStream (org.eclipse.jgit.util.io.TimeoutOutputStream)
.class public Lorg/eclipse/jgit/util/io/TimeoutOutputStream;
.super Ljava/io/OutputStream;
.source "TimeoutOutputStream.java"


# instance fields
.field private final dst:Ljava/io/OutputStream;

.field private final myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

.field private timeout:I


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lorg/eclipse/jgit/util/io/InterruptTimer;)V
    .registers 3

    .line 39
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 41
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->dst:Ljava/io/OutputStream;

    .line 42
    iput-object p2, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    return-void
.end method

.method private beginWrite()V
    .registers 3

    .line 127
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    iget v1, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->timeout:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/io/InterruptTimer;->begin(I)V

    return-void
.end method

.method private endWrite()V
    .registers 2

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/InterruptTimer;->end()V

    return-void
.end method

.method private writeTimedOut(Ljava/io/InterruptedIOException;)Ljava/io/InterruptedIOException;
    .registers 7

    .line 135
    new-instance v0, Ljava/io/InterruptedIOException;

    .line 136
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->writeTimedOut:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 137
    iget v3, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->timeout:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 136
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 135
    invoke-direct {v0, v1}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    .line 138
    invoke-virtual {v0, p1}, Ljava/io/InterruptedIOException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->beginWrite()V

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_8} :catch_e
    .catchall {:try_start_0 .. :try_end_8} :catchall_c

    .line 122
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->endWrite()V

    return-void

    :catchall_c
    move-exception v0

    goto :goto_14

    :catch_e
    move-exception v0

    .line 120
    :try_start_f
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->writeTimedOut(Ljava/io/InterruptedIOException;)Ljava/io/InterruptedIOException;

    move-result-object v0

    throw v0
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_c

    .line 122
    :goto_14
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->endWrite()V

    .line 123
    throw v0
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->beginWrite()V

    .line 105
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_8
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_8} :catch_e
    .catchall {:try_start_0 .. :try_end_8} :catchall_c

    .line 109
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->endWrite()V

    return-void

    :catchall_c
    move-exception v0

    goto :goto_14

    :catch_e
    move-exception v0

    .line 107
    :try_start_f
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->writeTimedOut(Ljava/io/InterruptedIOException;)Ljava/io/InterruptedIOException;

    move-result-object v0

    throw v0
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_c

    .line 109
    :goto_14
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->endWrite()V

    .line 110
    throw v0
.end method

.method public getTimeout()I
    .registers 2

    .line 51
    iget v0, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->timeout:I

    return v0
.end method

.method public setTimeout(I)V
    .registers 6

    if-ltz p1, :cond_5

    .line 65
    iput p1, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->timeout:I

    return-void

    .line 63
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 64
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidTimeout:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    .line 63
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public write(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->beginWrite()V

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V
    :try_end_8
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_8} :catch_e
    .catchall {:try_start_0 .. :try_end_8} :catchall_c

    .line 77
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->endWrite()V

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :catch_e
    move-exception p1

    .line 75
    :try_start_f
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->writeTimedOut(Ljava/io/InterruptedIOException;)Ljava/io/InterruptedIOException;

    move-result-object p1

    throw p1
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_c

    .line 77
    :goto_14
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->endWrite()V

    .line 78
    throw p1
.end method

.method public write([B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 84
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->beginWrite()V

    .line 92
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_8
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_8} :catch_e
    .catchall {:try_start_0 .. :try_end_8} :catchall_c

    .line 96
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->endWrite()V

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :catch_e
    move-exception p1

    .line 94
    :try_start_f
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->writeTimedOut(Ljava/io/InterruptedIOException;)Ljava/io/InterruptedIOException;

    move-result-object p1

    throw p1
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_c

    .line 96
    :goto_14
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->endWrite()V

    .line 97
    throw p1
.end method
