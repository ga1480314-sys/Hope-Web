###### Class com.umeng.analytics.pro.ae (com.umeng.analytics.pro.ae)
.class public Lcom/umeng/analytics/pro/ae;
.super Ljava/lang/Object;
.source "IntervalPeriodCondition.java"

# interfaces
.implements Lcom/umeng/analytics/pro/aa;


# instance fields
.field private a:Ljava/lang/String;

.field private b:J


# direct methods
.method public constructor <init>(Ljava/lang/String;J)V
    .registers 4

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/umeng/analytics/pro/ae;->a:Ljava/lang/String;

    .line 16
    iput-wide p2, p0, Lcom/umeng/analytics/pro/ae;->b:J

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 8

    const-string v0, "internal period skipped. elapse: "

    const-string v1, "interval_"

    .line 23
    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/umeng/analytics/pro/ae;->a:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 26
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    if-eqz v2, :cond_52

    const-wide/16 v3, 0x0

    .line 28
    invoke-interface {v2, v1, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 29
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 31
    iget-wide v1, p0, Lcom/umeng/analytics/pro/ae;->b:J

    const-wide/16 v5, 0x3e8

    mul-long/2addr v1, v5

    cmp-long v1, v3, v1

    if-lez v1, :cond_33

    const/4 v0, 0x1

    return v0

    :cond_33
    const-string v1, "MobclickRT"

    .line 36
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; config: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/umeng/analytics/pro/ae;->b:J

    mul-long/2addr v2, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_52
    .catchall {:try_start_4 .. :try_end_52} :catchall_52

    :catchall_52
    :cond_52
    const/4 v0, 0x0

    return v0
.end method

.method public b()Z
    .registers 2

    .line 47
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/ae;->a()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public c()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method
