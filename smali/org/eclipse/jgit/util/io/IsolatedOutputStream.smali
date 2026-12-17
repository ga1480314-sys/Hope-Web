###### Class org.eclipse.jgit.util.io.IsolatedOutputStream (org.eclipse.jgit.util.io.IsolatedOutputStream)
.class public Lorg/eclipse/jgit/util/io/IsolatedOutputStream;
.super Ljava/io/OutputStream;
.source "IsolatedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/io/IsolatedOutputStream$NamedThreadFactory;
    }
.end annotation


# instance fields
.field private final copier:Ljava/util/concurrent/ExecutorService;

.field private final dst:Ljava/io/OutputStream;

.field private pending:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 10

    .line 55
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 56
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->dst:Ljava/io/OutputStream;

    .line 57
    new-instance p1, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 58
    new-instance v6, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v0, 0x1

    invoke-direct {v6, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v7, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$NamedThreadFactory;

    const/4 v0, 0x0

    invoke-direct {v7, v0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$NamedThreadFactory;-><init>(Lorg/eclipse/jgit/util/io/IsolatedOutputStream$NamedThreadFactory;)V

    move-object v0, p1

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 57
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->copier:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private checkClosed()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->copier:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 158
    :cond_9
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->closed:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static checkedGet(Ljava/util/concurrent/Future;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    :try_start_0
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_3} :catch_f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 182
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_f
    move-exception p0

    .line 180
    invoke-static {p0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->interrupted(Ljava/lang/InterruptedException;)Ljava/io/InterruptedIOException;

    move-result-object p0

    throw p0
.end method

.method private cleanClose()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    new-instance v0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda3;-><init>(Lorg/eclipse/jgit/util/io/IsolatedOutputStream;)V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->execute(Ljava/util/concurrent/Callable;)V

    return-void
.end method

.method private dirtyClose()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->pending:Ljava/util/concurrent/Future;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 139
    :try_start_6
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->copier:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/util/io/IsolatedOutputStream;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0
    :try_end_11
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_6 .. :try_end_11} :catch_30

    .line 147
    :try_start_11
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xc8

    invoke-interface {v0, v3, v4, v2}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_18
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_18} :catch_26
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_11 .. :try_end_18} :catch_24
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_11 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception v0

    .line 152
    new-instance v1, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_24
    move-exception v2

    goto :goto_27

    :catch_26
    move-exception v2

    .line 149
    :goto_27
    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 150
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_30
    move-exception v0

    .line 144
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private execute(Ljava/util/concurrent/Callable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->pending:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_7

    .line 165
    invoke-static {v0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->checkedGet(Ljava/util/concurrent/Future;)V

    .line 168
    :cond_7
    :try_start_7
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->copier:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->pending:Ljava/util/concurrent/Future;
    :try_end_f
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_7 .. :try_end_f} :catch_16

    .line 172
    invoke-static {p1}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->checkedGet(Ljava/util/concurrent/Future;)V

    const/4 p1, 0x0

    .line 173
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->pending:Ljava/util/concurrent/Future;

    return-void

    :catch_16
    move-exception p1

    .line 170
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static interrupted(Ljava/lang/InterruptedException;)Ljava/io/InterruptedIOException;
    .registers 2

    .line 187
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    .line 188
    invoke-virtual {v0, p0}, Ljava/io/InterruptedIOException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-object v0
.end method

.method private tryCleanClose()Z
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 111
    :try_start_2
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->pending:Ljava/util/concurrent/Future;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    invoke-interface {v2, v4, v5, v3}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 112
    iput-object v1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->pending:Ljava/util/concurrent/Future;
    :try_end_d
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_d} :catch_11
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_d} :catch_11
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_d} :catch_e

    return v0

    .line 117
    :catch_e
    iput-object v1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->pending:Ljava/util/concurrent/Future;

    return v0

    :catch_11
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->copier:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_27

    .line 93
    :try_start_8
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->pending:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_17

    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->tryCleanClose()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_17

    .line 96
    :cond_13
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->dirtyClose()V

    goto :goto_1a

    .line 94
    :cond_17
    :goto_17
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->cleanClose()V
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_20

    .line 99
    :goto_1a
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->copier:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    goto :goto_27

    :catchall_20
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->copier:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 100
    throw v0

    :cond_27
    :goto_27
    return-void
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->checkClosed()V

    .line 82
    new-instance v0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda2;-><init>(Lorg/eclipse/jgit/util/io/IsolatedOutputStream;)V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->execute(Ljava/util/concurrent/Callable;)V

    return-void
