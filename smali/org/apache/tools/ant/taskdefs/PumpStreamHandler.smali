###### Class org.apache.tools.ant.taskdefs.PumpStreamHandler (org.apache.tools.ant.taskdefs.PumpStreamHandler)
.class public Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;
.super Ljava/lang/Object;
.source "PumpStreamHandler.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/PumpStreamHandler$ThreadWithPumper;
    }
.end annotation


# static fields
.field private static final JOIN_TIMEOUT:J = 0xc8L


# instance fields
.field private err:Ljava/io/OutputStream;

.field private errorThread:Ljava/lang/Thread;

.field private input:Ljava/io/InputStream;

.field private inputThread:Ljava/lang/Thread;

.field private final nonBlockingRead:Z

.field private out:Ljava/io/OutputStream;

.field private outputThread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 99
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;-><init>(Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 2

    .line 92
    invoke-direct {p0, p1, p1}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;-><init>(Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    .registers 4

    const/4 v0, 0x0

    .line 84
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;-><init>(Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/io/InputStream;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/io/InputStream;)V
    .registers 5

    const/4 v0, 0x0

    .line 75
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;-><init>(Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/io/InputStream;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/io/InputStream;Z)V
    .registers 5

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_18

    if-eqz p2, :cond_10

    .line 61
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->out:Ljava/io/OutputStream;

    .line 62
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->err:Ljava/io/OutputStream;

    .line 63
    iput-object p3, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->input:Ljava/io/InputStream;

    .line 64
    iput-boolean p4, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->nonBlockingRead:Z

    return-void

    .line 59
    :cond_10
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "err must not be null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 56
    :cond_18
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "out must not be null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private start(Ljava/lang/Thread;)V
    .registers 2

    if-eqz p1, :cond_5

    .line 166
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_5
    return-void
.end method


# virtual methods
.method protected createProcessErrorPump(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 3

    .line 249
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->createPump(Ljava/io/InputStream;Ljava/io/OutputStream;)Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->errorThread:Ljava/lang/Thread;

    return-void
.end method

.method protected createProcessOutputPump(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 3

    .line 240
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->createPump(Ljava/io/InputStream;Ljava/io/OutputStream;)Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->outputThread:Ljava/lang/Thread;

    return-void
.end method

.method protected createPump(Ljava/io/InputStream;Ljava/io/OutputStream;)Ljava/lang/Thread;
    .registers 4

    const/4 v0, 0x0

    .line 260
    invoke-virtual {p0, p1, p2, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->createPump(Ljava/io/InputStream;Ljava/io/OutputStream;Z)Ljava/lang/Thread;

    move-result-object p1

    return-object p1
.end method

.method protected createPump(Ljava/io/InputStream;Ljava/io/OutputStream;Z)Ljava/lang/Thread;
    .registers 5

    const/4 v0, 0x1

    .line 275
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->createPump(Ljava/io/InputStream;Ljava/io/OutputStream;ZZ)Ljava/lang/Thread;

    move-result-object p1

    return-object p1
.end method

.method protected createPump(Ljava/io/InputStream;Ljava/io/OutputStream;ZZ)Ljava/lang/Thread;
    .registers 6

    .line 293
    new-instance v0, Lorg/apache/tools/ant/taskdefs/StreamPumper;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/apache/tools/ant/taskdefs/StreamPumper;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;ZZ)V

    const/4 p1, 0x1

    .line 294
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/StreamPumper;->setAutoflush(Z)V

    .line 295
    new-instance p2, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler$ThreadWithPumper;

    invoke-direct {p2, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler$ThreadWithPumper;-><init>(Lorg/apache/tools/ant/taskdefs/StreamPumper;)V

    .line 296
    invoke-virtual {p2, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object p2
.end method

.method protected final finish(Ljava/lang/Thread;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    .line 186
    :cond_3
    :try_start_3
    instance-of v0, p1, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler$ThreadWithPumper;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 187
    move-object v0, p1

    check-cast v0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler$ThreadWithPumper;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler$ThreadWithPumper;->getPumper()Lorg/apache/tools/ant/taskdefs/StreamPumper;

    move-result-object v0

    goto :goto_11

    :cond_10
    move-object v0, v1

    :goto_11
    if-eqz v0, :cond_1a

    .line 189
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/StreamPumper;->isFinished()Z

    move-result v2

    if-eqz v2, :cond_1a

    return-void

    .line 192
    :cond_1a
    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result v2

    if-nez v2, :cond_21

    return-void

    :cond_21
    if-eqz v0, :cond_2d

    .line 196
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/StreamPumper;->isFinished()Z

    move-result v2

    if-nez v2, :cond_2d

    .line 197
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/StreamPumper;->stop()Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;

    move-result-object v1

    :cond_2d
    if-eqz v1, :cond_3c

    .line 199
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->isInPostStopTasks()Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 205
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x2

    invoke-virtual {v1, v3, v4, v2}, Lorg/apache/tools/ant/taskdefs/StreamPumper$PostStopHandle;->awaitPostStopCompletion(JLjava/util/concurrent/TimeUnit;)Z

    :cond_3c
    :goto_3c
    if-eqz v0, :cond_44

    .line 207
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/StreamPumper;->isFinished()Z

    move-result v1

    if-nez v1, :cond_53

    :cond_44
    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_53

    .line 210
    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    const-wide/16 v1, 0xc8

    .line 211
    invoke-virtual {p1, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_52
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_52} :catch_53

    goto :goto_3c

    :catch_53
    :cond_53
    return-void
.end method

.method protected getErr()Ljava/io/OutputStream;
    .registers 2

    .line 223
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->err:Ljava/io/OutputStream;

    return-object v0
.end method

.method protected getOut()Ljava/io/OutputStream;
    .registers 2

    .line 231
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->out:Ljava/io/OutputStream;

    return-object v0
.end method

.method public setProcessErrorStream(Ljava/io/InputStream;)V
    .registers 3

    .line 117
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->err:Ljava/io/OutputStream;

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->createProcessErrorPump(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method public setProcessInputStream(Ljava/io/OutputStream;)V
    .registers 5

    .line 126
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->input:Ljava/io/InputStream;

    if-eqz v0, :cond_e

    const/4 v1, 0x1

    .line 127
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->nonBlockingRead:Z

    invoke-virtual {p0, v0, p1, v1, v2}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->createPump(Ljava/io/InputStream;Ljava/io/OutputStream;ZZ)Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->inputThread:Ljava/lang/Thread;

    goto :goto_11

    .line 129
    :cond_e
    invoke-static {p1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    :goto_11
    return-void
.end method

.method public setProcessOutputStream(Ljava/io/InputStream;)V
    .registers 3

    .line 108
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->out:Ljava/io/OutputStream;

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->createProcessOutputPump(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method public start()V
    .registers 2

    .line 137
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->outputThread:Ljava/lang/Thread;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->start(Ljava/lang/Thread;)V

    .line 138
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->errorThread:Ljava/lang/Thread;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->start(Ljava/lang/Thread;)V

    .line 139
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->inputThread:Ljava/lang/Thread;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->start(Ljava/lang/Thread;)V

    return-void
.end method

.method public stop()V
    .registers 2

    .line 146
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->inputThread:Ljava/lang/Thread;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->finish(Ljava/lang/Thread;)V

    .line 149
    :try_start_5
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->err:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_a} :catch_a

    .line 154
    :catch_a
    :try_start_a
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_f} :catch_f

    .line 158
    :catch_f
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->outputThread:Ljava/lang/Thread;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->finish(Ljava/lang/Thread;)V

    .line 159
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->errorThread:Ljava/lang/Thread;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;->finish(Ljava/lang/Thread;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.PumpStreamHandler.ThreadWithPumper (org.apache.tools.ant.taskdefs.PumpStreamHandler$ThreadWithPumper)
.class public Lorg/apache/tools/ant/taskdefs/PumpStreamHandler$ThreadWithPumper;
.super Ljava/lang/Thread;
.source "PumpStreamHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ThreadWithPumper"
.end annotation


# instance fields
.field private final pumper:Lorg/apache/tools/ant/taskdefs/StreamPumper;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/StreamPumper;)V
    .registers 2

    .line 308
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 309
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler$ThreadWithPumper;->pumper:Lorg/apache/tools/ant/taskdefs/StreamPumper;

    return-void
.end method


# virtual methods
.method protected getPumper()Lorg/apache/tools/ant/taskdefs/StreamPumper;
    .registers 2

    .line 312
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler$ThreadWithPumper;->pumper:Lorg/apache/tools/ant/taskdefs/StreamPumper;

    return-object v0
.end method
