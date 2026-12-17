###### Class com.efs.sdk.launch.LaunchConfigManager (com.efs.sdk.launch.LaunchConfigManager)
.class public Lcom/efs/sdk/launch/LaunchConfigManager;
.super Ljava/lang/Object;


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:I

.field private c:Lcom/efs/sdk/base/EfsReporter;

.field private d:I

.field private e:I

.field private f:Z

.field private g:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V
    .registers 21

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const-string v1, "LaunchConfigManager"

    iput-object v1, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->a:Ljava/lang/String;

    const/4 v2, 0x0

    iput v2, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->b:I

    const/16 v3, 0x64

    iput v3, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->d:I

    iput-boolean v2, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->f:Z

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iput-object v4, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->g:Landroid/content/Context;

    move-object/from16 v5, p2

    iput-object v5, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->c:Lcom/efs/sdk/base/EfsReporter;

    const-string v5, "efs_launch"

    invoke-virtual {v4, v5, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v6, "apm_startperf_sampling_rate_last"

    if-eqz v4, :cond_2c

    invoke-interface {v4, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->e:I

    :cond_2c
    iget-object v4, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->g:Landroid/content/Context;

    invoke-virtual {v4, v5, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v7, "apm_startperf_sampling_rate"

    const/4 v8, -0x1

    if-eqz v4, :cond_3c

    invoke-interface {v4, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    goto :goto_3d

    :cond_3c
    move v4, v8

    :goto_3d
    iget-object v9, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->c:Lcom/efs/sdk/base/EfsReporter;

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lcom/efs/sdk/launch/LaunchConfigManager$1;

    invoke-direct {v10, v0}, Lcom/efs/sdk/launch/LaunchConfigManager$1;-><init>(Lcom/efs/sdk/launch/LaunchConfigManager;)V

    invoke-virtual {v9, v7, v10}, Lcom/efs/sdk/base/EfsReporter;->getAllSdkConfig([Ljava/lang/String;Lcom/efs/sdk/base/observer/IConfigCallback;)V

    if-eq v4, v8, :cond_4f

    iput v4, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->d:I

    :cond_4f
    iget-object v4, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->g:Landroid/content/Context;

    invoke-virtual {v4, v5, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v7, "03f870871950c148387b251894ed3e88"

    const-wide/16 v8, 0x0

    if-eqz v4, :cond_60

    invoke-interface {v4, v7, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    goto :goto_61

    :cond_60
    move-wide v10, v8

    :goto_61
    const-string v12, "8f2f54c08600aa25915617fa1371441b"

    if-eqz v4, :cond_6a

    invoke-interface {v4, v12, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v13

    goto :goto_6b

    :cond_6a
    move v13, v2

    :goto_6b
    iget v14, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->d:I

    if-nez v14, :cond_94

    if-eqz v13, :cond_7f

    if-eqz v4, :cond_7f

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_7f

    invoke-interface {v1, v12, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_7f
    cmp-long v1, v10, v8

    if-eqz v1, :cond_91

    if-eqz v4, :cond_91

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_91

    invoke-interface {v1, v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_91
    :goto_91
    move v8, v2

    goto/16 :goto_141

    :cond_94
    invoke-static {}, Lcom/efs/sdk/base/samplingwhitelist/SamplingWhiteListUtil;->isHitWL()Z

    move-result v4

    const/4 v8, 0x1

    if-eqz v4, :cond_9d

    goto/16 :goto_141

    :cond_9d
    iget v4, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->d:I

    iget v9, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->e:I

    if-eq v4, v9, :cond_a5

    move v4, v8

    goto :goto_a6

    :cond_a5
    move v4, v2

    :goto_a6
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iget v10, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->d:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    sub-long v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const-wide/32 v14, 0x5265c00

    if-eqz v13, :cond_dc

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    cmp-long v13, v16, v14

    if-gez v13, :cond_dc

    if-nez v4, :cond_dc

    sget-boolean v3, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v3, :cond_141

    const-string v3, " check in allready"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_141

    :cond_dc
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    cmp-long v9, v16, v14

    if-gez v9, :cond_f2

    if-eqz v4, :cond_e7

    goto :goto_f2

    :cond_e7
    sget-boolean v3, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v3, :cond_91

    const-string/jumbo v3, "un repeat check in 24 hour!"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_91

    :cond_f2
    :goto_f2
    if-eqz v10, :cond_104

    if-ne v10, v3, :cond_f8

    :goto_f6
    move v3, v8

    goto :goto_105

    :cond_f8
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    invoke-virtual {v4, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    if-gt v3, v10, :cond_104

    goto :goto_f6

    :cond_104
    move v3, v2

    :goto_105
    if-eqz v3, :cond_111

    sget-boolean v3, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v3, :cond_11b

    const-string v3, "random check in"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11b

    :cond_111
    sget-boolean v3, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v3, :cond_11a

    const-string v3, "random not check in!"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11a
    move v8, v2

    :cond_11b
    :goto_11b
    iget-object v1, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->g:Landroid/content/Context;

    invoke-virtual {v1, v5, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_12f

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    if-eqz v3, :cond_12f

    invoke-interface {v3, v12, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_12f
    if-eqz v1, :cond_141

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_141

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v1, v7, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_141
    :goto_141
    iput-boolean v8, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->f:Z

    iget-object v1, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->g:Landroid/content/Context;

    invoke-virtual {v1, v5, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_159

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_159

    iget v2, v0, Lcom/efs/sdk/launch/LaunchConfigManager;->d:I

    invoke-interface {v1, v6, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_159
    return-void
.end method

.method static synthetic a(Lcom/efs/sdk/launch/LaunchConfigManager;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/efs/sdk/launch/LaunchConfigManager;->g:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public enableTracer()Z
    .registers 2

    iget-boolean v0, p0, Lcom/efs/sdk/launch/LaunchConfigManager;->f:Z

    return v0
.end method

###### Class com.efs.sdk.launch.LaunchConfigManager.AnonymousClass1 (com.efs.sdk.launch.LaunchConfigManager$1)
.class final Lcom/efs/sdk/launch/LaunchConfigManager$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/efs/sdk/base/observer/IConfigCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/launch/LaunchConfigManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/efs/sdk/launch/LaunchConfigManager;


# direct methods
.method constructor <init>(Lcom/efs/sdk/launch/LaunchConfigManager;)V
    .registers 2

    iput-object p1, p0, Lcom/efs/sdk/launch/LaunchConfigManager$1;->a:Lcom/efs/sdk/launch/LaunchConfigManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChange(Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "apm_startperf_sampling_rate"

    :try_start_2
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2b

    iget-object v1, p0, Lcom/efs/sdk/launch/LaunchConfigManager$1;->a:Lcom/efs/sdk/launch/LaunchConfigManager;

    invoke-static {v1}, Lcom/efs/sdk/launch/LaunchConfigManager;->a(Lcom/efs/sdk/launch/LaunchConfigManager;)Landroid/content/Context;

    move-result-object v1

    const-string v2, "efs_launch"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_2c

    :cond_2b
    return-void

    :catchall_2c
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
