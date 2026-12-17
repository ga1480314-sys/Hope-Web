###### Class org.eclipse.jgit.util.io.InterruptTimer (org.eclipse.jgit.util.io.InterruptTimer)
.class public final Lorg/eclipse/jgit/util/io/InterruptTimer;
.super Ljava/lang/Object;
.source "InterruptTimer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;,
        Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;,
        Lorg/eclipse/jgit/util/io/InterruptTimer$AutoKiller;
    }
.end annotation


# instance fields
.field final autoKiller:Lorg/eclipse/jgit/util/io/InterruptTimer$AutoKiller;

.field private final state:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;

.field private final thread:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "JGit-InterruptTimer"

    .line 62
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/io/InterruptTimer;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer;->state:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;

    .line 75
    new-instance v1, Lorg/eclipse/jgit/util/io/InterruptTimer$AutoKiller;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/util/io/InterruptTimer$AutoKiller;-><init>(Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;)V

    iput-object v1, p0, Lorg/eclipse/jgit/util/io/InterruptTimer;->autoKiller:Lorg/eclipse/jgit/util/io/InterruptTimer$AutoKiller;

    .line 76
    new-instance v1, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;)V

    iput-object v1, p0, Lorg/eclipse/jgit/util/io/InterruptTimer;->thread:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;

    .line 77
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;->start()V

    return-void
.end method


# virtual methods
.method public begin(I)V
    .registers 6

    if-lez p1, :cond_b

    .line 91
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    .line 92
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer;->state:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->begin(I)V

    return-void

    .line 89
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 90
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidTimeout:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    .line 89
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public end()V
    .registers 2

    .line 99
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer;->state:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->end()V

    return-void
.end method

.method public terminate()V
    .registers 2

    .line 106
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer;->state:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->terminate()V

    .line 108
    :try_start_5
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer;->thread:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;->join()V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_a} :catch_a

    :catch_a
    return-void
.end method

###### Class org.eclipse.jgit.util.io.InterruptTimer.AlarmState (org.eclipse.jgit.util.io.InterruptTimer$AlarmState)
.class final Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;
.super Ljava/lang/Object;
.source "InterruptTimer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/io/InterruptTimer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "AlarmState"
.end annotation


# instance fields
.field private callingThread:Ljava/lang/Thread;

.field private deadline:J

.field private terminated:Z


# direct methods
.method constructor <init>()V
    .registers 2

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->callingThread:Ljava/lang/Thread;

    return-void
.end method

.method private static now()J
    .registers 2

    .line 198
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method declared-synchronized begin(I)V
    .registers 6

    monitor-enter p0

    .line 174
    :try_start_1
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->terminated:Z

    if-nez v0, :cond_18

    .line 176
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->callingThread:Ljava/lang/Thread;

    .line 177
    invoke-static {}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->now()J

    move-result-wide v0

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->deadline:J

    .line 178
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_24

    .line 179
    monitor-exit p0

    return-void

    .line 175
    :cond_18
    :try_start_18
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->timerAlreadyTerminated:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_24
    .catchall {:try_start_18 .. :try_end_24} :catchall_24

    :catchall_24
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized end()V
    .registers 5

    monitor-enter p0

    .line 182
    :try_start_1
    iget-wide v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->deadline:J

    const-wide/16 v2, 0x0

    cmp-long v0, v2, v0

    if-nez v0, :cond_d

    .line 183
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    goto :goto_f

    .line 185
    :cond_d
    iput-wide v2, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->deadline:J

    .line 186
    :goto_f
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    .line 187
    monitor-exit p0

    return-void

    :catchall_14
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized run()V
    .registers 7

    monitor-enter p0

    .line 154
    :catch_1
    :goto_1
    :try_start_1
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->terminated:Z

    if-nez v0, :cond_31

    iget-object v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->callingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_33

    if-nez v0, :cond_e

    goto :goto_31

    .line 156
    :cond_e
    :try_start_e
    iget-wide v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->deadline:J

    const-wide/16 v2, 0x0

    cmp-long v4, v2, v0

    if-gez v4, :cond_2b

    .line 157
    invoke-static {}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->now()J

    move-result-wide v4

    sub-long/2addr v0, v4

    cmp-long v4, v0, v2

    if-gtz v4, :cond_27

    .line 159
    iput-wide v2, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->deadline:J

    .line 160
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->callingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_1

    .line 162
    :cond_27
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    goto :goto_1

    :cond_2b
    const-wide/16 v0, 0x3e8

    .line 165
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_30
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_30} :catch_1
    .catchall {:try_start_e .. :try_end_30} :catchall_33

    goto :goto_1

    .line 171
    :cond_31
    :goto_31
    monitor-exit p0

    return-void

    :catchall_33
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized terminate()V
    .registers 3

    monitor-enter p0

    .line 190
    :try_start_1
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->terminated:Z

    if-nez v0, :cond_f

    const-wide/16 v0, 0x0

    .line 191
    iput-wide v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->deadline:J

    const/4 v0, 0x1

    .line 192
    iput-boolean v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->terminated:Z

    .line 193
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    .line 195
    :cond_f
    monitor-exit p0

    return-void

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

###### Class org.eclipse.jgit.util.io.InterruptTimer.AlarmThread (org.eclipse.jgit.util.io.InterruptTimer$AlarmThread)
.class final Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;
.super Ljava/lang/Thread;
.source "InterruptTimer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/io/InterruptTimer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "AlarmThread"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;)V
    .registers 3

    .line 116
    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 117
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;->setName(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 118
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmThread;->setDaemon(Z)V

    return-void
.end method

###### Class org.eclipse.jgit.util.io.InterruptTimer.AutoKiller (org.eclipse.jgit.util.io.InterruptTimer$AutoKiller)
.class final Lorg/eclipse/jgit/util/io/InterruptTimer$AutoKiller;
.super Ljava/lang/Object;
.source "InterruptTimer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/io/InterruptTimer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AutoKiller"
.end annotation


# instance fields
.field private final state:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;)V
    .registers 2

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AutoKiller;->state:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;

    return-void
.end method


# virtual methods
.method protected finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 137
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/InterruptTimer$AutoKiller;->state:Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/InterruptTimer$AlarmState;->terminate()V

    return-void
.end method
