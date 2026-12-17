###### Class org.apache.tools.ant.taskdefs.Retry (org.apache.tools.ant.taskdefs.Retry)
.class public Lorg/apache/tools/ant/taskdefs/Retry;
.super Lorg/apache/tools/ant/Task;
.source "Retry.java"

# interfaces
.implements Lorg/apache/tools/ant/TaskContainer;


# instance fields
.field private nestedTask:Lorg/apache/tools/ant/Task;

.field private retryCount:I

.field private retryDelay:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x1

    .line 39
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Retry;->retryCount:I

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Retry;->retryDelay:I

    return-void
.end method


# virtual methods
.method public declared-synchronized addTask(Lorg/apache/tools/ant/Task;)V
    .registers 3

    monitor-enter p0

    .line 52
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Retry;->nestedTask:Lorg/apache/tools/ant/Task;

    if-nez v0, :cond_9

    .line 56
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Retry;->nestedTask:Lorg/apache/tools/ant/Task;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_11

    .line 57
    monitor-exit p0

    return-void

    .line 53
    :cond_9
    :try_start_9
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "The retry task container accepts a single nested task (which may be a sequential task container)"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_11

    :catchall_11
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public execute()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 86
    :goto_7
    iget v3, p0, Lorg/apache/tools/ant/taskdefs/Retry;->retryCount:I

    if-gt v2, v3, :cond_93

    .line 88
    :try_start_b
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Retry;->nestedTask:Lorg/apache/tools/ant/Task;

    invoke-virtual {v3}, Lorg/apache/tools/ant/Task;->perform()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_10} :catch_12

    goto/16 :goto_93

    :catch_12
    move-exception v3

    .line 91
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    iget v4, p0, Lorg/apache/tools/ant/taskdefs/Retry;->retryCount:I

    const/4 v5, 0x2

    if-ge v2, v4, :cond_6d

    .line 98
    iget v4, p0, Lorg/apache/tools/ant/taskdefs/Retry;->retryDelay:I

    const-string v6, "Attempt ["

    if-lez v4, :cond_45

    .line 99
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "]: error occurred; retrying after "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, p0, Lorg/apache/tools/ant/taskdefs/Retry;->retryDelay:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " ms..."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_58

    .line 101
    :cond_45
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "]: error occurred; retrying..."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 103
    :goto_58
    invoke-virtual {p0, v4, v3, v5}, Lorg/apache/tools/ant/taskdefs/Retry;->log(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .line 104
    invoke-static {}, Ljava/lang/System;->lineSeparator()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    iget v3, p0, Lorg/apache/tools/ant/taskdefs/Retry;->retryDelay:I

    if-lez v3, :cond_6a

    int-to-long v3, v3

    .line 107
    :try_start_67
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6a
    .catch Ljava/lang/InterruptedException; {:try_start_67 .. :try_end_6a} :catch_6a

    :catch_6a
    :cond_6a
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 93
    :cond_6d
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Retry;->nestedTask:Lorg/apache/tools/ant/Task;

    .line 95
    invoke-virtual {v4}, Lorg/apache/tools/ant/Task;->getTaskName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    iget v1, p0, Lorg/apache/tools/ant/taskdefs/Retry;->retryCount:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x1

    aput-object v1, v3, v4

    aput-object v0, v3, v5

    const-string v0, "Task [%s] failed after [%d] attempts; giving up.%nError messages:%n%s"

    .line 93
    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 95
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Retry;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v2

    :cond_93
    :goto_93
    return-void
.end method

.method public setRetryCount(I)V
    .registers 2

    .line 64
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Retry;->retryCount:I

    return-void
.end method

.method public setRetryDelay(I)V
    .registers 3

    if-ltz p1, :cond_5

    .line 76
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Retry;->retryDelay:I

    return-void

    .line 74
    :cond_5
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "retryDelay must be a non-negative number"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
