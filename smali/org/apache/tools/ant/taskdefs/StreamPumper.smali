###### Class org.apache.tools.ant.taskdefs.StreamPumper (org.apache.tools.ant.taskdefs.StreamPumper)
.class public Lorg/apache/tools/ant/taskdefs/StreamPumper;
.super Ljava/lang/Object;
.source "StreamPumper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;
    }
.end annotation


# static fields
.field private static final POLL_INTERVAL:J = 0x64L

.field private static final SMALL_BUFFER_SIZE:I = 0x80


# instance fields
.field private volatile askedToStop:Z

.field private autoflush:Z

.field private bufferSize:I

.field private final closeWhenExhausted:Z

.field private exception:Ljava/lang/Exception;

.field private volatile finished:Z

.field private final is:Ljava/io/InputStream;

.field private final os:Ljava/io/OutputStream;

.field private postStopHandle:Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;

.field private started:Z

.field private final useAvailable:Z


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 4

    const/4 v0, 0x0

    .line 99
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/tools/ant/taskdefs/StreamPumper;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;Z)V
    .registers 5

    const/4 v0, 0x0

    .line 58
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/apache/tools/ant/taskdefs/StreamPumper;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;ZZ)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;ZZ)V
    .registers 7

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->autoflush:Z

    const/4 v1, 0x0

    .line 43
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->exception:Ljava/lang/Exception;

    const/16 v1, 0x80

    .line 44
    iput v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->bufferSize:I

    .line 45
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->started:Z

    .line 86
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->is:Ljava/io/InputStream;

    .line 87
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->os:Ljava/io/OutputStream;

    .line 88
    iput-boolean p3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->closeWhenExhausted:Z

    .line 89
    iput-boolean p4, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->useAvailable:Z

    return-void
.end method

