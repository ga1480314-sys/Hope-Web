###### Class com.umeng.analytics.pro.x (com.umeng.analytics.pro.x)
.class Lcom/umeng/analytics/pro/x;
.super Ljava/lang/Object;
.source "SessionIdGenerateServiceImpl.java"

# interfaces
.implements Lcom/umeng/analytics/pro/w;


# instance fields
.field private a:J


# direct methods
.method constructor <init>()V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    sget-wide v0, Lcom/umeng/analytics/AnalyticsConfig;->kContinueSessionMillis:J

    iput-wide v0, p0, Lcom/umeng/analytics/pro/x;->a:J

    return-void
.end method


# virtual methods
.method public a()J
    .registers 3

    .line 31
    iget-wide v0, p0, Lcom/umeng/analytics/pro/x;->a:J

    return-wide v0
.end method

.method public a(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 39
    invoke-static {p1}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 40
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    if-eqz p1, :cond_25

    .line 46
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 47
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "02:00:00:00:00:00"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/umeng/commonsdk/utils/UMUtils;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 43
    :cond_25
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Appkey is null or empty, Please check!"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(J)V
    .registers 3

    .line 26
    iput-wide p1, p0, Lcom/umeng/analytics/pro/x;->a:J

    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7

    .line 70
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 73
    :try_start_4
    invoke-static {p1}, Lcom/umeng/commonsdk/statistics/internal/PreferenceWrapper;->getDefault(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "session_id"

    .line 75
    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p2, "session_end_time"

    const-wide/16 v2, 0x0

    .line 77
    invoke-interface {p1, p2, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string p2, "a_start_time"

    .line 79
    invoke-interface {p1, p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string p2, "a_end_time"

    .line 80
    invoke-interface {p1, p2, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 83
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_25} :catch_25

    :catch_25
    return-void
.end method

.method public a(JJ)Z
    .registers 13

    .line 54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    const/4 v5, 0x0

    if-eqz v4, :cond_14

    sub-long p1, v0, p1

    .line 56
    iget-wide v6, p0, Lcom/umeng/analytics/pro/x;->a:J

    cmp-long p1, p1, v6

    if-gez p1, :cond_14

    return v5

    :cond_14
    cmp-long p1, p3, v2

    if-lez p1, :cond_21

    sub-long/2addr v0, p3

    .line 62
    iget-wide p1, p0, Lcom/umeng/analytics/pro/x;->a:J

    cmp-long p1, v0, p1

    if-lez p1, :cond_21

    const/4 p1, 0x1

    return p1

    :cond_21
    return v5
.end method