.end method

.method synthetic lambda$0$org-eclipse-jgit-util-io-IsolatedOutputStream([BII)Ljava/lang/Void;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    const/4 p1, 0x0

    return-object p1
.end method

.method synthetic lambda$1$org-eclipse-jgit-util-io-IsolatedOutputStream()Ljava/lang/Void;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    const/4 v0, 0x0

    return-object v0
.end method

.method synthetic lambda$2$org-eclipse-jgit-util-io-IsolatedOutputStream()Ljava/lang/Void;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    const/4 v0, 0x0

    return-object v0
.end method

.method synthetic lambda$3$org-eclipse-jgit-util-io-IsolatedOutputStream()Ljava/lang/Void;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public write(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [B

    int-to-byte p1, p1

    const/4 v2, 0x0

    aput-byte p1, v1, v2

    .line 64
    invoke-virtual {p0, v1, v2, v0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->checkClosed()V

    .line 72
    new-instance v0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2, p3}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/util/io/IsolatedOutputStream;[BII)V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->execute(Ljava/util/concurrent/Callable;)V

    return-void
.end method

###### Class org.eclipse.jgit.util.io.IsolatedOutputStream.NamedThreadFactory (org.eclipse.jgit.util.io.IsolatedOutputStream$NamedThreadFactory)
.class Lorg/eclipse/jgit/util/io/IsolatedOutputStream$NamedThreadFactory;
.super Ljava/lang/Object;
.source "IsolatedOutputStream.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/io/IsolatedOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NamedThreadFactory"
.end annotation


# static fields
.field private static final cnt:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 193
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$NamedThreadFactory;->cnt:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/util/io/IsolatedOutputStream$NamedThreadFactory;)V
    .registers 2

    .line 192
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$NamedThreadFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 5

    .line 197
    sget-object v0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$NamedThreadFactory;->cnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 198
    new-instance v1, Ljava/lang/StringBuilder;

    const-class v2, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;

    const-string v2, "IsolatedOutputStream-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 199
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v1
.end method

###### Class org.eclipse.jgit.util.io.IsolatedOutputStream$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.io.IsolatedOutputStream$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/util/io/IsolatedOutputStream;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->lambda$3$org-eclipse-jgit-util-io-IsolatedOutputStream()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.io.IsolatedOutputStream$$ExternalSyntheticLambda1 (org.eclipse.jgit.util.io.IsolatedOutputStream$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;

.field public final synthetic f$1:[B

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/util/io/IsolatedOutputStream;[BII)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;

    iput-object p2, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;->f$1:[B

    iput p3, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;->f$2:I

    iput p4, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;->f$3:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;->f$1:[B

    iget v2, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;->f$2:I

    iget v3, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda1;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->lambda$0$org-eclipse-jgit-util-io-IsolatedOutputStream([BII)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.io.IsolatedOutputStream$$ExternalSyntheticLambda2 (org.eclipse.jgit.util.io.IsolatedOutputStream$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/util/io/IsolatedOutputStream;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->lambda$1$org-eclipse-jgit-util-io-IsolatedOutputStream()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.io.IsolatedOutputStream$$ExternalSyntheticLambda3 (org.eclipse.jgit.util.io.IsolatedOutputStream$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/util/io/IsolatedOutputStream;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/util/io/IsolatedOutputStream$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/util/io/IsolatedOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/IsolatedOutputStream;->lambda$2$org-eclipse-jgit-util-io-IsolatedOutputStream()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
