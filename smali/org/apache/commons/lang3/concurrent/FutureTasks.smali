###### Class org.apache.commons.lang3.concurrent.FutureTasks (org.apache.commons.lang3.concurrent.FutureTasks)
.class public Lorg/apache/commons/lang3/concurrent/FutureTasks;
.super Ljava/lang/Object;
.source "FutureTasks.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static run(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/FutureTask;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;)",
            "Ljava/util/concurrent/FutureTask<",
            "TV;>;"
        }
    .end annotation

    .line 41
    new-instance v0, Ljava/util/concurrent/FutureTask;

    invoke-direct {v0, p0}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 42
    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->run()V

    return-object v0
.end method
