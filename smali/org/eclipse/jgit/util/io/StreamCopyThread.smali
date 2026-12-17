###### Class org.eclipse.jgit.util.io.StreamCopyThread (org.eclipse.jgit.util.io.StreamCopyThread)
.class public Lorg/eclipse/jgit/util/io/StreamCopyThread;
.super Ljava/lang/Thread;
.source "StreamCopyThread.java"


# static fields
.field private static final BUFFER_SIZE:I = 0x400


# instance fields
.field private volatile done:Z

.field private final dst:Ljava/io/OutputStream;

.field private final src:Ljava/io/InputStream;

.field private final writeLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 5

    .line 43
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "-StreamCopy"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->setName(Ljava/lang/String;)V

    .line 45
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->src:Ljava/io/InputStream;

    .line 46
    iput-object p2, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->dst:Ljava/io/OutputStream;

    .line 47
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->writeLock:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public halt()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    :goto_0
    const-wide/16 v0, 0xfa

    .line 61
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->join(J)V

    .line 62
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->done:Z

    .line 64
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->interrupt()V

    goto :goto_0

    :cond_12
    return-void
.end method

.method public run()V
    .registers 8

    const/16 v0, 0x400

    :try_start_2
    new-array v0, v0, [B
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_50

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-eqz v2, :cond_1f

    .line 79
    :try_start_8
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->writeLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_45
    .catchall {:try_start_8 .. :try_end_b} :catchall_50

    .line 80
    :try_start_b
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v3

    .line 81
    iget-object v4, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->dst:Ljava/io/OutputStream;

    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V

    if-eqz v3, :cond_19

    .line 83
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->interrupt()V

    .line 79
    :cond_19
    monitor-exit v2

    move v2, v1

    goto :goto_1f

    :catchall_1c
    move-exception v0

    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_1c

    :try_start_1e
    throw v0

    .line 89
    :cond_1f
    :goto_1f
    iget-boolean v3, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->done:Z
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_21} :catch_45
    .catchall {:try_start_1e .. :try_end_21} :catchall_50

    if-eqz v3, :cond_24

    goto :goto_45

    .line 94
    :cond_24
    :try_start_24
    iget-object v3, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->src:Ljava/io/InputStream;

    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3
    :try_end_2a
    .catch Ljava/io/InterruptedIOException; {:try_start_24 .. :try_end_2a} :catch_43
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_2a} :catch_45
    .catchall {:try_start_24 .. :try_end_2a} :catchall_50

    if-gez v3, :cond_2d

    goto :goto_45

    .line 102
    :cond_2d
    :try_start_2d
    iget-object v4, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->writeLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_30} :catch_45
    .catchall {:try_start_2d .. :try_end_30} :catchall_50

    .line 103
    :try_start_30
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v5

    .line 104
    iget-object v6, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->dst:Ljava/io/OutputStream;

    invoke-virtual {v6, v0, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    if-eqz v5, :cond_3e

    .line 106
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->interrupt()V

    .line 102
    :cond_3e
    monitor-exit v4

    goto :goto_6

    :catchall_40
    move-exception v0

    monitor-exit v4
    :try_end_42
    .catchall {:try_start_30 .. :try_end_42} :catchall_40

    :try_start_42
    throw v0
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_42 .. :try_end_43} :catch_45
    .catchall {:try_start_42 .. :try_end_43} :catchall_50

    :catch_43
    const/4 v2, 0x1

    goto :goto_6

    .line 115
    :catch_45
    :goto_45
    :try_start_45
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->src:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_4a} :catch_4a

    .line 120
    :catch_4a
    :try_start_4a
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4f} :catch_4f

    :catch_4f
    return-void

    :catchall_50
    move-exception v0

    .line 115
    :try_start_51
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->src:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_56} :catch_56

    .line 120
    :catch_56
    :try_start_56
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/StreamCopyThread;->dst:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_5b} :catch_5b

    .line 124
    :catch_5b
    throw v0
.end method
