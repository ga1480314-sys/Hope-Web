###### Class com.efs.sdk.net.NetConfigManager (com.efs.sdk.net.NetConfigManager)
.class public Lcom/efs/sdk/net/NetConfigManager;
.super Ljava/lang/Object;
.source "SourceFile"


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

    .line 52
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const-string v1, "NetConfigManager"

    .line 16
    iput-object v1, v0, Lcom/efs/sdk/net/NetConfigManager;->a:Ljava/lang/String;

    const/4 v2, 0x0

    .line 21
    iput v2, v0, Lcom/efs/sdk/net/NetConfigManager;->b:I

    .line 33
    iput v2, v0, Lcom/efs/sdk/net/NetConfigManager;->d:I

    .line 48
    iput-boolean v2, v0, Lcom/efs/sdk/net/NetConfigManager;->f:Z

    .line 53
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iput-object v3, v0, Lcom/efs/sdk/net/NetConfigManager;->g:Landroid/content/Context;

    move-object/from16 v4, p2

    .line 54
    iput-object v4, v0, Lcom/efs/sdk/net/NetConfigManager;->c:Lcom/efs/sdk/base/EfsReporter;

    const-string v4, "net_launch"

    .line 1072
    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v5, "apm_netperf_sampling_rate_last"

    if-eqz v3, :cond_2a

    .line 1074
    invoke-interface {v3, v5, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/efs/sdk/net/NetConfigManager;->e:I

    .line 1100
    :cond_2a
    iget-object v3, v0, Lcom/efs/sdk/net/NetConfigManager;->g:Landroid/content/Context;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v6, "apm_netperf_sampling_rate"

    const/4 v7, -0x1

    if-eqz v3, :cond_3a

    .line 1102
    invoke-interface {v3, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    goto :goto_3b

    :cond_3a
    move v3, v7

    .line 1105
    :goto_3b
    iget-object v8, v0, Lcom/efs/sdk/net/NetConfigManager;->c:Lcom/efs/sdk/base/EfsReporter;

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lcom/efs/sdk/net/NetConfigManager$1;

    invoke-direct {v9, v0}, Lcom/efs/sdk/net/NetConfigManager$1;-><init>(Lcom/efs/sdk/net/NetConfigManager;)V

    invoke-virtual {v8, v6, v9}, Lcom/efs/sdk/base/EfsReporter;->getAllSdkConfig([Ljava/lang/String;Lcom/efs/sdk/base/observer/IConfigCallback;)V

    if-eq v3, v7, :cond_4d

    .line 1088
    iput v3, v0, Lcom/efs/sdk/net/NetConfigManager;->d:I

    .line 1151
    :cond_4d
    invoke-static {}, Lcom/efs/sdk/base/samplingwhitelist/SamplingWhiteListUtil;->isHitWL()Z

    move-result v3

    const/4 v6, 0x1

    if-eqz v3, :cond_56

    goto/16 :goto_12e

    .line 1160
    :cond_56
    iget-object v3, v0, Lcom/efs/sdk/net/NetConfigManager;->g:Landroid/content/Context;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v7, "03f870871950c148387b251894ed3e88"

    const-wide/16 v8, 0x0

    if-eqz v3, :cond_67

    .line 1162
    invoke-interface {v3, v7, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    goto :goto_68

    :cond_67
    move-wide v10, v8

    :goto_68
    const-string v12, "8f2f54c08600aa25915617fa1371441b"

    if-eqz v3, :cond_71

    .line 1168
    invoke-interface {v3, v12, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v13

    goto :goto_72

    :cond_71
    move v13, v2

    .line 1172
    :goto_72
    iget v14, v0, Lcom/efs/sdk/net/NetConfigManager;->d:I

    if-nez v14, :cond_9b

    if-eqz v13, :cond_86

    if-eqz v3, :cond_86

    .line 1176
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_86

    .line 1178
    invoke-interface {v1, v12, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1179
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_86
    cmp-long v1, v10, v8

    if-eqz v1, :cond_98

    if-eqz v3, :cond_98

    .line 1186
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_98

    .line 1188
    invoke-interface {v1, v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 1189
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_98
    :goto_98
    move v6, v2

    goto/16 :goto_12e

    .line 1195
    :cond_9b
    iget v3, v0, Lcom/efs/sdk/net/NetConfigManager;->e:I

    if-eq v14, v3, :cond_a1

    move v3, v6

    goto :goto_a2

    :cond_a1
    move v3, v2

    :goto_a2
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    iget v9, v0, Lcom/efs/sdk/net/NetConfigManager;->d:I

    .line 1223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    .line 1224
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    sub-long v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const-wide/32 v14, 0x5265c00

    if-eqz v13, :cond_d3

    .line 1226
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    cmp-long v11, v16, v14

    if-gez v11, :cond_d3

    if-nez v3, :cond_d3

    const-string v3, " check in allready"

    .line 1227
    invoke-static {v1, v3}, Lcom/efs/sdk/base/core/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_12e

    .line 1231
    :cond_d3
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    cmp-long v8, v16, v14

    if-gez v8, :cond_e5

    if-eqz v3, :cond_de

    goto :goto_e5

    :cond_de
    const-string/jumbo v3, "un repeat check in 24 hour!"

    .line 1262
    invoke-static {v1, v3}, Lcom/efs/sdk/base/core/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_98

    :cond_e5
    :goto_e5
    if-eqz v9, :cond_f9

    const/16 v3, 0x64

    if-ne v9, v3, :cond_ed

    :goto_eb
    move v3, v6

    goto :goto_fa

    .line 1274
    :cond_ed
    new-instance v8, Ljava/util/Random;

    invoke-direct {v8}, Ljava/util/Random;-><init>()V

    .line 1275
    invoke-virtual {v8, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    if-gt v3, v9, :cond_f9

    goto :goto_eb

    :cond_f9
    move v3, v2

    :goto_fa
    if-eqz v3, :cond_102

    const-string v3, "random check in"

    .line 1234
    invoke-static {v1, v3}, Lcom/efs/sdk/base/core/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_108

    :cond_102
    const-string v3, "random not check in!"

    .line 1240
    invoke-static {v1, v3}, Lcom/efs/sdk/base/core/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v6, v2

    .line 1244
    :goto_108
    iget-object v1, v0, Lcom/efs/sdk/net/NetConfigManager;->g:Landroid/content/Context;

    invoke-virtual {v1, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_11c

    .line 1246
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    if-eqz v3, :cond_11c

    .line 1248
    invoke-interface {v3, v12, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1249
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_11c
    if-eqz v1, :cond_12e

    .line 1255
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_12e

    .line 1257
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-interface {v1, v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 1258
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 58
    :cond_12e
    :goto_12e
    iput-boolean v6, v0, Lcom/efs/sdk/net/NetConfigManager;->f:Z

    .line 2140
    iget-object v1, v0, Lcom/efs/sdk/net/NetConfigManager;->g:Landroid/content/Context;

    invoke-virtual {v1, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_146

    .line 2142
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v1, :cond_146

    .line 2144
    iget v2, v0, Lcom/efs/sdk/net/NetConfigManager;->d:I

    invoke-interface {v1, v5, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 2145
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_146
    return-void
.end method

.method static synthetic a(Lcom/efs/sdk/net/NetConfigManager;)Landroid/content/Context;
    .registers 1

    .line 14
    iget-object p0, p0, Lcom/efs/sdk/net/NetConfigManager;->g:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public enableTracer()Z
    .registers 2

    .line 63
    iget-boolean v0, p0, Lcom/efs/sdk/net/NetConfigManager;->f:Z

    return v0
.end method

###### Class com.efs.sdk.net.NetConfigManager.AnonymousClass1 (com.efs.sdk.net.NetConfigManager$1)
.class final Lcom/efs/sdk/net/NetConfigManager$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/efs/sdk/base/observer/IConfigCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/net/NetConfigManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/efs/sdk/net/NetConfigManager;


# direct methods
.method constructor <init>(Lcom/efs/sdk/net/NetConfigManager;)V
    .registers 2

    .line 106
    iput-object p1, p0, Lcom/efs/sdk/net/NetConfigManager$1;->a:Lcom/efs/sdk/net/NetConfigManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChange(Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    const-string v0, "apm_netperf_sampling_rate"

    .line 110
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2a

    .line 113
    iget-object v0, p0, Lcom/efs/sdk/net/NetConfigManager$1;->a:Lcom/efs/sdk/net/NetConfigManager;

    invoke-static {v0}, Lcom/efs/sdk/net/NetConfigManager;->a(Lcom/efs/sdk/net/NetConfigManager;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "net_launch"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 115
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 117
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/efs/sdk/net/NetConfigManager$1$1;

    invoke-direct {v2, p0, v0, p1}, Lcom/efs/sdk/net/NetConfigManager$1$1;-><init>(Lcom/efs/sdk/net/NetConfigManager$1;Landroid/content/SharedPreferences$Editor;Ljava/lang/Object;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 123
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_2b

    :cond_2a
    return-void

    :catchall_2b
    move-exception p1

    .line 129
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

###### Class com.efs.sdk.net.NetConfigManager.AnonymousClass1.RunnableC00141 (com.efs.sdk.net.NetConfigManager$1$1)
.class final Lcom/efs/sdk/net/NetConfigManager$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/efs/sdk/net/NetConfigManager$1;->onChange(Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/SharedPreferences$Editor;

.field final synthetic b:Ljava/lang/Object;

.field final synthetic c:Lcom/efs/sdk/net/NetConfigManager$1;


# direct methods
.method constructor <init>(Lcom/efs/sdk/net/NetConfigManager$1;Landroid/content/SharedPreferences$Editor;Ljava/lang/Object;)V
    .registers 4

    .line 117
    iput-object p1, p0, Lcom/efs/sdk/net/NetConfigManager$1$1;->c:Lcom/efs/sdk/net/NetConfigManager$1;

    iput-object p2, p0, Lcom/efs/sdk/net/NetConfigManager$1$1;->a:Landroid/content/SharedPreferences$Editor;

    iput-object p3, p0, Lcom/efs/sdk/net/NetConfigManager$1$1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 120
    iget-object v0, p0, Lcom/efs/sdk/net/NetConfigManager$1$1;->a:Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/efs/sdk/net/NetConfigManager$1$1;->b:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "apm_netperf_sampling_rate"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 121
    iget-object v0, p0, Lcom/efs/sdk/net/NetConfigManager$1$1;->a:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
