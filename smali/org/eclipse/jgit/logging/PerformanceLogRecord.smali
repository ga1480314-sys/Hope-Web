###### Class org.eclipse.jgit.logging.PerformanceLogRecord (org.eclipse.jgit.logging.PerformanceLogRecord)
.class public Lorg/eclipse/jgit/logging/PerformanceLogRecord;
.super Ljava/lang/Object;
.source "PerformanceLogRecord.java"


# instance fields
.field private durationMs:J

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;J)V
    .registers 4

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lorg/eclipse/jgit/logging/PerformanceLogRecord;->name:Ljava/lang/String;

    .line 35
    iput-wide p2, p0, Lorg/eclipse/jgit/logging/PerformanceLogRecord;->durationMs:J

    return-void
.end method


# virtual methods
.method public getDurationMs()J
    .registers 3

    .line 53
    iget-wide v0, p0, Lorg/eclipse/jgit/logging/PerformanceLogRecord;->durationMs:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/logging/PerformanceLogRecord;->name:Ljava/lang/String;

    return-object v0
.end method
