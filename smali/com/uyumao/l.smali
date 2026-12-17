###### Class com.uyumao.l (com.uyumao.l)
.class public Lcom/uyumao/l;
.super Ljava/lang/Object;
.source "SingleThreadUtil.java"


# static fields
.field public static a:Lcom/uyumao/l;


# instance fields
.field public b:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/uyumao/l;
    .registers 2

    .line 1
    sget-object v0, Lcom/uyumao/l;->a:Lcom/uyumao/l;

    if-nez v0, :cond_17

    .line 2
    const-class v0, Lcom/uyumao/l;

    monitor-enter v0

    .line 3
    :try_start_7
    sget-object v1, Lcom/uyumao/l;->a:Lcom/uyumao/l;

    if-nez v1, :cond_12

    .line 4
    new-instance v1, Lcom/uyumao/l;

    invoke-direct {v1}, Lcom/uyumao/l;-><init>()V

    sput-object v1, Lcom/uyumao/l;->a:Lcom/uyumao/l;

    .line 6
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 8
    :cond_17
    :goto_17
    sget-object v0, Lcom/uyumao/l;->a:Lcom/uyumao/l;

    return-object v0
.end method


# virtual methods
.method public b()Ljava/util/concurrent/ExecutorService;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/uyumao/l;->b:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_16

    .line 2
    const-class v0, Lcom/uyumao/l;

    monitor-enter v0

    .line 3
    :try_start_7
    iget-object v1, p0, Lcom/uyumao/l;->b:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_11

    .line 4
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/uyumao/l;->b:Ljava/util/concurrent/ExecutorService;

    .line 6
    :cond_11
    monitor-exit v0

    goto :goto_16

    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_13

    throw v1

    .line 8
    :cond_16
    :goto_16
    iget-object v0, p0, Lcom/uyumao/l;->b:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method
