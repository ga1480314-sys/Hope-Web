###### Class com.efs.sdk.net.a.a.e (com.efs.sdk.net.a.a.e)
.class public final Lcom/efs/sdk/net/a/a/e;
.super Ljava/io/FilterOutputStream;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/net/a/a/e$a;
    }
.end annotation


# static fields
.field private static final b:Ljava/util/concurrent/ExecutorService;


# instance fields
.field private final a:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/efs/sdk/net/a/a/e;->b:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>(Ljava/io/OutputStream;Ljava/util/concurrent/Future;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 48
    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 49
    iput-object p2, p0, Lcom/efs/sdk/net/a/a/e;->a:Ljava/util/concurrent/Future;

    return-void
.end method

.method public static a(Ljava/io/OutputStream;)Lcom/efs/sdk/net/a/a/e;
    .registers 5

    .line 38
    new-instance v0, Ljava/io/PipedInputStream;

    invoke-direct {v0}, Ljava/io/PipedInputStream;-><init>()V

    .line 39
    new-instance v1, Ljava/io/PipedOutputStream;

    invoke-direct {v1, v0}, Ljava/io/PipedOutputStream;-><init>(Ljava/io/PipedInputStream;)V

    .line 41
    sget-object v2, Lcom/efs/sdk/net/a/a/e;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/efs/sdk/net/a/a/e$a;

    invoke-direct {v3, v0, p0}, Lcom/efs/sdk/net/a/a/e$a;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    .line 44
    new-instance v0, Lcom/efs/sdk/net/a/a/e;

    invoke-direct {v0, v1, p0}, Lcom/efs/sdk/net/a/a/e;-><init>(Ljava/io/OutputStream;Ljava/util/concurrent/Future;)V

    return-object v0
.end method

.method private static a(Ljava/util/concurrent/Future;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Future<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 72
    :catch_0
    :try_start_0
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_4} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 76
    invoke-virtual {p0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 77
    const-class v0, Ljava/io/IOException;

    invoke-static {p0, v0}, Lcom/efs/sdk/net/a/a/d;->a(Ljava/lang/Throwable;Ljava/lang/Class;)V

    .line 1022
    const-class v0, Ljava/lang/Error;

    invoke-static {p0, v0}, Lcom/efs/sdk/net/a/a/d;->a(Ljava/lang/Throwable;Ljava/lang/Class;)V

    .line 1023
    const-class v0, Ljava/lang/RuntimeException;

    invoke-static {p0, v0}, Lcom/efs/sdk/net/a/a/d;->a(Ljava/lang/Throwable;Ljava/lang/Class;)V

    .line 1024
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public final close()V
    .registers 3

    .line 56
    :try_start_0
    invoke-super {p0}, Ljava/io/FilterOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_9

    .line 60
    iget-object v0, p0, Lcom/efs/sdk/net/a/a/e;->a:Ljava/util/concurrent/Future;

    invoke-static {v0}, Lcom/efs/sdk/net/a/a/e;->a(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    return-void

    :catchall_9
    move-exception v0

    :try_start_a
    iget-object v1, p0, Lcom/efs/sdk/net/a/a/e;->a:Ljava/util/concurrent/Future;

    invoke-static {v1}, Lcom/efs/sdk/net/a/a/e;->a(Ljava/util/concurrent/Future;)Ljava/lang/Object;
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_f} :catch_f

    .line 66
    :catch_f
    throw v0
.end method

###### Class com.efs.sdk.net.a.a.e.a (com.efs.sdk.net.a.a.e$a)
.class final Lcom/efs/sdk/net/a/a/e$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/net/a/a/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private final a:Ljava/io/InputStream;

.field private final b:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 3

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lcom/efs/sdk/net/a/a/e$a;->a:Ljava/io/InputStream;

    .line 89
    iput-object p2, p0, Lcom/efs/sdk/net/a/a/e$a;->b:Ljava/io/OutputStream;

    return-void
.end method

.method private a()Ljava/lang/Void;
    .registers 4

    .line 94
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    iget-object v1, p0, Lcom/efs/sdk/net/a/a/e$a;->a:Ljava/io/InputStream;

    invoke-direct {v0, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .line 96
    :try_start_7
    iget-object v1, p0, Lcom/efs/sdk/net/a/a/e$a;->b:Ljava/io/OutputStream;

    const/16 v2, 0x400

    new-array v2, v2, [B

    invoke-static {v0, v1, v2}, Lcom/efs/sdk/net/a/a/i;->a(Ljava/io/InputStream;Ljava/io/OutputStream;[B)V
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_1a

    .line 98
    invoke-virtual {v0}, Ljava/util/zip/GZIPInputStream;->close()V

    .line 99
    iget-object v0, p0, Lcom/efs/sdk/net/a/a/e$a;->b:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    const/4 v0, 0x0

    return-object v0

    :catchall_1a
    move-exception v1

    .line 98
    invoke-virtual {v0}, Ljava/util/zip/GZIPInputStream;->close()V

    .line 99
    iget-object v0, p0, Lcom/efs/sdk/net/a/a/e$a;->b:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 100
    throw v1
.end method


# virtual methods
.method public final synthetic call()Ljava/lang/Object;
    .registers 2

    .line 83
    invoke-direct {p0}, Lcom/efs/sdk/net/a/a/e$a;->a()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
