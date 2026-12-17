###### Class com.umeng.powersdk.PowerConfigManager (com.umeng.powersdk.PowerConfigManager)
.class public Lcom/umeng/powersdk/PowerConfigManager;
.super Ljava/lang/Object;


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

    iput-object v1, v0, Lcom/umeng/powersdk/PowerConfigManager;->a:Ljava/lang/String;

    const/16 v2, 0x64

    iput v2, v0, Lcom/umeng/powersdk/PowerConfigManager;->d:I

    const/4 v3, 0x0

    iput v3, v0, Lcom/umeng/powersdk/PowerConfigManager;->e:I

    iput-boolean v3, v0, Lcom/umeng/powersdk/PowerConfigManager;->g:Z

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iput-object v4, v0, Lcom/umeng/powersdk/PowerConfigManager;->b:Landroid/content/Context;

    move-object/from16 v5, p2

    iput-object v5, v0, Lcom/umeng/powersdk/PowerConfigManager;->c:Lcom/efs/sdk/base/EfsReporter;

    const-string v5, "efs_power"

    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v6, "apm_powerperf_sampling_rate_last"

    if-eqz v4, :cond_2c

    invoke-interface {v4, v6, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lcom/umeng/powersdk/PowerConfigManager;->f:I

    :cond_2c
    iget-object v4, v0, Lcom/umeng/powersdk/PowerConfigManager;->b:Landroid/content/Context;

    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v7, "apm_powerperf_sampling_rate"

    const/4 v8, -0x1

    if-eqz v4, :cond_3c

    invoke-interface {v4, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    goto :goto_3d

    :cond_3c
    move v4, v8

    :goto_3d
    iget-object v9, v0, Lcom/umeng/powersdk/PowerConfigManager;->c:Lcom/efs/sdk/base/EfsReporter;

    const-string v10, "apm_powerperf_collect_interval"

    const-string v11, "apm_powerperf_collect_max_period_sec"

    filled-new-array {v7, v10, v11}, [Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lcom/umeng/powersdk/PowerConfigManager$1;

    invoke-direct {v10, v0}, Lcom/umeng/powersdk/PowerConfigManager$1;-><init>(Lcom/umeng/powersdk/PowerConfigManager;)V

    invoke-virtual {v9, v7, v10}, Lcom/efs/sdk/base/EfsReporter;->getAllSdkConfig([Ljava/lang/String;Lcom/efs/sdk/base/observer/IConfigCallback;)V

    if-eq v4, v8, :cond_53

    iput v4, v0, Lcom/umeng/powersdk/PowerConfigManager;->d:I

    :cond_53
    invoke-static {}, Lcom/efs/sdk/base/samplingwhitelist/SamplingWhiteListUtil;->isHitWL()Z

    move-result v4

    const/4 v7, 0x1

    if-eqz v4, :cond_5c

    goto/16 :goto_142

    :cond_5c
    iget-object v4, v0, Lcom/umeng/powersdk/PowerConfigManager;->b:Landroid/content/Context;

    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v8, "03f870871950c148387b251894ed3e88"

    const-wide/16 v9, 0x0

    if-eqz v4, :cond_6d

    invoke-interface {v4, v8, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v11

    goto :goto_6e

    :cond_6d
    move-wide v11, v9

    :goto_6e
    const-string v13, "8f2f54c08600aa25915617fa1371441b"

    if-eqz v4, :cond_77

    invoke-interface {v4, v13, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v14

    goto :goto_78

    :cond_77
    move v14, v3

    :goto_78
    iget v15, v0, Lcom/umeng/powersdk/PowerConfigManager;->d:I

    if-nez v15, :cond_a1

    if-eqz v14, :cond_8c

    if-eqz v4, :cond_8c

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_8c

    invoke-interface {v1, v13, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_8c
    cmp-long v1, v11, v9

    if-eqz v1, :cond_9e

    if-eqz v4, :cond_9e

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_9e

    invoke-interface {v1, v8, v9, v10}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_9e
    :goto_9e
    move v7, v3

    goto/16 :goto_142

    :cond_a1
    iget v4, v0, Lcom/umeng/powersdk/PowerConfigManager;->f:I

    if-eq v15, v4, :cond_a7

    move v4, v7

    goto :goto_a8

    :cond_a7
    move v4, v3

    :goto_a8
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iget v10, v0, Lcom/umeng/powersdk/PowerConfigManager;->d:I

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

    if-eqz v14, :cond_de

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    cmp-long v12, v17, v15

    if-gez v12, :cond_de

    if-nez v4, :cond_de

    sget-boolean v2, Lcom/umeng/powersdk/PowerManager;->isDebug:Z

    if-eqz v2, :cond_142

    const-string v2, "check in page rate. check in allready."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_142

    :cond_de
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    cmp-long v9, v17, v15

    if-gez v9, :cond_f3

    if-eqz v4, :cond_e9

    goto :goto_f3

    :cond_e9
    sget-boolean v2, Lcom/umeng/powersdk/PowerManager;->isDebug:Z

    if-eqz v2, :cond_9e

    const-string v2, "check in page rate. un repeat check in 24 hour!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9e

    :cond_f3
    :goto_f3
    if-eqz v10, :cond_105

    if-ne v10, v2, :cond_f9

    :goto_f7
    move v2, v7

    goto :goto_106

    :cond_f9
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    invoke-virtual {v4, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    if-gt v2, v10, :cond_105

    goto :goto_f7

    :cond_105
    move v2, v3

    :goto_106
    if-eqz v2, :cond_112

    sget-boolean v2, Lcom/umeng/powersdk/PowerManager;->isDebug:Z

    if-eqz v2, :cond_11c

    const-string v2, "check in page rate. random check in"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11c

    :cond_112
    sget-boolean v2, Lcom/umeng/powersdk/PowerManager;->isDebug:Z

    if-eqz v2, :cond_11b

    const-string v2, "check in page rate. random not check in!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11b
    move v7, v3

    :cond_11c
    :goto_11c
    iget-object v1, v0, Lcom/umeng/powersdk/PowerConfigManager;->b:Landroid/content/Context;

    invoke-virtual {v1, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_130

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    if-eqz v2, :cond_130

    invoke-interface {v2, v13, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_130
    if-eqz v1, :cond_142

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_142

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-interface {v1, v8, v9, v10}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_142
    :goto_142
    iput-boolean v7, v0, Lcom/umeng/powersdk/PowerConfigManager;->g:Z

    iget-object v1, v0, Lcom/umeng/powersdk/PowerConfigManager;->b:Landroid/content/Context;

    invoke-virtual {v1, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_15a

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_15a

    iget v2, v0, Lcom/umeng/powersdk/PowerConfigManager;->d:I

    invoke-interface {v1, v6, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_15a
    return-void
.end method

.method static synthetic a(Lcom/umeng/powersdk/PowerConfigManager;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/umeng/powersdk/PowerConfigManager;->b:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public enableTracer()Z
    .registers 2

    iget-boolean v0, p0, Lcom/umeng/powersdk/PowerConfigManager;->g:Z

    return v0
.end method

###### Class com.umeng.powersdk.PowerConfigManager.AnonymousClass1 (com.umeng.powersdk.PowerConfigManager$1)
.class final Lcom/umeng/powersdk/PowerConfigManager$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/efs/sdk/base/observer/IConfigCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/powersdk/PowerConfigManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/powersdk/PowerConfigManager;


# direct methods
.method constructor <init>(Lcom/umeng/powersdk/PowerConfigManager;)V
    .registers 2

    iput-object p1, p0, Lcom/umeng/powersdk/PowerConfigManager$1;->a:Lcom/umeng/powersdk/PowerConfigManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChange(Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "apm_powerperf_collect_max_period_sec"

    const-string v1, "apm_powerperf_collect_interval"

    const-string v2, "apm_powerperf_sampling_rate"

    :try_start_6
    iget-object v3, p0, Lcom/umeng/powersdk/PowerConfigManager$1;->a:Lcom/umeng/powersdk/PowerConfigManager;

    invoke-static {v3}, Lcom/umeng/powersdk/PowerConfigManager;->a(Lcom/umeng/powersdk/PowerConfigManager;)Landroid/content/Context;

    move-result-object v3

    const-string v4, "efs_power"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    if-eqz v3, :cond_53

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    if-eqz v3, :cond_53

    if-eqz p1, :cond_53

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_2e

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_2e
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3f

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_3f
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_50

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v3, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_50
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_53
    .catchall {:try_start_6 .. :try_end_53} :catchall_54

    :cond_53
    return-void

    :catchall_54
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
