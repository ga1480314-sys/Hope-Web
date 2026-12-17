###### Class org.eclipse.jgit.util.time.MonotonicSystemClock (org.eclipse.jgit.util.time.MonotonicSystemClock)
.class public Lorg/eclipse/jgit/util/time/MonotonicSystemClock;
.super Ljava/lang/Object;
.source "MonotonicSystemClock.java"

# interfaces
.implements Lorg/eclipse/jgit/util/time/MonotonicClock;


# static fields
.field private static final before:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 27
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/time/MonotonicSystemClock;->before:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static nowMicros()J
    .registers 7

    .line 30
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMicros(J)J

    move-result-wide v0

    .line 32
    :cond_a
    sget-object v2, Lorg/eclipse/jgit/util/time/MonotonicSystemClock;->before:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    const-wide/16 v5, 0x1

    add-long/2addr v5, v3

    .line 33
    invoke-static {v5, v6, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 34
    invoke-virtual {v2, v3, v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v2

    if-eqz v2, :cond_a

    return-wide v5
.end method


# virtual methods
.method public propose()Lorg/eclipse/jgit/util/time/ProposedTimestamp;
    .registers 4

    .line 43
    invoke-static {}, Lorg/eclipse/jgit/util/time/MonotonicSystemClock;->nowMicros()J

    move-result-wide v0

    .line 44
    new-instance v2, Lorg/eclipse/jgit/util/time/MonotonicSystemClock$1;

    invoke-direct {v2, p0, v0, v1}, Lorg/eclipse/jgit/util/time/MonotonicSystemClock$1;-><init>(Lorg/eclipse/jgit/util/time/MonotonicSystemClock;J)V

    return-object v2
.end method

###### Class org.eclipse.jgit.util.time.MonotonicSystemClock.AnonymousClass1 (org.eclipse.jgit.util.time.MonotonicSystemClock$1)
.class Lorg/eclipse/jgit/util/time/MonotonicSystemClock$1;
.super Lorg/eclipse/jgit/util/time/ProposedTimestamp;
.source "MonotonicSystemClock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/util/time/MonotonicSystemClock;->propose()Lorg/eclipse/jgit/util/time/ProposedTimestamp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/util/time/MonotonicSystemClock;

.field private final synthetic val$u:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/time/MonotonicSystemClock;J)V
    .registers 4

    .line 44
    iput-object p1, p0, Lorg/eclipse/jgit/util/time/MonotonicSystemClock$1;->this$0:Lorg/eclipse/jgit/util/time/MonotonicSystemClock;

    iput-wide p2, p0, Lorg/eclipse/jgit/util/time/MonotonicSystemClock$1;->val$u:J

    invoke-direct {p0}, Lorg/eclipse/jgit/util/time/ProposedTimestamp;-><init>()V

    return-void
.end method


# virtual methods
.method public blockUntil(Ljava/time/Duration;)V
    .registers 2

    return-void
.end method

.method public read(Ljava/util/concurrent/TimeUnit;)J
    .registers 5

    .line 47
    iget-wide v0, p0, Lorg/eclipse/jgit/util/time/MonotonicSystemClock$1;->val$u:J

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    return-wide v0
.end method
