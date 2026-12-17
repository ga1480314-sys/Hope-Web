###### Class org.eclipse.jgit.util.io.LimitedInputStream (org.eclipse.jgit.util.io.LimitedInputStream)
.class public abstract Lorg/eclipse/jgit/util/io/LimitedInputStream;
.super Ljava/io/FilterInputStream;
.source "LimitedInputStream.java"


# instance fields
.field private left:J

.field protected final limit:J

.field private mark:J


# direct methods
.method protected constructor <init>(Ljava/io/InputStream;J)V
    .registers 6

    .line 45
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    const-wide/16 v0, -0x1

    .line 36
    iput-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->mark:J

    .line 46
    iput-wide p2, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    .line 47
    iput-wide p2, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->limit:J

    return-void
.end method


# virtual methods
.method public available()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    int-to-long v0, v0

    iget-wide v2, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method protected abstract limitExceeded()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public declared-synchronized mark(I)V
    .registers 4

    monitor-enter p0

    .line 60
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V

    .line 61
    iget-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    iput-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->mark:J
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    .line 62
    monitor-exit p0

    return-void

    :catchall_c
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public read()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, -0x1

    if-nez v0, :cond_15

    .line 68
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    if-nez v0, :cond_12

    return v1

    .line 71
    :cond_12
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/io/LimitedInputStream;->limitExceeded()V

    .line 74
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-eq v0, v1, :cond_24

    .line 76
    iget-wide v1, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    :cond_24
    return v0
.end method

.method public read([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    iget-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, -0x1

    if-nez v0, :cond_15

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    if-nez v0, :cond_12

    return v1

    .line 88
    :cond_12
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/io/LimitedInputStream;->limitExceeded()V

    :cond_15
    int-to-long v2, p3

    .line 91
    iget-wide v4, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int p3, v2

    .line 92
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-eq p1, v1, :cond_2b

    .line 94
    iget-wide p2, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    :cond_2b
    return p1
.end method

.method public declared-synchronized reset()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 102
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 105
    iget-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->mark:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1c

    .line 108
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    .line 109
    iget-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->mark:J

    iput-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_34

    .line 110
    monitor-exit p0

    return-void

    .line 106
    :cond_1c
    :try_start_1c
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unsetMark:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 103
    :cond_28
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unsupportedMark:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_34
    .catchall {:try_start_1c .. :try_end_34} :catchall_34

    :catchall_34
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public skip(J)J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    iget-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p1

    .line 117
    iget-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    sub-long/2addr v0, p1

    iput-wide v0, p0, Lorg/eclipse/jgit/util/io/LimitedInputStream;->left:J

    return-wide p1
.end method
