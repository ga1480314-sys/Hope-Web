###### Class io.reactivex.internal.schedulers.SchedulerMultiWorkerSupport (io.reactivex.internal.schedulers.SchedulerMultiWorkerSupport)
.class public interface abstract Lio/reactivex/internal/schedulers/SchedulerMultiWorkerSupport;
.super Ljava/lang/Object;
.source "SchedulerMultiWorkerSupport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/reactivex/internal/schedulers/SchedulerMultiWorkerSupport$WorkerCallback;
    }
.end annotation


# virtual methods
.method public abstract createWorkers(ILio/reactivex/internal/schedulers/SchedulerMultiWorkerSupport$WorkerCallback;)V
.end method

###### Class io.reactivex.internal.schedulers.SchedulerMultiWorkerSupport.WorkerCallback (io.reactivex.internal.schedulers.SchedulerMultiWorkerSupport$WorkerCallback)
.class public interface abstract Lio/reactivex/internal/schedulers/SchedulerMultiWorkerSupport$WorkerCallback;
.super Ljava/lang/Object;
.source "SchedulerMultiWorkerSupport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/reactivex/internal/schedulers/SchedulerMultiWorkerSupport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "WorkerCallback"
.end annotation


# virtual methods
.method public abstract onWorker(ILio/reactivex/Scheduler$Worker;)V
.end method