.method private doPostStop()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 252
    :try_start_1
    iget v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->bufferSize:I

    new-array v2, v1, [B

    .line 258
    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->askedToStop:Z

    if-eqz v3, :cond_24

    .line 260
    :goto_9
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->is:Ljava/io/InputStream;

    invoke-virtual {v3}, Ljava/io/InputStream;->available()I

    move-result v3

    if-lez v3, :cond_24

    .line 261
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->is:Ljava/io/InputStream;

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v4, v2, v0, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    if-gtz v3, :cond_1e

    goto :goto_24

    .line 265
    :cond_1e
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->os:Ljava/io/OutputStream;

    invoke-virtual {v4, v2, v0, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_9

    .line 271
    :cond_24
    :goto_24
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->os:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_3a

    .line 273
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->postStopHandle:Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;

    if-eqz v1, :cond_39

    .line 274
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->access$000(Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 275
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->postStopHandle:Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;

    invoke-static {v1, v0}, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->access$102(Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;Z)Z

    :cond_39
    return-void

    :catchall_3a
    move-exception v1

    .line 273
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->postStopHandle:Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;

    if-eqz v2, :cond_4b

    .line 274
    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->access$000(Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 275
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->postStopHandle:Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;

    invoke-static {v2, v0}, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->access$102(Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;Z)Z

    .line 277
    :cond_4b
    throw v1
.end method

.method private waitForInput(Ljava/io/InputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 237
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->useAvailable:Z

    if-eqz v0, :cond_25

    .line 238
    :goto_4
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->askedToStop:Z

    if-nez v0, :cond_25

    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v0

    if-nez v0, :cond_25

    .line 239
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 243
    monitor-enter p0

    const-wide/16 v0, 0x64

    .line 244
    :try_start_17
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 245
    monitor-exit p0

    goto :goto_4

    :catchall_1c
    move-exception p1

    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_17 .. :try_end_1e} :catchall_1c

    throw p1

    .line 240
    :cond_1f
    new-instance p1, Ljava/lang/InterruptedException;

    invoke-direct {p1}, Ljava/lang/InterruptedException;-><init>()V

    throw p1

    :cond_25
    return-void
.end method


# virtual methods
.method public declared-synchronized getBufferSize()I
    .registers 2

    monitor-enter p0

    .line 203
    :try_start_1
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->bufferSize:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getException()Ljava/lang/Exception;
    .registers 2

    monitor-enter p0

    .line 211
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->exception:Ljava/lang/Exception;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isFinished()Z
    .registers 2

    .line 171
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->finished:Z

    return v0
.end method

.method public run()V
    .registers 6

    .line 118
    monitor-enter p0

    const/4 v0, 0x1

    .line 119
    :try_start_2
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->started:Z

    .line 120
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_a5

    const/4 v1, 0x0

    .line 121
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->finished:Z

    .line 123
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->bufferSize:I

    new-array v2, v2, [B

    .line 127
    :cond_c
    :goto_c
    :try_start_c
    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->askedToStop:Z

    if-nez v3, :cond_40

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v3

    if-nez v3, :cond_40

    .line 128
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->is:Ljava/io/InputStream;

    invoke-direct {p0, v3}, Lorg/apache/tools/ant/taskdefs/StreamPumper;->waitForInput(Ljava/io/InputStream;)V

    .line 130
    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->askedToStop:Z

    if-nez v3, :cond_40

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v3

    if-eqz v3, :cond_26

    goto :goto_40

    .line 134
    :cond_26
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->is:Ljava/io/InputStream;

    invoke-virtual {v3, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-gez v3, :cond_2f

    goto :goto_40

    :cond_2f
    if-lez v3, :cond_c

    .line 141
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->os:Ljava/io/OutputStream;

    invoke-virtual {v4, v2, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 142
    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->autoflush:Z

    if-eqz v3, :cond_c

    .line 143
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->os:Ljava/io/OutputStream;

    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    goto :goto_c

    .line 147
    :cond_40
    :goto_40
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/StreamPumper;->doPostStop()V
    :try_end_43
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_43} :catch_8f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_43} :catch_5b
    .catchall {:try_start_c .. :try_end_43} :catchall_59

    .line 155
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->closeWhenExhausted:Z

    if-eqz v2, :cond_4c

    .line 156
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->os:Ljava/io/OutputStream;

    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 158
    :cond_4c
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->finished:Z

    .line 159
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->askedToStop:Z

    .line 160
    monitor-enter p0

    .line 161
    :try_start_51
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 162
    monitor-exit p0

    goto :goto_a1

    :catchall_56
    move-exception v0

    monitor-exit p0
    :try_end_58
    .catchall {:try_start_51 .. :try_end_58} :catchall_56

    throw v0

    :catchall_59
    move-exception v2

    goto :goto_79

    :catch_5b
    move-exception v2

    .line 151
    :try_start_5c
    monitor-enter p0
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_59

    .line 152
    :try_start_5d
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->exception:Ljava/lang/Exception;

    .line 153
    monitor-exit p0
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_76

    .line 155
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->closeWhenExhausted:Z

    if-eqz v2, :cond_69

    .line 156
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->os:Ljava/io/OutputStream;

    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 158
    :cond_69
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->finished:Z

    .line 159
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->askedToStop:Z

    .line 160
    monitor-enter p0

    .line 161
    :try_start_6e
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 162
    monitor-exit p0

    goto :goto_a1

    :catchall_73
    move-exception v0

    monitor-exit p0
    :try_end_75
    .catchall {:try_start_6e .. :try_end_75} :catchall_73

    throw v0

    :catchall_76
    move-exception v2

    .line 153
    :try_start_77
    monitor-exit p0
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_76

    :try_start_78
    throw v2
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_59

    .line 155
    :goto_79
    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->closeWhenExhausted:Z

    if-eqz v3, :cond_82

    .line 156
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->os:Ljava/io/OutputStream;

    invoke-static {v3}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 158
    :cond_82
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->finished:Z

    .line 159
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->askedToStop:Z

    .line 160
    monitor-enter p0

    .line 161
    :try_start_87
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 162
    monitor-exit p0
    :try_end_8b
    .catchall {:try_start_87 .. :try_end_8b} :catchall_8c

    .line 163
    throw v2

    :catchall_8c
    move-exception v0

    .line 162
    :try_start_8d
    monitor-exit p0
    :try_end_8e
    .catchall {:try_start_8d .. :try_end_8e} :catchall_8c

    throw v0

    .line 155
    :catch_8f
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->closeWhenExhausted:Z

    if-eqz v2, :cond_98

    .line 156
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->os:Ljava/io/OutputStream;

    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 158
    :cond_98
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->finished:Z

    .line 159
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->askedToStop:Z

    .line 160
    monitor-enter p0

    .line 161
    :try_start_9d
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 162
    monitor-exit p0

    :goto_a1
    return-void

    :catchall_a2
    move-exception v0

    monitor-exit p0
    :try_end_a4
    .catchall {:try_start_9d .. :try_end_a4} :catchall_a2

    throw v0

    :catchall_a5
    move-exception v0

    .line 120
    :try_start_a6
    monitor-exit p0
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a5

    throw v0
.end method

.method setAutoflush(Z)V
    .registers 2

    .line 108
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->autoflush:Z

    return-void
.end method

.method public declared-synchronized setBufferSize(I)V
    .registers 3

    monitor-enter p0

    .line 191
    :try_start_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->started:Z

    if-nez v0, :cond_9

    .line 194
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->bufferSize:I
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_11

    .line 195
    monitor-exit p0

    return-void

    .line 192
    :cond_9
    :try_start_9
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot set buffer size on a running StreamPumper"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_11

    :catchall_11
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized stop()Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;
    .registers 2

    monitor-enter p0

    const/4 v0, 0x1

    .line 227
    :try_start_2
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->askedToStop:Z

    .line 228
    new-instance v0, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;-><init>(Lorg/apache/tools/ant/taskdefs/StreamPumper;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->postStopHandle:Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;

    .line 229
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 230
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper;->postStopHandle:Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;
    :try_end_10
    .catchall {:try_start_2 .. :try_end_10} :catchall_12

    monitor-exit p0

    return-object v0

    :catchall_12
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized waitFor()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    monitor-enter p0

    .line 180
    :goto_1
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/StreamPumper;->isFinished()Z

    move-result v0

    if-nez v0, :cond_b

    .line 181
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_d

    goto :goto_1

    .line 183
    :cond_b
    monitor-exit p0

    return-void

    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.StreamPumper.PostStopHandle (org.apache.tools.ant.taskdefs.StreamPumper$PostStopHandle)
.class final Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;
.super Ljava/lang/Object;
.source "StreamPumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/StreamPumper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "PostStopHandle"
.end annotation


# instance fields
.field private inPostStopTasks:Z

.field private final latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/StreamPumper;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/StreamPumper;)V
    .registers 3

    .line 285
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->this$0:Lorg/apache/tools/ant/taskdefs/StreamPumper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 286
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->inPostStopTasks:Z

    .line 287
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, p1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->latch:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 285
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->latch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static synthetic access$102(Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;Z)Z
    .registers 2

    .line 285
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->inPostStopTasks:Z

    return p1
.end method


# virtual methods
.method awaitPostStopCompletion(JLjava/util/concurrent/TimeUnit;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 308
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    return p1
.end method

.method isInPostStopTasks()Z
    .registers 2

    .line 295
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->inPostStopTasks:Z

    return v0
.end method
