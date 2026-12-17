###### Class org.eclipse.jgit.util.time.ProposedTimestamp (org.eclipse.jgit.util.time.ProposedTimestamp)
.class public abstract Lorg/eclipse/jgit/util/time/ProposedTimestamp;
.super Ljava/lang/Object;
.source "ProposedTimestamp.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blockUntil(Ljava/lang/Iterable;Ljava/time/Duration;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/util/time/ProposedTimestamp;",
            ">;",
            "Ljava/time/Duration;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/TimeoutException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 53
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 54
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 58
    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 59
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    add-long/2addr v2, v0

    :goto_14
    sub-long v0, v2, v0

    const-wide/16 v4, 0x0

    cmp-long p1, v0, v4

    if-ltz p1, :cond_35

    .line 65
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/util/time/ProposedTimestamp;

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/time/ProposedTimestamp;->blockUntil(Ljava/time/Duration;)V

    .line 66
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_34

    .line 67
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_14

    :cond_34
    return-void

    .line 63
    :cond_35
    new-instance p0, Ljava/util/concurrent/TimeoutException;

    invoke-direct {p0}, Ljava/util/concurrent/TimeoutException;-><init>()V

    throw p0
.end method


# virtual methods
.method public abstract blockUntil(Ljava/time/Duration;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation
.end method

.method public close()V
    .registers 1

    return-void
.end method

.method public date()Ljava/util/Date;
    .registers 4

    .line 152
    new-instance v0, Ljava/util/Date;

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/time/ProposedTimestamp;->millis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public instant()Ljava/time/Instant;
    .registers 7

    .line 131
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/time/ProposedTimestamp;->micros()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    .line 132
    div-long v4, v0, v2

    .line 133
    rem-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    .line 134
    invoke-static {v4, v5, v0, v1}, Ljava/time/Instant;->ofEpochSecond(JJ)Ljava/time/Instant;

    move-result-object v0

    return-object v0
.end method

.method public micros()J
    .registers 3

    .line 122
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/time/ProposedTimestamp;->read(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    return-wide v0
.end method

.method public millis()J
    .registers 3

    .line 113
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/time/ProposedTimestamp;->read(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    return-wide v0
.end method

.method public abstract read(Ljava/util/concurrent/TimeUnit;)J
.end method

.method public timestamp()Ljava/sql/Timestamp;
    .registers 2

    .line 143
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/time/ProposedTimestamp;->instant()Ljava/time/Instant;

    move-result-object v0

    invoke-static {v0}, Ljava/sql/Timestamp;->from(Ljava/time/Instant;)Ljava/sql/Timestamp;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 168
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/time/ProposedTimestamp;->instant()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
