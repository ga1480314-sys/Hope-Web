###### Class com.efs.sdk.h5pagesdk.a (com.efs.sdk.h5pagesdk.a)
.class public Lcom/efs/sdk/h5pagesdk/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "com.efs.sdk.h5pagesdk.a"

.field private static volatile i:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private static j:Ljava/util/concurrent/ThreadFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 40
    new-instance v0, Lcom/efs/sdk/h5pagesdk/a$1;

    invoke-direct {v0}, Lcom/efs/sdk/h5pagesdk/a$1;-><init>()V

    sput-object v0, Lcom/efs/sdk/h5pagesdk/a;->j:Ljava/util/concurrent/ThreadFactory;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .registers 4

    .line 14
    sget-object v0, Lcom/efs/sdk/h5pagesdk/a;->i:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez v0, :cond_1a

    .line 15
    const-class v0, Lcom/efs/sdk/h5pagesdk/a;

    monitor-enter v0

    .line 16
    :try_start_7
    sget-object v1, Lcom/efs/sdk/h5pagesdk/a;->i:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez v1, :cond_15

    .line 17
    new-instance v1, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v2, Lcom/efs/sdk/h5pagesdk/a;->j:Ljava/util/concurrent/ThreadFactory;

    const/4 v3, 0x4

    invoke-direct {v1, v3, v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    sput-object v1, Lcom/efs/sdk/h5pagesdk/a;->i:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 19
    :cond_15
    monitor-exit v0

    goto :goto_1a

    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_17

    throw v1

    .line 21
    :cond_1a
    :goto_1a
    sget-object v0, Lcom/efs/sdk/h5pagesdk/a;->i:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object v0
.end method

.method public static execute(Ljava/lang/Runnable;)V
    .registers 2

    .line 26
    :try_start_0
    invoke-static {}, Lcom/efs/sdk/h5pagesdk/a;->a()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    return-void

    :catchall_8
    move-exception p0

    .line 28
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

###### Class com.efs.sdk.h5pagesdk.a.AnonymousClass1 (com.efs.sdk.h5pagesdk.a$1)
.class final Lcom/efs/sdk/h5pagesdk/a$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/h5pagesdk/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field private k:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/efs/sdk/h5pagesdk/a$1;->k:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 5

    .line 45
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 46
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "H5ThreadPoolExecutor"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/efs/sdk/h5pagesdk/a$1;->k:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 47
    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    return-object v0
.end method
