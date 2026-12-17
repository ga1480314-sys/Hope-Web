###### Class textwarrior.common.Flag (textwarrior.common.Flag)
.class public Ltextwarrior/common/Flag;
.super Ljava/lang/Object;
.source "Flag.java"


# instance fields
.field private state:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Ltextwarrior/common/Flag;->state:Z

    return-void
.end method


# virtual methods
.method public final declared-synchronized clear()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 19
    :try_start_2
    iput-boolean v0, p0, Ltextwarrior/common/Flag;->state:Z
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 20
    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized isSet()Z
    .registers 2

    monitor-enter p0

    .line 23
    :try_start_1
    iget-boolean v0, p0, Ltextwarrior/common/Flag;->state:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized set()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x1

    .line 15
    :try_start_2
    iput-boolean v0, p0, Ltextwarrior/common/Flag;->state:Z
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 16
    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method
