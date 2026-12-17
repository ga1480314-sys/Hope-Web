###### Class com.umeng.pagesdk.PageConfigManger (com.umeng.pagesdk.PageConfigManger)
.class public Lcom/umeng/pagesdk/PageConfigManger;
.super Ljava/lang/Object;


# static fields
.field public static final APM_FPSPERF_COLLECT_INTERVAL:Ljava/lang/String; = "apm_pageperf_collect_interval"

.field public static final APM_FPSPERF_COLLECT_INTERVAL_TOGETHER:Ljava/lang/String; = "apm_pageperf_collect_interval_together"

.field public static final APM_FPSPERF_COLLECT_MAX_PERIOD_SEC:Ljava/lang/String; = "apm_pageperf_collect_max_period_sec"


# instance fields
.field private final a:Ljava/lang/String;

.field private b:Landroid/content/Context;

.field private c:Lcom/efs/sdk/base/EfsReporter;

.field private d:I

.field private final e:I

.field private f:I

.field private g:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V
    .registers 22

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const-string v1, "PageConfigManager"

    iput-object v1, v0, Lcom/umeng/pagesdk/PageConfigManger;->a:Ljava/lang/String;

    const/16 v2, 0x64

    iput v2, v0, Lcom/umeng/pagesdk/PageConfigManger;->d:I

    const/4 v3, 0x0

    iput v3, v0, Lcom/umeng/pagesdk/PageConfigManger;->e:I

    iput-boolean v3, v0, Lcom/umeng/pagesdk/PageConfigManger;->g:Z

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iput-object v4, v0, Lcom/umeng/pagesdk/PageConfigManger;->b:Landroid/content/Context;

    move-object/from16 v5, p2

    iput-object v5, v0, Lcom/umeng/pagesdk/PageConfigManger;->c:Lcom/efs/sdk/base/EfsReporter;

    const-string v5, "efs_page"

    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v6, "apm_pageperf_sampling_rate_last"

    if-eqz v4, :cond_2c

    invoke-interface {v4, v6, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lcom/umeng/pagesdk/PageConfigManger;->f:I

    :cond_2c
    iget-object v4, v0, Lcom/umeng/pagesdk/PageConfigManger;->b:Landroid/content/Context;

    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v7, "apm_pageperf_sampling_rate"

    const/4 v8, -0x1

    if-eqz v4, :cond_3c

    invoke-interface {v4, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    goto :goto_3d

    :cond_3c
    move v4, v8

    :goto_3d
    iget-object v9, v0, Lcom/umeng/pagesdk/PageConfigManger;->c:Lcom/efs/sdk/base/EfsReporter;

    const-string v10, "apm_pageperf_collect_interval_together"

    const-string v11, "apm_pageperf_collect_max_period_sec"

    const-string v12, "apm_pageperf_collect_interval"

    filled-new-array {v7, v12, v10, v11}, [Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lcom/umeng/pagesdk/PageConfigManger$1;

    invoke-direct {v10, v0}, Lcom/umeng/pagesdk/PageConfigManger$1;-><init>(Lcom/umeng/pagesdk/PageConfigManger;)V

    invoke-virtual {v9, v7, v10}, Lcom/efs/sdk/base/EfsReporter;->getAllSdkConfig([Ljava/lang/String;Lcom/efs/sdk/base/observer/IConfigCallback;)V

    if-eq v4, v8, :cond_55

    iput v4, v0, Lcom/umeng/pagesdk/PageConfigManger;->d:I

    :cond_55
    invoke-static {}, Lcom/efs/sdk/base/samplingwhitelist/SamplingWhiteListUtil;->isHitWL()Z

    move-result v4

    const/4 v7, 0x1

    if-eqz v4, :cond_5e

    goto/16 :goto_144

    :cond_5e
    iget-object v4, v0, Lcom/umeng/pagesdk/PageConfigManger;->b:Landroid/content/Context;

    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v8, "03f870871950c148387b251894ed3e88"

    const-wide/16 v9, 0x0

    if-eqz v4, :cond_6f

    invoke-interface {v4, v8, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v11

    goto :goto_70

    :cond_6f
    move-wide v11, v9

    :goto_70
    const-string v13, "8f2f54c08600aa25915617fa1371441b"

    if-eqz v4, :cond_79

    invoke-interface {v4, v13, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v14

    goto :goto_7a

    :cond_79
    move v14, v3

    :goto_7a
    iget v15, v0, Lcom/umeng/pagesdk/PageConfigManger;->d:I

    if-nez v15, :cond_a3

    if-eqz v14, :cond_8e

    if-eqz v4, :cond_8e

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_8e

    invoke-interface {v1, v13, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_8e
    cmp-long v1, v11, v9

    if-eqz v1, :cond_a0

    if-eqz v4, :cond_a0

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_a0

    invoke-interface {v1, v8, v9, v10}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_a0
    :goto_a0
    move v7, v3

    goto/16 :goto_144

    :cond_a3
    iget v4, v0, Lcom/umeng/pagesdk/PageConfigManger;->f:I

    if-eq v15, v4, :cond_a9

    move v4, v7

    goto :goto_aa

    :cond_a9
    move v4, v3

    :goto_aa
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iget v10, v0, Lcom/umeng/pagesdk/PageConfigManger;->d:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    sub-long v15, v15, v17

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const-wide/32 v15, 0x5265c00

    if-eqz v14, :cond_e0

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    cmp-long v12, v17, v15

    if-gez v12, :cond_e0

    if-nez v4, :cond_e0

    sget-boolean v2, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz v2, :cond_144

    const-string v2, "check in page rate. check in allready."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_144

    :cond_e0
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    cmp-long v9, v17, v15

    if-gez v9, :cond_f5

    if-eqz v4, :cond_eb

    goto :goto_f5

    :cond_eb
    sget-boolean v2, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz v2, :cond_a0

    const-string v2, "check in page rate. un repeat check in 24 hour!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a0

    :cond_f5
    :goto_f5
    if-eqz v10, :cond_107

    if-ne v10, v2, :cond_fb

    :goto_f9
    move v2, v7

    goto :goto_108

    :cond_fb
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    invoke-virtual {v4, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    if-gt v2, v10, :cond_107

    goto :goto_f9

    :cond_107
    move v2, v3

    :goto_108
    if-eqz v2, :cond_114

    sget-boolean v2, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz v2, :cond_11e

    const-string v2, "check in page rate. random check in"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11e

    :cond_114
    sget-boolean v2, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz v2, :cond_11d

    const-string v2, "check in page rate. random not check in!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11d
    move v7, v3

    :cond_11e
    :goto_11e
    iget-object v1, v0, Lcom/umeng/pagesdk/PageConfigManger;->b:Landroid/content/Context;

    invoke-virtual {v1, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_132

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    if-eqz v2, :cond_132

    invoke-interface {v2, v13, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_132
    if-eqz v1, :cond_144

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_144

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-interface {v1, v8, v9, v10}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_144
    :goto_144
    iput-boolean v7, v0, Lcom/umeng/pagesdk/PageConfigManger;->g:Z

    iget-object v1, v0, Lcom/umeng/pagesdk/PageConfigManger;->b:Landroid/content/Context;

    invoke-virtual {v1, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_15c

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_15c

    iget v2, v0, Lcom/umeng/pagesdk/PageConfigManger;->d:I

    invoke-interface {v1, v6, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_15c
    return-void
.end method

.method static synthetic a(Lcom/umeng/pagesdk/PageConfigManger;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/umeng/pagesdk/PageConfigManger;->b:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public enableTracer()Z
    .registers 2

    iget-boolean v0, p0, Lcom/umeng/pagesdk/PageConfigManger;->g:Z

    return v0
.end method

###### Class com.umeng.pagesdk.PageConfigManger.AnonymousClass1 (com.umeng.pagesdk.PageConfigManger$1)
.class final Lcom/umeng/pagesdk/PageConfigManger$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/efs/sdk/base/observer/IConfigCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/pagesdk/PageConfigManger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/pagesdk/PageConfigManger;


# direct methods
.method constructor <init>(Lcom/umeng/pagesdk/PageConfigManger;)V
    .registers 2

    iput-object p1, p0, Lcom/umeng/pagesdk/PageConfigManger$1;->a:Lcom/umeng/pagesdk/PageConfigManger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChange(Ljava/util/Map;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "apm_pageperf_collect_max_period_sec"

    const-string v1, "apm_pageperf_collect_interval_together"

    const-string v2, "apm_pageperf_collect_interval"

    const-string v3, "apm_pageperf_sampling_rate"

    :try_start_8
    iget-object v4, p0, Lcom/umeng/pagesdk/PageConfigManger$1;->a:Lcom/umeng/pagesdk/PageConfigManger;

    invoke-static {v4}, Lcom/umeng/pagesdk/PageConfigManger;->a(Lcom/umeng/pagesdk/PageConfigManger;)Landroid/content/Context;

    move-result-object v4

    const-string v5, "efs_page"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    if-eqz v4, :cond_6c

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    if-eqz v4, :cond_6c

    if-eqz p1, :cond_6c

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_30

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_30
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_44

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float/2addr v3, v5

    invoke-interface {v4, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    :cond_44
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_55

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v4, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_55
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_69

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v5, 0x3e8

    mul-long/2addr v1, v5

    invoke-interface {v4, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    :cond_69
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_6c
    .catchall {:try_start_8 .. :try_end_6c} :catchall_6d

    :cond_6c
    return-void

    :catchall_6d
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
