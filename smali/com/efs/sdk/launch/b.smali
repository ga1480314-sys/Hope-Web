###### Class com.efs.sdk.launch.b (com.efs.sdk.launch.b)
.class public final Lcom/efs/sdk/launch/b;
.super Ljava/lang/Object;


# static fields
.field private static a:J

.field private static b:J

.field private static c:J

.field private static d:J

.field private static e:J

.field private static f:Z

.field private static g:Z

.field private static h:Z

.field private static i:J

.field private static j:J

.field private static k:I

.field private static l:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/efs/sdk/base/protocol/record/EfsJSONLog;",
            ">;"
        }
    .end annotation
.end field

.field private static m:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/efs/sdk/launch/b;->l:Ljava/util/List;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/efs/sdk/launch/b;->m:Ljava/util/Map;

    return-void
.end method

.method public static a(Landroid/app/Activity;Ljava/lang/String;Z)V
    .registers 34

    move-object/from16 v0, p1

    const-string v1, "page_onCreate"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "LaunchTrace"

    if-eqz v1, :cond_1e

    if-eqz p2, :cond_17f

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_17

    const-string v0, "onCreate"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/efs/sdk/launch/b;->d:J

    return-void

    :cond_1e
    const-string v1, "page_onReStart"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_3f

    if-eqz p2, :cond_17f

    sget v0, Lcom/efs/sdk/launch/b;->k:I

    if-nez v0, :cond_17f

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_36

    const-string v0, "onRestart"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_36
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/efs/sdk/launch/b;->e:J

    sput-boolean v3, Lcom/efs/sdk/launch/b;->g:Z

    return-void

    :cond_3f
    const-string v1, "page_onStart"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5a

    if-eqz p2, :cond_17f

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_52

    const-string v0, "onStart"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_52
    sget v0, Lcom/efs/sdk/launch/b;->k:I

    add-int/2addr v0, v3

    sput v0, Lcom/efs/sdk/launch/b;->k:I

    sput-boolean v3, Lcom/efs/sdk/launch/b;->h:Z

    return-void

    :cond_5a
    const-string v1, "page_onResume"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_167

    if-nez p2, :cond_17f

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_6d

    const-string v0, "onResume"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6d
    sget-boolean v0, Lcom/efs/sdk/launch/b;->f:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_df

    sput-boolean v1, Lcom/efs/sdk/launch/b;->f:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    sget-wide v4, Lcom/efs/sdk/launch/b;->c:J

    sub-long v21, v19, v4

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_8d

    const-string v0, "loadTime is "

    invoke-static/range {v21 .. v22}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8d
    sget-wide v4, Lcom/efs/sdk/launch/b;->a:J

    sub-long v7, v19, v4

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_a2

    const-string v0, "======>>>>>> coldTime is "

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a2
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/efs/sdk/launch/c;->d(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v5, v0, 0x1

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_be

    const-string/jumbo v0, "type is "

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_be
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    sget-wide v9, Lcom/efs/sdk/launch/b;->a:J

    sget-wide v11, Lcom/efs/sdk/launch/b;->b:J

    sget-wide v13, Lcom/efs/sdk/launch/b;->i:J

    sget-wide v15, Lcom/efs/sdk/launch/b;->c:J

    sget-wide v17, Lcom/efs/sdk/launch/b;->j:J

    const-wide/16 v23, 0x0

    const-wide/16 v25, 0x0

    sget-object v27, Lcom/efs/sdk/launch/b;->m:Ljava/util/Map;

    invoke-static/range {v4 .. v27}, Lcom/efs/sdk/launch/b;->a(Landroid/content/Context;ILjava/lang/String;JJJJJJJJJJLjava/util/Map;)V

    goto/16 :goto_164

    :cond_df
    sget v0, Lcom/efs/sdk/launch/b;->k:I

    if-ne v0, v3, :cond_164

    sget-boolean v0, Lcom/efs/sdk/launch/b;->g:Z

    if-eqz v0, :cond_127

    sput-boolean v1, Lcom/efs/sdk/launch/b;->g:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lcom/efs/sdk/launch/b;->e:J

    sub-long v26, v3, v5

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_102

    const-string v0, "======>>>>>> hotTime is "

    invoke-static/range {v26 .. v27}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_102
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    const/4 v8, 0x2

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v24, 0x0

    const-wide/16 v28, 0x0

    :goto_121
    sget-object v30, Lcom/efs/sdk/launch/b;->m:Ljava/util/Map;

    invoke-static/range {v7 .. v30}, Lcom/efs/sdk/launch/b;->a(Landroid/content/Context;ILjava/lang/String;JJJJJJJJJJLjava/util/Map;)V

    goto :goto_164

    :cond_127
    sget-boolean v0, Lcom/efs/sdk/launch/b;->h:Z

    if-eqz v0, :cond_164

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lcom/efs/sdk/launch/b;->d:J

    sub-long v28, v3, v5

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_144

    const-string v0, "======>>>>>> warmTime is "

    invoke-static/range {v28 .. v29}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_144
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    const/4 v8, 0x3

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    goto :goto_121

    :cond_164
    :goto_164
    sput-boolean v1, Lcom/efs/sdk/launch/b;->h:Z

    return-void

    :cond_167
    const-string v1, "page_onStop"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17f

    if-eqz p2, :cond_17f

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_17a

    const-string v0, "onStop"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17a
    sget v0, Lcom/efs/sdk/launch/b;->k:I

    sub-int/2addr v0, v3

    sput v0, Lcom/efs/sdk/launch/b;->k:I

    :cond_17f
    return-void
.end method

.method private static a(Landroid/content/Context;ILjava/lang/String;JJJJJJJJJJLjava/util/Map;)V
    .registers 48
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/lang/String;",
            "JJJJJJJJJJ",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    move/from16 v0, p1

    move-object/from16 v1, p2

    move-wide/from16 v2, p7

    move-wide/from16 v4, p11

    invoke-static {}, Lcom/efs/sdk/launch/LaunchManager;->isInit()Z

    move-result v6

    const-string v7, "cache launch size over!"

    const-string/jumbo v9, "startperf"

    const-string/jumbo v11, "userExtra"

    const-string/jumbo v12, "wl_page"

    const-string/jumbo v13, "wd_pagetm"

    const-string/jumbo v14, "wd_page"

    const-string/jumbo v15, "wl_build"

    const-string/jumbo v10, "wd_buildtm"

    const-string/jumbo v8, "wd_build"

    const-string/jumbo v4, "wl_init"

    const-string/jumbo v5, "wd_inittm"

    const-string/jumbo v2, "wd_init"

    const-string v3, "0.0.6.umeng"

    move-object/from16 v17, v7

    const-string v7, "l_version"

    move-object/from16 v18, v11

    const-string/jumbo v11, "w_url"

    move-object/from16 v19, v12

    const-string/jumbo v12, "w_type"

    move-object/from16 v20, v13

    const-string/jumbo v13, "wl_avgv"

    move-object/from16 v21, v14

    const-string v14, "LaunchTrace"

    if-eqz v6, :cond_1a0

    invoke-static {}, Lcom/efs/sdk/launch/LaunchManager;->getLaunchConfigManager()Lcom/efs/sdk/launch/LaunchConfigManager;

    move-result-object v6

    if-eqz v6, :cond_56

    invoke-virtual {v6}, Lcom/efs/sdk/launch/LaunchConfigManager;->enableTracer()Z

    move-result v6

    if-nez v6, :cond_5c

    :cond_56
    invoke-static {}, Lcom/efs/sdk/base/integrationtesting/IntegrationTestingUtil;->isIntegrationTestingInPeriod()Z

    move-result v6

    if-eqz v6, :cond_196

    :cond_5c
    new-instance v6, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;

    invoke-direct {v6, v9}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;-><init>(Ljava/lang/String;)V

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v6, v12, v9}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v6, v11, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v6, v7, v3}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v0, :cond_88

    const/4 v1, 0x1

    if-ne v0, v1, :cond_74

    goto :goto_88

    :cond_74
    const/4 v1, 0x2

    if-ne v0, v1, :cond_80

    invoke-static/range {p19 .. p20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    :goto_7b
    invoke-virtual {v6, v13, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_11f

    :cond_80
    const/4 v1, 0x3

    if-ne v0, v1, :cond_11f

    invoke-static/range {p21 .. p22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_7b

    :cond_88
    :goto_88
    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v6, v13, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p5 .. p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v6, v2, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p7 .. p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v6, v5, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p9 .. p10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v6, v4, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p7 .. p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v6, v8, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p11 .. p12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v6, v10, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p13 .. p14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v6, v15, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p11 .. p12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object/from16 v1, v21

    invoke-virtual {v6, v1, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p15 .. p16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object/from16 v1, v20

    invoke-virtual {v6, v1, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p17 .. p18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object/from16 v1, v19

    invoke-virtual {v6, v1, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p23, :cond_11f

    invoke-interface/range {p23 .. p23}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11f

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-interface/range {p23 .. p23}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_e9
    :cond_e9
    :goto_e9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Long;

    if-eqz v3, :cond_e9

    if-eqz v2, :cond_e9

    :try_start_105
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    const/4 v5, 0x0

    aget-object v7, v2, v5

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const/4 v5, 0x1

    aget-object v2, v2, v5

    invoke-virtual {v4, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_119
    .catchall {:try_start_105 .. :try_end_119} :catchall_e9

    goto :goto_e9

    :cond_11a
    move-object/from16 v2, v18

    invoke-virtual {v6, v2, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_11f
    :goto_11f
    invoke-static/range {p0 .. p0}, Lcom/efs/sdk/launch/c;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v1, :cond_135

    const-string/jumbo v1, "umid is "

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_135
    if-eqz v0, :cond_161

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_161

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_157

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "send current launch report --->>> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->generateString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_157
    invoke-static {}, Lcom/efs/sdk/launch/LaunchManager;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object v0

    if-eqz v0, :cond_160

    invoke-virtual {v0, v6}, Lcom/efs/sdk/base/EfsReporter;->send(Lcom/efs/sdk/base/protocol/ILogProtocol;)V

    :cond_160
    return-void

    :cond_161
    sget-object v0, Lcom/efs/sdk/launch/b;->l:Ljava/util/List;

    if-eqz v0, :cond_18c

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_18c

    sget-object v0, Lcom/efs/sdk/launch/b;->l:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_195

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cache launch report --->>> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->generateString()Ljava/lang/String;

    move-result-object v1

    :goto_180
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_18c
    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_195

    move-object/from16 v6, v17

    invoke-static {v14, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_195
    return-void

    :cond_196
    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_19f

    const-string v0, "launch --->>> config no init or enable is false"

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_19f
    return-void

    :cond_1a0
    move-object/from16 v6, v20

    move-object/from16 v20, v19

    move-object/from16 v19, v18

    move-object/from16 v18, v9

    move-object/from16 v9, v21

    if-nez v0, :cond_26b

    sget-boolean v16, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    move-object/from16 v21, v6

    if-eqz v16, :cond_1b7

    const-string v6, "no init, local cache cold launch, type is 0 !"

    invoke-static {v14, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b7
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    :try_start_1bc
    invoke-virtual {v6, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v6, v11, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v6, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-wide/from16 v0, p3

    invoke-virtual {v6, v13, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-wide/from16 v0, p5

    invoke-virtual {v6, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-wide/from16 v0, p7

    invoke-virtual {v6, v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-wide/from16 v2, p9

    invoke-virtual {v6, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v6, v8, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-wide/from16 v0, p11

    invoke-virtual {v6, v10, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-wide/from16 v2, p13

    invoke-virtual {v6, v15, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v6, v9, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-wide/from16 v0, p15

    move-object/from16 v2, v21

    invoke-virtual {v6, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-wide/from16 v0, p17

    move-object/from16 v4, v20

    invoke-virtual {v6, v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz p23, :cond_242

    invoke-interface/range {p23 .. p23}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_242

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-interface/range {p23 .. p23}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_20c
    :cond_20c
    :goto_20c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Long;
    :try_end_224
    .catchall {:try_start_1bc .. :try_end_224} :catchall_266

    if-eqz v3, :cond_20c

    if-eqz v2, :cond_20c

    :try_start_228
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    const/4 v5, 0x0

    aget-object v7, v2, v5

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const/4 v5, 0x1

    aget-object v2, v2, v5

    invoke-virtual {v4, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_23c
    .catchall {:try_start_228 .. :try_end_23c} :catchall_20c

    goto :goto_20c

    :cond_23d
    move-object/from16 v1, v19

    :try_start_23f
    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_242
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcom/efs/sdk/launch/c;->a(Landroid/content/Context;Ljava/lang/String;)V

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_265

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "no init, cache first launch, content is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_265
    .catchall {:try_start_23f .. :try_end_265} :catchall_266

    :cond_265
    return-void

    :catchall_266
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    :cond_26b
    move-object/from16 v23, v4

    move-object v4, v2

    move-object v2, v6

    move-object/from16 v6, v23

    sget-boolean v21, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v21, :cond_287

    move-object/from16 v21, v2

    const-string v2, "no init, cache launch, type is "

    move-object/from16 v22, v9

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_28b

    :cond_287
    move-object/from16 v21, v2

    move-object/from16 v22, v9

    :goto_28b
    new-instance v2, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;

    move-object/from16 v9, v18

    invoke-direct {v2, v9}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;-><init>(Ljava/lang/String;)V

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v2, v12, v9}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v2, v11, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v2, v7, v3}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v1, 0x1

    if-ne v0, v1, :cond_33e

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v13, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p5 .. p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p7 .. p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v5, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p9 .. p10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v6, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p7 .. p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v8, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p11 .. p12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v10, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p13 .. p14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v15, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p11 .. p12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object/from16 v1, v22

    invoke-virtual {v2, v1, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p15 .. p16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object/from16 v1, v21

    invoke-virtual {v2, v1, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p17 .. p18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object/from16 v1, v20

    invoke-virtual {v2, v1, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p23, :cond_33c

    invoke-interface/range {p23 .. p23}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_33c

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-interface/range {p23 .. p23}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_303
    :goto_303
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_337

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Long;

    if-eqz v4, :cond_334

    if-eqz v3, :cond_334

    :try_start_31f
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V
    :try_end_324
    .catchall {:try_start_31f .. :try_end_324} :catchall_334

    const/4 v6, 0x0

    :try_start_325
    aget-object v7, v3, v6

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_32a
    .catchall {:try_start_325 .. :try_end_32a} :catchall_335

    const/4 v7, 0x1

    :try_start_32b
    aget-object v3, v3, v7

    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_333
    .catchall {:try_start_32b .. :try_end_333} :catchall_303

    goto :goto_303

    :catchall_334
    :cond_334
    const/4 v6, 0x0

    :catchall_335
    const/4 v7, 0x1

    goto :goto_303

    :cond_337
    move-object/from16 v3, v19

    invoke-virtual {v2, v3, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_33c
    :goto_33c
    const/4 v1, 0x3

    goto :goto_353

    :cond_33e
    const/4 v1, 0x2

    if-ne v0, v1, :cond_349

    invoke-static/range {p19 .. p20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v13, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_33c

    :cond_349
    const/4 v1, 0x3

    if-ne v0, v1, :cond_353

    invoke-static/range {p21 .. p22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v13, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_353
    :goto_353
    sget-object v0, Lcom/efs/sdk/launch/b;->l:Ljava/util/List;

    if-eqz v0, :cond_373

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v0, v1, :cond_373

    sget-object v0, Lcom/efs/sdk/launch/b;->l:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_37c

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cache launch report --->>> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->generateString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_180

    :cond_373
    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_37c

    move-object/from16 v0, v17

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_37c
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    const-string v1, "LaunchTrace"

    if-eqz v0, :cond_b

    const-string v0, "begin sendLaunchCache"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    if-eqz p1, :cond_13

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    :cond_13
    invoke-static {p0}, Lcom/efs/sdk/launch/c;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    :cond_17
    if-eqz p1, :cond_a4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a4

    new-instance v0, Ljava/util/HashMap;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/HashMap;-><init>(I)V

    const-string/jumbo v2, "um_umid_header"

    invoke-virtual {v0, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/efs/sdk/launch/LaunchManager;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object v3

    if-eqz v3, :cond_38

    invoke-static {}, Lcom/efs/sdk/launch/LaunchManager;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/efs/sdk/base/EfsReporter;->addPublicParams(Ljava/util/Map;)V

    :cond_38
    invoke-static {p0}, Lcom/efs/sdk/launch/c;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5a

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5a

    :try_start_44
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v3}, Lcom/efs/sdk/launch/b;->a(Lorg/json/JSONObject;)Z

    move-result p1

    if-eqz p1, :cond_5a

    invoke-static {p0}, Lcom/efs/sdk/launch/c;->c(Landroid/content/Context;)V
    :try_end_55
    .catch Lorg/json/JSONException; {:try_start_44 .. :try_end_55} :catch_56

    goto :goto_5a

    :catch_56
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_5a
    :goto_5a
    sget-object p0, Lcom/efs/sdk/launch/b;->l:Ljava/util/List;

    if-eqz p0, :cond_a4

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_a4

    sget-object p0, Lcom/efs/sdk/launch/b;->l:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6a
    :goto_6a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_9c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;

    if-eqz p1, :cond_6a

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_92

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "send cache launch report --->>> "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->generateString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_92
    invoke-static {}, Lcom/efs/sdk/launch/LaunchManager;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object v0

    if-eqz v0, :cond_6a

    invoke-virtual {v0, p1}, Lcom/efs/sdk/base/EfsReporter;->send(Lcom/efs/sdk/base/protocol/ILogProtocol;)V

    goto :goto_6a

    :cond_9c
    sget-object p0, Lcom/efs/sdk/launch/b;->l:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    const/4 p0, 0x0

    sput-object p0, Lcom/efs/sdk/launch/b;->l:Ljava/util/List;

    :cond_a4
    return-void
.end method

.method public static a(Ljava/lang/String;J)V
    .registers 5

    sget-object v0, Lcom/efs/sdk/launch/b;->m:Ljava/util/Map;

    if-eqz v0, :cond_24

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    sget-object v0, Lcom/efs/sdk/launch/b;->m:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_24

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Long;

    const/4 v1, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v0, v1

    sget-object p1, Lcom/efs/sdk/launch/b;->m:Ljava/util/Map;

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_24
    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_2f

    const-string p0, "LaunchTrace"

    const-string p1, "--->>> method name already exists or over quantity !"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2f
    return-void
.end method

.method public static a(Ljava/lang/String;Z)V
    .registers 6

    const-string v0, "app_<init>"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6f

    const-string v0, "app_attachBaseContext"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "LaunchTrace"

    if-eqz v0, :cond_42

    if-eqz p1, :cond_1e

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/efs/sdk/launch/b;->a:J

    const/4 p0, 0x1

    sput-boolean p0, Lcom/efs/sdk/launch/b;->f:Z

    return-void

    :cond_1e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/efs/sdk/launch/b;->b:J

    sget-wide v2, Lcom/efs/sdk/launch/b;->a:J

    sub-long/2addr p0, v2

    sput-wide p0, Lcom/efs/sdk/launch/b;->i:J

    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_6f

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "initTime is "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v2, Lcom/efs/sdk/launch/b;->i:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_42
    const-string v0, "app_onCreate"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_6f

    if-nez p1, :cond_6f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/efs/sdk/launch/b;->c:J

    sget-wide v2, Lcom/efs/sdk/launch/b;->b:J

    sub-long/2addr p0, v2

    sput-wide p0, Lcom/efs/sdk/launch/b;->j:J

    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_6f

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "buildTime is "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v2, Lcom/efs/sdk/launch/b;->j:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6f
    return-void
.end method

.method private static a(Lorg/json/JSONObject;)Z
    .registers 18

    move-object/from16 v0, p0

    const-string/jumbo v1, "userExtra"

    const-string/jumbo v2, "wl_page"

    const-string/jumbo v3, "wd_pagetm"

    const-string/jumbo v4, "wd_page"

    const-string/jumbo v5, "wl_build"

    const-string/jumbo v6, "wd_buildtm"

    const-string/jumbo v7, "wd_build"

    const-string/jumbo v8, "wl_init"

    const-string/jumbo v9, "wd_inittm"

    const-string/jumbo v10, "wd_init"

    const-string/jumbo v11, "wl_avgv"

    const-string v12, "l_version"

    const-string/jumbo v13, "w_url"

    const-string/jumbo v14, "w_type"

    :try_start_2b
    new-instance v15, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;

    move-object/from16 v16, v1

    const-string/jumbo v1, "startperf"

    invoke-direct {v15, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v14, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v13, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v12, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v11, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v10, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v9, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v8, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v7, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v6, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v5, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v4, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v3, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v15, v2, v1}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v15, v1, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    sget-boolean v0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz v0, :cond_b5

    const-string v0, "LaunchTrace"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "send cache cold launch report --->>> "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->generateString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b5
    invoke-static {}, Lcom/efs/sdk/launch/LaunchManager;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object v0

    if-eqz v0, :cond_c4

    invoke-virtual {v0, v15}, Lcom/efs/sdk/base/EfsReporter;->send(Lcom/efs/sdk/base/protocol/ILogProtocol;)V
    :try_end_be
    .catchall {:try_start_2b .. :try_end_be} :catchall_c0

    const/4 v0, 0x1

    return v0

    :catchall_c0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_c4
    const/4 v0, 0x0

    return v0
.end method

.method public static b(Ljava/lang/String;J)V
    .registers 5

    sget-object v0, Lcom/efs/sdk/launch/b;->m:Ljava/util/Map;

    if-eqz v0, :cond_1f

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    sget-object v0, Lcom/efs/sdk/launch/b;->m:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Long;

    const/4 v1, 0x1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v0, v1

    sget-object p1, Lcom/efs/sdk/launch/b;->m:Ljava/util/Map;

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1f
    sget-boolean p0, Lcom/efs/sdk/launch/LaunchManager;->isDebug:Z

    if-eqz p0, :cond_2a

    const-string p0, "LaunchTrace"

    const-string p1, "--->>> method name non-existent or over quantity !"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2a
    return-void
.end method
