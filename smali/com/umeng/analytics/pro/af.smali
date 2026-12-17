###### Class com.umeng.analytics.pro.af (com.umeng.analytics.pro.af)
.class public Lcom/umeng/analytics/pro/af;
.super Ljava/lang/Object;
.source "LaunchTimesCondition.java"

# interfaces
.implements Lcom/umeng/analytics/pro/aa;


# instance fields
.field private a:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput p1, p0, Lcom/umeng/analytics/pro/af;->a:I

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 5

    const-wide/16 v0, 0x0

    .line 21
    :try_start_2
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    if-eqz v2, :cond_1b

    const-string v3, "cl_count"

    .line 23
    invoke-interface {v2, v3, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 24
    iget v2, p0, Lcom/umeng/analytics/pro/af;->a:I
    :try_end_14
    .catchall {:try_start_2 .. :try_end_14} :catchall_1b

    int-to-long v2, v2

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1b

    const/4 v0, 0x1

    return v0

    .line 31
    :catchall_1b
    :cond_1b
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "launch times skipped. times: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ; config: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/umeng/analytics/pro/af;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobclickRT"

    invoke-static {v1, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public b()Z
    .registers 2

    .line 37
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/af;->a()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public c()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method
