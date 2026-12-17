###### Class com.umeng.ccg.d (com.umeng.ccg.d)
.class public Lcom/umeng/ccg/d;
.super Ljava/lang/Object;
.source "Monitor.java"

# interfaces
.implements Lcom/umeng/ccg/c$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/ccg/d$b;,
        Lcom/umeng/ccg/d$c;,
        Lcom/umeng/ccg/d$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "iucc"

.field private static final b:Ljava/lang/String;

.field private static c:Lorg/json/JSONObject;

.field private static final d:[Ljava/lang/String;

.field private static e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/umeng/analytics/pro/aa;",
            ">;"
        }
    .end annotation
.end field

.field private static f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/umeng/analytics/pro/aa;",
            ">;"
        }
    .end annotation
.end field

.field private static g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/umeng/analytics/pro/aa;",
            ">;"
        }
    .end annotation
.end field

.field private static j:Lcom/umeng/ccg/d$c;


# instance fields
.field private volatile h:Ljava/lang/String;

.field private i:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/umeng/ccg/d$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 61
    invoke-static {}, Lcom/umeng/analytics/pro/at;->b()Lcom/umeng/analytics/pro/at;

    move-result-object v0

    const-string v1, "ccfg"

    invoke-virtual {v0, v1}, Lcom/umeng/analytics/pro/at;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/umeng/ccg/d;->b:Ljava/lang/String;

    const/4 v0, 0x0

    .line 62
    sput-object v0, Lcom/umeng/ccg/d;->c:Lorg/json/JSONObject;

    const-string v1, "screen_off"

    const-string v2, "screen_unlock"

    const-string v3, "screen_on"

    .line 64
    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/umeng/ccg/d;->d:[Ljava/lang/String;

    .line 66
    sput-object v0, Lcom/umeng/ccg/d;->e:Ljava/util/ArrayList;

    .line 67
    sput-object v0, Lcom/umeng/ccg/d;->f:Ljava/util/ArrayList;

    .line 68
    sput-object v0, Lcom/umeng/ccg/d;->g:Ljava/util/ArrayList;

    .line 176
    new-instance v0, Lcom/umeng/ccg/d$c;

    invoke-direct {v0}, Lcom/umeng/ccg/d$c;-><init>()V

    sput-object v0, Lcom/umeng/ccg/d;->j:Lcom/umeng/ccg/d$c;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 69
    iput-object v0, p0, Lcom/umeng/ccg/d;->h:Ljava/lang/String;

    .line 71
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/umeng/ccg/d;->i:Ljava/util/Map;

    return-void
.end method

.method private a(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/umeng/analytics/pro/z;
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "batch"

    const-string v4, "action"

    const-string v5, "sdk"

    const-string v6, "col_apl"

    const-string v7, "hour_on"

    const-string/jumbo v8, "week_on"

    const-string v9, "col_delay_ts"

    const-string v10, "col_interval"

    const-string v11, "col_delay_times"

    const-string v12, "cfg"

    if-eqz v2, :cond_1f9

    .line 329
    instance-of v14, v2, Lorg/json/JSONObject;

    if-eqz v14, :cond_1f9

    .line 331
    :try_start_21
    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_1f9

    .line 332
    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    if-eqz v12, :cond_1f9

    .line 333
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-lez v14, :cond_1f9

    const/4 v14, 0x0

    .line 334
    invoke-virtual {v12, v14}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/json/JSONObject;

    .line 339
    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v15

    .line 342
    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    .line 345
    invoke-virtual {v12, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v17
    :try_end_46
    .catchall {:try_start_21 .. :try_end_46} :catchall_1f9

    if-eqz v15, :cond_1f7

    if-eqz v16, :cond_1f7

    if-nez v17, :cond_4e

    goto/16 :goto_1f7

    .line 351
    :cond_4e
    :try_start_4e
    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    .line 352
    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v14

    .line 353
    invoke-virtual {v12, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    const-string v13, "hit_sdk"

    .line 354
    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v18, v3

    .line 355
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 356
    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_b6

    .line 357
    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    move-object/from16 v19, v4

    .line 358
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    if-eqz v8, :cond_95

    .line 360
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v2

    move-object/from16 v20, v5

    const/4 v5, 0x0

    :goto_81
    if-ge v5, v2, :cond_97

    .line 362
    invoke-virtual {v8, v5}, Lorg/json/JSONArray;->getInt(I)I

    move-result v21

    move/from16 v22, v2

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move/from16 v2, v22

    goto :goto_81

    :cond_95
    move-object/from16 v20, v5

    .line 365
    :cond_97
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_ba

    .line 366
    new-instance v2, Lcom/umeng/analytics/pro/aj;

    invoke-direct {v2, v4}, Lcom/umeng/analytics/pro/aj;-><init>(Ljava/util/Set;)V

    .line 367
    sget-object v4, Lcom/umeng/ccg/d;->d:[Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b2

    .line 368
    invoke-direct {v0, v1, v2}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lcom/umeng/analytics/pro/aa;)V

    goto :goto_ba

    .line 370
    :cond_b2
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ba

    :cond_b6
    move-object/from16 v19, v4

    move-object/from16 v20, v5

    .line 375
    :cond_ba
    :goto_ba
    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_108

    .line 376
    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 377
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_108

    .line 378
    new-instance v5, Lcom/umeng/analytics/pro/ah;

    invoke-direct {v5, v2}, Lcom/umeng/analytics/pro/ah;-><init>(Ljava/lang/String;)V

    .line 379
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    move v7, v4

    :goto_d6
    const/16 v8, 0x18

    if-gt v7, v8, :cond_ea

    .line 382
    invoke-virtual {v5, v7}, Lcom/umeng/analytics/pro/ah;->a(I)Z

    move-result v8

    if-eqz v8, :cond_e7

    .line 384
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_e7
    add-int/lit8 v7, v7, 0x1

    goto :goto_d6

    .line 387
    :cond_ea
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v5

    if-lez v5, :cond_108

    .line 388
    new-instance v5, Lcom/umeng/analytics/pro/ad;

    invoke-direct {v5, v2}, Lcom/umeng/analytics/pro/ad;-><init>(Ljava/util/Set;)V

    .line 389
    sget-object v2, Lcom/umeng/ccg/d;->d:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_105

    .line 390
    invoke-direct {v0, v1, v5}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lcom/umeng/analytics/pro/aa;)V

    goto :goto_108

    .line 392
    :cond_105
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 400
    :cond_108
    :goto_108
    new-instance v2, Lcom/umeng/analytics/pro/af;

    invoke-direct {v2, v11}, Lcom/umeng/analytics/pro/af;-><init>(I)V

    .line 401
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 402
    new-instance v2, Lcom/umeng/analytics/pro/ae;

    invoke-direct {v2, v1, v14, v15}, Lcom/umeng/analytics/pro/ae;-><init>(Ljava/lang/String;J)V

    .line 403
    sget-object v5, Lcom/umeng/ccg/d;->d:[Ljava/lang/String;

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_125

    .line 404
    invoke-direct {v0, v1, v2}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lcom/umeng/analytics/pro/aa;)V

    goto :goto_128

    .line 406
    :cond_125
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 408
    :goto_128
    new-instance v2, Lcom/umeng/analytics/pro/ac;

    invoke-direct {v2, v9, v10}, Lcom/umeng/analytics/pro/ac;-><init>(J)V

    .line 409
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13e

    .line 410
    invoke-direct {v0, v1, v2}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lcom/umeng/analytics/pro/aa;)V

    .line 411
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_141

    .line 413
    :cond_13e
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 415
    :goto_141
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14d

    .line 416
    new-instance v2, Lcom/umeng/analytics/pro/ab;

    invoke-direct {v2, v1, v3}, Lcom/umeng/analytics/pro/ab;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_152

    .line 418
    :cond_14d
    new-instance v2, Lcom/umeng/analytics/pro/z;

    invoke-direct {v2, v1, v3}, Lcom/umeng/analytics/pro/z;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V
    :try_end_152
    .catchall {:try_start_4e .. :try_end_152} :catchall_1f5

    .line 420
    :goto_152
    :try_start_152
    invoke-virtual {v2, v13}, Lcom/umeng/analytics/pro/z;->a(Ljava/lang/String;)V

    const-string v3, ""

    move-object/from16 v5, p2

    move-object/from16 v7, v20

    .line 422
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1c2

    .line 423
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_1c2

    .line 424
    instance-of v7, v5, Lorg/json/JSONArray;

    if-eqz v7, :cond_1c2

    .line 425
    iget-object v7, v0, Lcom/umeng/ccg/d;->i:Ljava/util/Map;

    if-eqz v7, :cond_188

    .line 426
    invoke-interface {v7, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_188

    .line 427
    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v7

    .line 428
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8, v7}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 429
    new-instance v7, Lcom/umeng/ccg/d$a;

    invoke-direct {v7, v0, v8, v13}, Lcom/umeng/ccg/d$a;-><init>(Lcom/umeng/ccg/d;Lorg/json/JSONArray;Ljava/lang/String;)V

    .line 430
    iget-object v8, v0, Lcom/umeng/ccg/d;->i:Ljava/util/Map;

    invoke-interface {v8, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 433
    :cond_188
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v14, 0x0

    .line 434
    :goto_18d
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v14, v8, :cond_1c2

    .line 435
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v5, v14}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v8, v7, -0x1

    if-ge v14, v8, :cond_1bf

    .line 437
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ","

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_1bf
    add-int/lit8 v14, v14, 0x1

    goto :goto_18d

    .line 442
    :cond_1c2
    invoke-virtual {v2, v3}, Lcom/umeng/analytics/pro/z;->b(Ljava/lang/String;)V

    .line 443
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f3

    .line 445
    instance-of v1, v2, Lcom/umeng/analytics/pro/ab;

    if-eqz v1, :cond_1f3

    move-object/from16 v1, v19

    .line 446
    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e1

    .line 447
    move-object v3, v2

    check-cast v3, Lcom/umeng/analytics/pro/ab;

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/umeng/analytics/pro/ab;->d(Ljava/lang/String;)V

    :cond_1e1
    move-object/from16 v1, v18

    .line 449
    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1f3

    .line 450
    move-object v3, v2

    check-cast v3, Lcom/umeng/analytics/pro/ab;

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/umeng/analytics/pro/ab;->c(Ljava/lang/String;)V
    :try_end_1f3
    .catchall {:try_start_152 .. :try_end_1f3} :catchall_1f3

    :catchall_1f3
    :cond_1f3
    move-object v13, v2

    goto :goto_1fb

    :catchall_1f5
    const/4 v13, 0x0

    goto :goto_1fb

    :cond_1f7
    :goto_1f7
    const/4 v1, 0x0

    return-object v1

    :catchall_1f9
    :cond_1f9
    const/4 v1, 0x0

    move-object v13, v1

    :goto_1fb
    return-object v13
.end method

.method public static a()Lcom/umeng/ccg/d;
    .registers 1

    .line 189
    invoke-static {}, Lcom/umeng/ccg/d$b;->a()Lcom/umeng/ccg/d;

    move-result-object v0

    return-object v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 179
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 180
    invoke-virtual {v0, p1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 181
    sget-object p1, Lcom/umeng/ccg/d;->j:Lcom/umeng/ccg/d$c;

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;J)V
    .registers 9

    const-string/jumbo v0, "updateTsS1S2 : ts = "

    .line 534
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_60

    :try_start_9
    const-string v1, "@"

    .line 536
    invoke-virtual {p2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 537
    array-length v1, p2

    const/4 v2, 0x4

    if-ne v1, v2, :cond_60

    .line 538
    invoke-static {p1}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    if-eqz p1, :cond_60

    const/4 v1, 0x0

    .line 540
    aget-object v1, p2, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    const/4 v3, 0x1

    .line 541
    aget-object p2, p2, v3

    .line 542
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v3, "config_ts"

    .line 543
    invoke-interface {p1, v3, p3, p4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v3, "iucc_s1"

    .line 544
    invoke-interface {p1, v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v3, "iucc_s2"

    .line 545
    invoke-interface {p1, v3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const-string p1, "MobclickRT"

    .line 546
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "; s1 = "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "; s2 = "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_60
    .catchall {:try_start_9 .. :try_end_60} :catchall_60

    :catchall_60
    :cond_60
    return-void
.end method

.method private a(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 9

    .line 264
    :try_start_0
    invoke-direct {p0, p2}, Lcom/umeng/ccg/d;->b(Lorg/json/JSONObject;)J

    move-result-wide v0

    .line 266
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    .line 267
    sget-object v2, Lcom/umeng/commonsdk/UMConfigure;->sAppkey:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-static {p2, v2}, Lcom/umeng/analytics/pro/as;->a([B[B)[B

    move-result-object p2

    if-eqz p2, :cond_46

    .line 268
    array-length v2, p2

    const/4 v3, 0x1

    if-gt v2, v3, :cond_1d

    goto :goto_46

    .line 271
    :cond_1d
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    sget-object v4, Lcom/umeng/ccg/d;->b:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 272
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_46

    .line 275
    :try_start_2d
    invoke-virtual {v3, p2}, Ljava/io/FileOutputStream;->write([B)V

    .line 276
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_33
    .catchall {:try_start_2d .. :try_end_33} :catchall_41

    .line 278
    :try_start_33
    invoke-static {v3}, Lcom/umeng/analytics/pro/ap;->a(Ljava/io/Closeable;)V

    .line 281
    invoke-direct {p0, p1, p3, v0, v1}, Lcom/umeng/ccg/d;->a(Landroid/content/Context;Ljava/lang/String;J)V

    const-string p1, "MobclickRT"

    const-string p2, "saveConfigFile success."

    .line 282
    invoke-static {p1, p2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_46

    :catchall_41
    move-exception p1

    .line 278
    invoke-static {v3}, Lcom/umeng/analytics/pro/ap;->a(Ljava/io/Closeable;)V

    .line 279
    throw p1
    :try_end_46
    .catchall {:try_start_33 .. :try_end_46} :catchall_46

    :catchall_46
    :cond_46
    :goto_46
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 12

    const-string v0, "@"

    .line 585
    :try_start_2
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 586
    array-length v2, v1

    const/4 v3, 0x4

    if-eq v2, v3, :cond_b

    return-void

    :cond_b
    const/4 v2, 0x0

    .line 589
    aget-object v3, v1, v2

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    const/4 v5, 0x1

    .line 590
    aget-object v1, v1, v5

    .line 591
    iget-object v6, p0, Lcom/umeng/ccg/d;->h:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_c6

    const-string v7, "MobclickRT"

    if-nez v6, :cond_42

    .line 592
    :try_start_1f
    iget-object v6, p0, Lcom/umeng/ccg/d;->h:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 593
    array-length v8, v6

    const/4 v9, 0x2

    if-ne v8, v9, :cond_42

    .line 594
    aget-object v2, v6, v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 595
    aget-object v2, v6, v5

    cmp-long v5, v8, v3

    if-nez v5, :cond_42

    .line 596
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_42

    const-string/jumbo p1, "\u91cd\u590d\u7684iucc S1 and S2, \u5ffd\u7565\u672c\u6b21\u66f4\u65b0\uff0c\u4e0d\u53d1\u8d77fetch\u3002"

    .line 597
    invoke-static {v7, p1}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 603
    :cond_42
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    if-eqz v2, :cond_c6

    const-string v5, "config_ts"

    const-wide/16 v8, 0x0

    .line 605
    invoke-interface {v2, v5, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v2, v5, v3

    const/16 v5, 0x65

    if-eqz v2, :cond_86

    const-string v2, "local config ts != iuccS1, send FETCH_NEW_CONFIG msg."

    .line 608
    invoke-static {v7, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 609
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/ccg/d;->h:Ljava/lang/String;

    .line 610
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    .line 611
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v1

    .line 610
    invoke-static {v0, v5, v1, p1}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V

    return-void

    .line 616
    :cond_86
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/umeng/ccg/d;->d(Landroid/content/Context;)Ljava/lang/Long;

    .line 617
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/umeng/ccg/d;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 618
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c6

    const-string v2, "local S2 != iuccS2, send FETCH_NEW_CONFIG msg."

    .line 619
    invoke-static {v7, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 620
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/ccg/d;->h:Ljava/lang/String;

    .line 621
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    .line 622
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v1

    .line 621
    invoke-static {v0, v5, v1, p1}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V
    :try_end_c6
    .catchall {:try_start_1f .. :try_end_c6} :catchall_c6

    :catchall_c6
    :cond_c6
    return-void
.end method

.method private a(Ljava/lang/String;Lcom/umeng/analytics/pro/aa;)V
    .registers 4

    const-string v0, "screen_on"

    .line 306
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 307
    sget-object v0, Lcom/umeng/ccg/d;->e:Ljava/util/ArrayList;

    if-nez v0, :cond_13

    .line 308
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/umeng/ccg/d;->e:Ljava/util/ArrayList;

    .line 310
    :cond_13
    sget-object v0, Lcom/umeng/ccg/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_18
    const-string v0, "screen_off"

    .line 312
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 313
    sget-object v0, Lcom/umeng/ccg/d;->f:Ljava/util/ArrayList;

    if-nez v0, :cond_2b

    .line 314
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/umeng/ccg/d;->f:Ljava/util/ArrayList;

    .line 316
    :cond_2b
    sget-object v0, Lcom/umeng/ccg/d;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_30
    const-string v0, "screen_unlock"

    .line 318
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_48

    .line 319
    sget-object p1, Lcom/umeng/ccg/d;->g:Ljava/util/ArrayList;

    if-nez p1, :cond_43

    .line 320
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    sput-object p1, Lcom/umeng/ccg/d;->g:Ljava/util/ArrayList;

    .line 322
    :cond_43
    sget-object p1, Lcom/umeng/ccg/d;->g:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_48
    return-void
.end method

.method private a(Z)V
    .registers 4

    .line 691
    :try_start_0
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 693
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_25

    const-string v1, "should_fetch"

    if-eqz p1, :cond_1c

    :try_start_12
    const-string p1, "1"

    .line 695
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_25

    :cond_1c
    const-string p1, ""

    .line 697
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_25
    .catchall {:try_start_12 .. :try_end_25} :catchall_25

    :catchall_25
    :cond_25
    :goto_25
    return-void
.end method

.method private a(Lorg/json/JSONObject;)Z
    .registers 4

    if-eqz p1, :cond_2d

    const-string v0, "code"

    .line 200
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 202
    :try_start_a
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 203
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v1, v0, :cond_2d

    const-string v0, "cc"

    .line 204
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    const-string/jumbo v0, "ts"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1
    :try_end_29
    .catchall {:try_start_a .. :try_end_29} :catchall_2d

    if-eqz p1, :cond_2d

    const/4 p1, 0x1

    return p1

    :catchall_2d
    :cond_2d
    const/4 p1, 0x0

    return p1
.end method

.method private b(Lorg/json/JSONObject;)J
    .registers 4

    if-eqz p1, :cond_10

    const-string/jumbo v0, "ts"

    .line 217
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 219
    :try_start_b
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_10

    goto :goto_12

    :catchall_10
    :cond_10
    const-wide/16 v0, 0x0

    :goto_12
    return-wide v0
.end method

.method static synthetic b()Ljava/util/ArrayList;
    .registers 1

    .line 57
    sget-object v0, Lcom/umeng/ccg/d;->e:Ljava/util/ArrayList;

    return-object v0
.end method

.method private b(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 6

    const/4 v0, 0x0

    .line 236
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    sget-object v3, Lcom/umeng/ccg/d;->b:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 237
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_38

    if-nez v1, :cond_13

    return-object v0

    .line 242
    :cond_13
    :try_start_13
    invoke-virtual {p1, v3}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object p1
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_34

    .line 243
    :try_start_17
    invoke-static {p1}, Lcom/umeng/commonsdk/statistics/common/HelperUtils;->readStreamToByteArray(Ljava/io/InputStream;)[B

    move-result-object v1

    .line 244
    sget-object v2, Lcom/umeng/commonsdk/UMConfigure;->sAppkey:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-static {v1, v2}, Lcom/umeng/analytics/pro/as;->a([B[B)[B

    move-result-object v1

    .line 245
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_17 .. :try_end_2f} :catchall_35

    .line 249
    :try_start_2f
    invoke-static {p1}, Lcom/umeng/analytics/pro/ap;->a(Ljava/io/Closeable;)V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_32

    :catchall_32
    move-object v0, v2

    goto :goto_38

    :catchall_34
    move-object p1, v0

    :catchall_35
    :try_start_35
    invoke-static {p1}, Lcom/umeng/analytics/pro/ap;->a(Ljava/io/Closeable;)V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_38

    :catchall_38
    :goto_38
    return-object v0
.end method

.method private b(Ljava/lang/String;)V
    .registers 5

    .line 634
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "interval_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 635
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 637
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_28
    return-void
.end method

.method static synthetic c()Ljava/util/ArrayList;
    .registers 1

    .line 57
    sget-object v0, Lcom/umeng/ccg/d;->f:Ljava/util/ArrayList;

    return-object v0
.end method

.method private c(Landroid/content/Context;)V
    .registers 4

    .line 294
    invoke-static {p1}, Lcom/umeng/commonsdk/statistics/idtracking/ImprintHandler;->getImprintService(Landroid/content/Context;)Lcom/umeng/commonsdk/statistics/idtracking/ImprintHandler;

    move-result-object p1

    new-instance v0, Lcom/umeng/ccg/d$1;

    invoke-direct {v0, p0}, Lcom/umeng/ccg/d$1;-><init>(Lcom/umeng/ccg/d;)V

    const-string v1, "iucc"

    invoke-virtual {p1, v1, v0}, Lcom/umeng/commonsdk/statistics/idtracking/ImprintHandler;->registImprintCallback(Ljava/lang/String;Lcom/umeng/commonsdk/statistics/internal/UMImprintChangeCallback;)V

    return-void
.end method

.method private c(Lorg/json/JSONObject;)V
    .registers 11

    const-string v0, "screen_unlock"

    const-string v1, "screen_off"

    const-string v2, "screen_on"

    const-string v3, "col_apl"

    const-string v4, "col_lbs"

    const-string v5, "col_bs"

    const-string v6, "col_wifi"

    if-eqz p1, :cond_c7

    .line 464
    instance-of v7, p1, Lorg/json/JSONObject;

    if-nez v7, :cond_16

    goto/16 :goto_c7

    :cond_16
    const-string v7, "cc"

    .line 467
    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1f

    return-void

    .line 471
    :cond_1f
    :try_start_1f
    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 474
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_33

    .line 475
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-direct {p0, v6, v7}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/umeng/analytics/pro/z;

    move-result-object v6

    goto :goto_34

    :cond_33
    move-object v6, v8

    .line 478
    :goto_34
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_43

    .line 479
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-direct {p0, v5, v7}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/umeng/analytics/pro/z;

    move-result-object v5

    goto :goto_44

    :cond_43
    move-object v5, v8

    .line 482
    :goto_44
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_53

    .line 483
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-direct {p0, v4, v7}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/umeng/analytics/pro/z;

    move-result-object v4

    goto :goto_54

    :cond_53
    move-object v4, v8

    .line 486
    :goto_54
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_63

    .line 487
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-direct {p0, v3, v7}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/umeng/analytics/pro/z;

    move-result-object v3

    goto :goto_64

    :cond_63
    move-object v3, v8

    .line 490
    :goto_64
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_73

    .line 491
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-direct {p0, v2, v7}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/umeng/analytics/pro/z;

    move-result-object v2

    goto :goto_74

    :cond_73
    move-object v2, v8

    .line 494
    :goto_74
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_83

    .line 495
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-direct {p0, v1, v7}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/umeng/analytics/pro/z;

    move-result-object v1

    goto :goto_84

    :cond_83
    move-object v1, v8

    .line 498
    :goto_84
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_92

    .line 499
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/umeng/analytics/pro/z;

    move-result-object v8

    .line 501
    :cond_92
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v6, :cond_9c

    .line 503
    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9c
    if-eqz v5, :cond_a1

    .line 506
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a1
    if-eqz v4, :cond_a6

    .line 509
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a6
    if-eqz v3, :cond_ab

    .line 512
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_ab
    if-eqz v2, :cond_b0

    .line 515
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b0
    if-eqz v1, :cond_b5

    .line 518
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b5
    if-eqz v8, :cond_ba

    .line 521
    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 524
    :cond_ba
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    .line 526
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v1

    const/16 v2, 0xca

    .line 524
    invoke-static {v0, v2, v1, p1}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V
    :try_end_c7
    .catchall {:try_start_1f .. :try_end_c7} :catchall_c7

    :catchall_c7
    :cond_c7
    :goto_c7
    return-void
.end method

.method private d(Landroid/content/Context;)Ljava/lang/Long;
    .registers 6

    const-wide/16 v0, 0x0

    .line 556
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 558
    :try_start_6
    invoke-static {p1}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    if-eqz p1, :cond_17

    const-string v3, "iucc_s1"

    .line 560
    invoke-interface {p1, v3, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1
    :try_end_16
    .catchall {:try_start_6 .. :try_end_16} :catchall_17

    move-object v2, p1

    :catchall_17
    :cond_17
    return-object v2
.end method

.method static synthetic d()Ljava/util/ArrayList;
    .registers 1

    .line 57
    sget-object v0, Lcom/umeng/ccg/d;->g:Ljava/util/ArrayList;

    return-object v0
.end method

.method private e(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    .line 572
    :try_start_2
    invoke-static {p1}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    if-eqz p1, :cond_f

    const-string v1, "iucc_s2"

    .line 574
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_f

    move-object v0, p1

    :catchall_f
    :cond_f
    return-object v0
.end method

.method private e()Z
    .registers 5

    .line 644
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3a

    const-string v2, "sdk_type_ver"

    const-string v3, ""

    .line 646
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 647
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 648
    invoke-direct {p0}, Lcom/umeng/ccg/d;->f()V

    return v1

    .line 653
    :cond_1d
    :try_start_1d
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 654
    invoke-static {v2}, Lcom/umeng/analytics/pro/ap;->a(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object v0

    .line 657
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 659
    invoke-static {}, Lcom/umeng/analytics/pro/ap;->a()Ljava/util/Map;

    move-result-object v2

    .line 661
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    .line 663
    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_36
    .catchall {:try_start_1d .. :try_end_36} :catchall_3a

    if-nez v0, :cond_3a

    const/4 v0, 0x1

    return v0

    :catchall_3a
    :cond_3a
    return v1
.end method

.method private f()V
    .registers 4

    .line 676
    :try_start_0
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 678
    invoke-static {}, Lcom/umeng/analytics/pro/ap;->a()Ljava/util/Map;

    move-result-object v1

    .line 680
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 681
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sdk_type_ver"

    .line 682
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_24
    .catchall {:try_start_0 .. :try_end_24} :catchall_24

    :catchall_24
    :cond_24
    return-void
.end method

.method private g()Z
    .registers 5

    const/4 v0, 0x0

    .line 708
    :try_start_1
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/analytics/pro/aq;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v2, "should_fetch"

    const-string v3, ""

    .line 710
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 711
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_1a

    if-nez v1, :cond_1a

    const/4 v0, 0x1

    :catchall_1a
    :cond_1a
    return v0
.end method


# virtual methods
.method public a(Landroid/content/Context;)V
    .registers 5

    .line 195
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x69

    invoke-static {p1, v2, v0, v1}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/lang/Object;I)V
    .registers 22

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string/jumbo v2, "\u8c03\u7528["

    const-string/jumbo v3, "\u5ffd\u7565 \u672c\u6b21\u91c7\u96c6\u9879["

    const-string v4, "screen_unlock event param: "

    const-string v5, "screen_off event param: "

    const-string v6, "screen_on event param: "

    const-string v7, "Local switch of ["

    const-string v8, "recv START_COLLECT msg. name is : "

    const-string v9, "[IMPRINT_IUCC_CHANGED] iucc : "

    const-string v10, "[imprint] send request. body: "

    const-string v11, "iucc"

    const-string v12, "result"

    const-string v13, ""

    const-string v15, "config"

    const-string v14, "MobclickRT"

    move-object/from16 v18, v10

    const-string v10, "manual check iucc value: "

    packed-switch p2, :pswitch_data_4e6

    const-string v9, "screen_unlock"

    const-string v10, "screen_off"

    const-string v11, "screen_on"

    packed-switch p2, :pswitch_data_4f8

    const-string v0, "https://aspect-upush.umeng.com/occa/v1/event/report"

    packed-switch p2, :pswitch_data_502

    goto/16 :goto_4e4

    :pswitch_39
    const-string v2, "recv REPORT_SCREEN_UNLOCK msg."

    .line 1076
    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1078
    :try_start_3e
    invoke-direct {v1, v9}, Lcom/umeng/ccg/d;->b(Ljava/lang/String;)V

    .line 1079
    iget-object v2, v1, Lcom/umeng/ccg/d;->i:Ljava/util/Map;

    invoke-interface {v2, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4e4

    .line 1080
    iget-object v2, v1, Lcom/umeng/ccg/d;->i:Ljava/util/Map;

    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/umeng/ccg/d$a;

    if-eqz v2, :cond_4e4

    .line 1082
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v3

    .line 1083
    invoke-virtual {v2}, Lcom/umeng/ccg/d$a;->a()Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v2}, Lcom/umeng/ccg/d$a;->b()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x2

    .line 1082
    invoke-static {v3, v6, v5, v2}, Lcom/umeng/analytics/pro/al;->a(Landroid/content/Context;ILorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 1084
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1086
    new-instance v3, Lcom/umeng/analytics/pro/an;

    invoke-direct {v3, v0, v2}, Lcom/umeng/analytics/pro/an;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    invoke-static {v3, v4, v5, v0}, Lcom/umeng/analytics/pro/ar;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V
    :try_end_84
    .catchall {:try_start_3e .. :try_end_84} :catchall_4e4

    goto/16 :goto_4e4

    :pswitch_86
    const-string v2, "recv REPORT_SCREEN_OFF msg."

    .line 1054
    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1056
    :try_start_8b
    invoke-direct {v1, v10}, Lcom/umeng/ccg/d;->b(Ljava/lang/String;)V

    .line 1057
    iget-object v2, v1, Lcom/umeng/ccg/d;->i:Ljava/util/Map;

    invoke-interface {v2, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4e4

    .line 1058
    iget-object v2, v1, Lcom/umeng/ccg/d;->i:Ljava/util/Map;

    invoke-interface {v2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/umeng/ccg/d$a;

    if-eqz v2, :cond_4e4

    .line 1060
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v3

    .line 1061
    invoke-virtual {v2}, Lcom/umeng/ccg/d$a;->a()Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v2}, Lcom/umeng/ccg/d$a;->b()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x3

    .line 1060
    invoke-static {v3, v6, v4, v2}, Lcom/umeng/analytics/pro/al;->a(Landroid/content/Context;ILorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 1062
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1064
    new-instance v3, Lcom/umeng/analytics/pro/an;

    invoke-direct {v3, v0, v2}, Lcom/umeng/analytics/pro/an;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    invoke-static {v3, v4, v5, v0}, Lcom/umeng/analytics/pro/ar;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V
    :try_end_d1
    .catchall {:try_start_8b .. :try_end_d1} :catchall_4e4

    goto/16 :goto_4e4

    :pswitch_d3
    const-string v2, "recv REPORT_SCREEN_ON msg."

    .line 1032
    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1034
    :try_start_d8
    invoke-direct {v1, v11}, Lcom/umeng/ccg/d;->b(Ljava/lang/String;)V

    .line 1035
    iget-object v2, v1, Lcom/umeng/ccg/d;->i:Ljava/util/Map;

    invoke-interface {v2, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4e4

    .line 1036
    iget-object v2, v1, Lcom/umeng/ccg/d;->i:Ljava/util/Map;

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/umeng/ccg/d$a;

    if-eqz v2, :cond_4e4

    .line 1038
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v3

    .line 1039
    invoke-virtual {v2}, Lcom/umeng/ccg/d$a;->a()Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v2}, Lcom/umeng/ccg/d$a;->b()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    .line 1038
    invoke-static {v3, v5, v4, v2}, Lcom/umeng/analytics/pro/al;->a(Landroid/content/Context;ILorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 1040
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1042
    new-instance v3, Lcom/umeng/analytics/pro/an;

    invoke-direct {v3, v0, v2}, Lcom/umeng/analytics/pro/an;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    invoke-static {v3, v4, v5, v0}, Lcom/umeng/analytics/pro/ar;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V

    goto/16 :goto_4e4

    :pswitch_120
    if-eqz v0, :cond_4e4

    .line 973
    instance-of v4, v0, Lorg/json/JSONObject;

    if-eqz v4, :cond_4e4

    .line 974
    check-cast v0, Lorg/json/JSONObject;

    const-string v4, "actionName"

    .line 975
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 976
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 978
    invoke-static {v4}, Lcom/umeng/ccg/b;->a(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_15b

    .line 979
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "] is off, ignore this command."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 982
    :cond_15b
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    .line 983
    sget-object v6, Lcom/umeng/ccg/d;->d:[Ljava/lang/String;

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a9

    .line 985
    invoke-virtual {v11, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17f

    const-string v0, "register Intent.ACTION_SCREEN_ON"

    .line 986
    invoke-static {v14, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 987
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "android.intent.action.SCREEN_ON"

    invoke-static {v0, v2}, Lcom/umeng/ccg/d;->a(Landroid/content/Context;Ljava/lang/String;)V

    .line 989
    :cond_17f
    invoke-virtual {v10, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_193

    const-string v0, "register Intent.ACTION_SCREEN_OFF"

    .line 990
    invoke-static {v14, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 991
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "android.intent.action.SCREEN_OFF"

    invoke-static {v0, v2}, Lcom/umeng/ccg/d;->a(Landroid/content/Context;Ljava/lang/String;)V

    .line 993
    :cond_193
    invoke-virtual {v9, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4e4

    const-string v0, "register Intent.ACTION_USER_PRESENT"

    .line 994
    invoke-static {v14, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 995
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "android.intent.action.USER_PRESENT"

    invoke-static {v0, v2}, Lcom/umeng/ccg/d;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_4e4

    .line 999
    :cond_1a9
    invoke-direct {v1, v4}, Lcom/umeng/ccg/d;->b(Ljava/lang/String;)V

    .line 1001
    invoke-static {}, Lcom/umeng/ccg/CcgAgent;->hasRegistedActionInfo()Z

    move-result v6

    if-eqz v6, :cond_218

    const-string v6, "anti"

    .line 1003
    invoke-static {v6}, Lcom/umeng/ccg/CcgAgent;->getActionInfo(Ljava/lang/String;)Lcom/umeng/ccg/ActionInfo;

    move-result-object v6

    if-eqz v6, :cond_1bd

    const/16 v16, 0x1

    goto :goto_1bf

    :cond_1bd
    const/16 v16, 0x0

    :goto_1bf
    const-string v6, "local_hit_sdk"

    .line 1006
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1007
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1f7

    .line 1008
    invoke-static {v6}, Lcom/umeng/ccg/CcgAgent;->getActionInfo(Ljava/lang/String;)Lcom/umeng/ccg/ActionInfo;

    move-result-object v3

    if-eqz v3, :cond_20d

    .line 1010
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "] onCommand\u63a5\u53e3\u65b9\u6cd5, \u53c2\u6570: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1011
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    invoke-interface {v3, v2, v4, v0}, Lcom/umeng/ccg/ActionInfo;->onCommand(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_20d

    .line 1014
    :cond_1f7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "]\u91c7\u96c6\u8bf7\u6c42."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_20d
    :goto_20d
    if-nez v16, :cond_4e4

    .line 1018
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/umeng/analytics/pro/ap;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_4e4

    .line 1023
    :cond_218
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/umeng/analytics/pro/ap;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_4e4

    :pswitch_221
    const-string v2, "recv COLLECTION_JUDGMENT msg."

    .line 936
    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_4e4

    .line 938
    instance-of v2, v0, Ljava/util/ArrayList;

    if-eqz v2, :cond_4e4

    .line 939
    check-cast v0, Ljava/util/ArrayList;

    .line 940
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_4e4

    const/4 v3, 0x0

    :goto_235
    if-ge v3, v2, :cond_4e4

    .line 945
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/umeng/analytics/pro/z;

    .line 947
    invoke-virtual {v4}, Lcom/umeng/analytics/pro/z;->a()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 948
    invoke-interface {v4, v5, v6}, Lcom/umeng/analytics/pro/ag;->a(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_28b

    .line 951
    sget-object v5, Lcom/umeng/ccg/d;->d:[Ljava/lang/String;

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v4}, Lcom/umeng/analytics/pro/z;->a()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4
    :try_end_256
    .catchall {:try_start_d8 .. :try_end_256} :catchall_4e4

    const-string v5, "delay"

    if-nez v4, :cond_263

    .line 952
    :try_start_25a
    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    mul-long/2addr v6, v8

    move-wide v11, v6

    goto :goto_265

    :cond_263
    const-wide/16 v11, 0x0

    .line 955
    :goto_265
    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 956
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "send START_COLLECT msg, delayTs = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 957
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v7

    const/16 v8, 0xcb

    .line 959
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v9

    .line 957
    invoke-static/range {v7 .. v12}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;J)V

    :cond_28b
    add-int/lit8 v3, v3, 0x1

    goto :goto_235

    :pswitch_28e
    const-string v2, "recv PARSE_CONFIG msg."

    .line 925
    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_4e4

    .line 926
    instance-of v2, v0, Lorg/json/JSONObject;

    if-eqz v2, :cond_4e4

    .line 927
    check-cast v0, Lorg/json/JSONObject;

    .line 928
    invoke-direct {v1, v0}, Lcom/umeng/ccg/d;->c(Lorg/json/JSONObject;)V
    :try_end_29e
    .catchall {:try_start_25a .. :try_end_29e} :catchall_4e4

    goto/16 :goto_4e4

    :pswitch_2a0
    if-eqz v0, :cond_4e4

    .line 913
    :try_start_2a2
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_4e4

    .line 914
    check-cast v0, Ljava/lang/String;

    .line 915
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 916
    invoke-direct {v1, v0}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;)V
    :try_end_2bb
    .catchall {:try_start_2a2 .. :try_end_2bb} :catchall_2bd

    goto/16 :goto_4e4

    :catchall_2bd
    move-exception v0

    .line 920
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[imprint] process error "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4e4

    :pswitch_2d6
    if-eqz v0, :cond_4e4

    .line 862
    instance-of v2, v0, Lorg/json/JSONObject;

    if-eqz v2, :cond_4e4

    .line 864
    :try_start_2dc
    check-cast v0, Lorg/json/JSONObject;

    if-eqz v0, :cond_30a

    .line 867
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_30a

    .line 868
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    and-int/2addr v2, v3

    if-eqz v2, :cond_302

    .line 871
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_302

    .line 872
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    sput-object v0, Lcom/umeng/ccg/d;->c:Lorg/json/JSONObject;

    if-eqz v0, :cond_302

    .line 874
    invoke-static {v0}, Lcom/umeng/ccg/CcgAgent;->notifyConfigReady(Lorg/json/JSONObject;)V

    const/16 v17, 0x1

    goto :goto_304

    :cond_302
    const/16 v17, 0x0

    :goto_304
    if-nez v17, :cond_30a

    const/4 v0, 0x0

    .line 880
    invoke-static {v0}, Lcom/umeng/ccg/CcgAgent;->notifyConfigReady(Lorg/json/JSONObject;)V

    .line 885
    :cond_30a
    invoke-direct/range {p0 .. p0}, Lcom/umeng/ccg/d;->e()Z

    move-result v0

    if-eqz v0, :cond_330

    const-string v0, "--->>> \u68c0\u6d4b\u5230\u96c6\u6210\u7684SDK\u7c7b\u578b\u96c6\u5408\u53d1\u751f\u53d8\u5316\uff0c\u53d1\u8d77\u4e91\u914d\u53c2\u6570\u62c9\u53d6\u8bf7\u6c42(\u8bbe\u7f6e\u672c\u5730should fetch\u6807\u5fd7)."

    .line 887
    invoke-static {v14, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 889
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v11, v13}, Lcom/umeng/commonsdk/framework/UMEnvelopeBuild;->imprintProperty(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    .line 891
    invoke-direct {v1, v2}, Lcom/umeng/ccg/d;->a(Z)V

    .line 892
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    .line 893
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v3

    const/16 v4, 0x65

    .line 892
    invoke-static {v2, v4, v3, v0}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V

    goto/16 :goto_4e4

    .line 898
    :cond_330
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/umeng/ccg/d;->c(Landroid/content/Context;)V

    .line 899
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v11, v13}, Lcom/umeng/commonsdk/framework/UMEnvelopeBuild;->imprintProperty(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 901
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 902
    invoke-direct {v1, v0}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;)V
    :try_end_352
    .catchall {:try_start_2dc .. :try_end_352} :catchall_4e4

    goto/16 :goto_4e4

    .line 814
    :pswitch_354
    invoke-static {}, Lcom/umeng/ccg/CcgAgent;->getCollectItemList()[Ljava/lang/String;

    move-result-object v0

    .line 815
    array-length v2, v0

    const/4 v3, 0x0

    :goto_35a
    if-ge v3, v2, :cond_385

    aget-object v4, v0, v3

    .line 816
    invoke-static {v4}, Lcom/umeng/ccg/CcgAgent;->getForbidSdkArray(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v5

    .line 817
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "[forbid_sdk] \u91c7\u96c6\u9879: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "; \u503c: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v5}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_35a

    :cond_385
    const-string v0, "[workEvent]: recv LOAD_CONFIG msg."

    .line 822
    invoke-static {v14, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 823
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v0, 0x6a

    .line 826
    :try_start_391
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/umeng/ccg/d;->b(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v14
    :try_end_399
    .catchall {:try_start_391 .. :try_end_399} :catchall_3d4

    if-eqz v14, :cond_3bb

    .line 827
    :try_start_39b
    instance-of v3, v14, Lorg/json/JSONObject;

    if-eqz v3, :cond_3bb

    .line 828
    invoke-direct {v1, v14}, Lcom/umeng/ccg/d;->a(Lorg/json/JSONObject;)Z

    move-result v3

    if-eqz v3, :cond_3b0

    .line 829
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x1

    or-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_3c5

    .line 832
    :cond_3b0
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x0

    or-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_3c5

    .line 836
    :cond_3bb
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x0

    or-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2
    :try_end_3c5
    .catchall {:try_start_39b .. :try_end_3c5} :catchall_3d5

    .line 843
    :goto_3c5
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 845
    :try_start_3ca
    invoke-virtual {v3, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v14, :cond_3e6

    .line 846
    instance-of v2, v14, Lorg/json/JSONObject;
    :try_end_3d1
    .catchall {:try_start_3ca .. :try_end_3d1} :catchall_3e6

    if-eqz v2, :cond_3e6

    goto :goto_3e3

    :catchall_3d4
    const/4 v14, 0x0

    .line 843
    :catchall_3d5
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 845
    :try_start_3da
    invoke-virtual {v3, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v14, :cond_3e6

    .line 846
    instance-of v2, v14, Lorg/json/JSONObject;

    if-eqz v2, :cond_3e6

    .line 847
    :goto_3e3
    invoke-virtual {v3, v15, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3e6
    .catchall {:try_start_3da .. :try_end_3e6} :catchall_3e6

    .line 853
    :catchall_3e6
    :cond_3e6
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    .line 855
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v4

    .line 853
    invoke-static {v2, v0, v4, v3}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V

    goto/16 :goto_4e4

    :pswitch_3f3
    const-string v0, "[workEvent]: recv FETCH_FAILED msg."

    .line 809
    invoke-static {v14, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4e4

    :pswitch_3fa
    const-string v2, "[workEvent]: recv FETCH_SUCCESS msg."

    .line 784
    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 785
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v0, :cond_4e4

    .line 786
    instance-of v3, v0, Lorg/json/JSONObject;

    if-eqz v3, :cond_4e4

    .line 789
    :try_start_409
    check-cast v0, Lorg/json/JSONObject;

    .line 790
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string/jumbo v4, "sourceIucc"

    .line 791
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v3, :cond_4e4

    .line 794
    invoke-direct/range {p0 .. p0}, Lcom/umeng/ccg/d;->g()Z

    move-result v4

    if-eqz v4, :cond_42a

    const-string v4, "--->>> \u6210\u529f\u62c9\u53d6\u4e91\u914d\u53c2\u6570\u540e\uff0c\u68c0\u6d4b\u5230should fetch\u6807\u5fd7\uff0c\u6e05\u9664\u6b64\u6807\u5fd7\u3002\u66f4\u65b0SDK\u7c7b\u578b\u96c6\u7f13\u5b58\u503c"

    .line 795
    invoke-static {v14, v4}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 796
    invoke-direct/range {p0 .. p0}, Lcom/umeng/ccg/d;->f()V

    const/4 v4, 0x0

    .line 797
    invoke-direct {v1, v4}, Lcom/umeng/ccg/d;->a(Z)V

    .line 799
    :cond_42a
    invoke-direct {v1, v2, v3, v0}, Lcom/umeng/ccg/d;->a(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_42d
    .catchall {:try_start_409 .. :try_end_42d} :catchall_4e4

    goto/16 :goto_4e4

    :pswitch_42f
    const-string v2, "[workEvent]: recv FETCH_RESPONSE msg."

    .line 752
    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 753
    iput-object v13, v1, Lcom/umeng/ccg/d;->h:Ljava/lang/String;

    const/16 v2, 0x68

    if-eqz v0, :cond_467

    .line 754
    instance-of v3, v0, Lorg/json/JSONObject;

    if-eqz v3, :cond_467

    .line 756
    :try_start_43e
    check-cast v0, Lorg/json/JSONObject;

    .line 757
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 759
    invoke-direct {v1, v3}, Lcom/umeng/ccg/d;->a(Lorg/json/JSONObject;)Z

    move-result v3

    if-eqz v3, :cond_459

    .line 761
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    .line 763
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v3

    const/16 v4, 0x67

    .line 761
    invoke-static {v2, v4, v3, v0}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V

    goto/16 :goto_4e4

    .line 767
    :cond_459
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    .line 769
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v3

    const/4 v4, 0x0

    .line 767
    invoke-static {v0, v2, v3, v4}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V
    :try_end_465
    .catchall {:try_start_43e .. :try_end_465} :catchall_4e4

    goto/16 :goto_4e4

    .line 777
    :cond_467
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    .line 779
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v3

    const/4 v4, 0x0

    .line 777
    invoke-static {v0, v2, v3, v4}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V

    goto :goto_4e4

    :pswitch_474
    if-eqz v0, :cond_4e4

    .line 725
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_4e4

    .line 726
    check-cast v0, Ljava/lang/String;

    .line 727
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[workEvent]: recv FETCH_NEW_CONFIG msg. source iucc is: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 729
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/umeng/analytics/pro/al;->a(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_4bc

    .line 733
    :try_start_498
    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v4, v18

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 734
    new-instance v3, Lcom/umeng/analytics/pro/ao;

    const-string v4, "https://ucc.umeng.com/v2/inn/fetch"

    invoke-direct {v3, v4, v2, v0}, Lcom/umeng/analytics/pro/ao;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    invoke-static {v3, v4, v5, v0}, Lcom/umeng/analytics/pro/ar;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V

    .line 738
    :cond_4bc
    invoke-direct/range {p0 .. p0}, Lcom/umeng/ccg/d;->g()Z

    move-result v0

    if-eqz v0, :cond_4e4

    .line 739
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/umeng/ccg/d;->c(Landroid/content/Context;)V

    .line 740
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v11, v13}, Lcom/umeng/commonsdk/framework/UMEnvelopeBuild;->imprintProperty(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 742
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 743
    invoke-direct {v1, v0}, Lcom/umeng/ccg/d;->a(Ljava/lang/String;)V
    :try_end_4e4
    .catchall {:try_start_498 .. :try_end_4e4} :catchall_4e4

    :catchall_4e4
    :cond_4e4
    :goto_4e4
    return-void

    nop

    :pswitch_data_4e6
    .packed-switch 0x65
        :pswitch_474
        :pswitch_42f
        :pswitch_3fa
        :pswitch_3f3
        :pswitch_354
        :pswitch_2d6
        :pswitch_2a0
    .end packed-switch

    :pswitch_data_4f8
    .packed-switch 0xc9
        :pswitch_28e
        :pswitch_221
        :pswitch_120
    .end packed-switch

    :pswitch_data_502
    .packed-switch 0x12d
        :pswitch_d3
        :pswitch_86
        :pswitch_39
    .end packed-switch
.end method

###### Class com.umeng.ccg.d.AnonymousClass1 (com.umeng.ccg.d$1)
.class Lcom/umeng/ccg/d$1;
.super Ljava/lang/Object;
.source "Monitor.java"

# interfaces
.implements Lcom/umeng/commonsdk/statistics/internal/UMImprintChangeCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/ccg/d;->c(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/ccg/d;


# direct methods
.method constructor <init>(Lcom/umeng/ccg/d;)V
    .registers 2

    .line 294
    iput-object p1, p0, Lcom/umeng/ccg/d$1;->a:Lcom/umeng/ccg/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onImprintValueChanged(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 297
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object p1

    const/16 v0, 0x6b

    .line 299
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v1

    .line 297
    invoke-static {p1, v0, v1, p2}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V

    return-void
.end method

###### Class com.umeng.ccg.d.a (com.umeng.ccg.d$a)
.class public Lcom/umeng/ccg/d$a;
.super Ljava/lang/Object;
.source "Monitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/ccg/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/ccg/d;

.field private b:Lorg/json/JSONArray;

.field private c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/umeng/ccg/d;Lorg/json/JSONArray;Ljava/lang/String;)V
    .registers 4

    .line 84
    iput-object p1, p0, Lcom/umeng/ccg/d$a;->a:Lcom/umeng/ccg/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput-object p2, p0, Lcom/umeng/ccg/d$a;->b:Lorg/json/JSONArray;

    .line 86
    iput-object p3, p0, Lcom/umeng/ccg/d$a;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Lorg/json/JSONArray;
    .registers 2

    .line 77
    iget-object v0, p0, Lcom/umeng/ccg/d$a;->b:Lorg/json/JSONArray;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    .line 81
    iget-object v0, p0, Lcom/umeng/ccg/d$a;->c:Ljava/lang/String;

    return-object v0
.end method

###### Class com.umeng.ccg.d.b (com.umeng.ccg.d$b)
.class Lcom/umeng/ccg/d$b;
.super Ljava/lang/Object;
.source "Monitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/ccg/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# static fields
.field private static final a:Lcom/umeng/ccg/d;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 185
    new-instance v0, Lcom/umeng/ccg/d;

    invoke-direct {v0}, Lcom/umeng/ccg/d;-><init>()V

    sput-object v0, Lcom/umeng/ccg/d$b;->a:Lcom/umeng/ccg/d;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/umeng/ccg/d;
    .registers 1

    .line 184
    sget-object v0, Lcom/umeng/ccg/d$b;->a:Lcom/umeng/ccg/d;

    return-object v0
.end method

###### Class com.umeng.ccg.d.c (com.umeng.ccg.d$c)
.class public Lcom/umeng/ccg/d$c;
.super Landroid/content/BroadcastReceiver;
.source "Monitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/ccg/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/util/ArrayList;)J
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/umeng/analytics/pro/aa;",
            ">;)J"
        }
    .end annotation

    if-eqz p1, :cond_23

    .line 94
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_23

    const/4 v0, 0x0

    .line 98
    :goto_9
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_23

    .line 99
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/umeng/analytics/pro/aa;

    .line 100
    instance-of v2, v1, Lcom/umeng/analytics/pro/ac;

    if-eqz v2, :cond_20

    .line 101
    check-cast v1, Lcom/umeng/analytics/pro/ac;

    invoke-virtual {v1}, Lcom/umeng/analytics/pro/ac;->c()J

    move-result-wide v0

    goto :goto_25

    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_23
    const-wide/16 v0, 0x0

    :goto_25
    return-wide v0
.end method

.method public b(Ljava/util/ArrayList;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/umeng/analytics/pro/aa;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_22

    .line 111
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_22

    move v1, v0

    .line 115
    :goto_a
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_20

    .line 116
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/umeng/analytics/pro/aa;

    .line 117
    invoke-interface {v2}, Lcom/umeng/analytics/pro/aa;->b()Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_22

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_20
    const/4 p1, 0x1

    move v0, p1

    :cond_22
    :goto_22
    return v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 14

    .line 130
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 131
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_b

    return-void

    :cond_b
    const-string p2, "android.intent.action.SCREEN_ON"

    .line 134
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_bd

    const-wide/16 v0, 0x3e8

    const-string v2, "MobclickRT"

    if-eqz p2, :cond_49

    :try_start_17
    const-string p2, "recv intent : ACTION_SCREEN_ON"

    .line 135
    invoke-static {v2, p2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    invoke-static {}, Lcom/umeng/ccg/d;->b()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/umeng/ccg/d$c;->b(Ljava/util/ArrayList;)Z

    move-result p2

    if-eqz p2, :cond_44

    const-string p2, "report screen_on event."

    .line 138
    invoke-static {v2, p2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    invoke-static {}, Lcom/umeng/ccg/d;->b()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/umeng/ccg/d$c;->a(Ljava/util/ArrayList;)J

    move-result-wide v3

    .line 140
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v5

    const/16 v6, 0x12d

    .line 141
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v7

    const/4 v8, 0x0

    mul-long v9, v3, v0

    .line 140
    invoke-static/range {v5 .. v10}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;J)V

    goto :goto_49

    :cond_44
    const-string p2, "don\'t report screen_on event."

    .line 143
    invoke-static {v2, p2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_49
    :goto_49
    const-string p2, "android.intent.action.SCREEN_OFF"

    .line 146
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_83

    const-string p2, "recv intent : ACTION_SCREEN_OFF"

    .line 147
    invoke-static {v2, p2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    invoke-static {}, Lcom/umeng/ccg/d;->c()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/umeng/ccg/d$c;->b(Ljava/util/ArrayList;)Z

    move-result p2

    if-eqz p2, :cond_7e

    const-string p2, "report screen_off event."

    .line 150
    invoke-static {v2, p2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    invoke-static {}, Lcom/umeng/ccg/d;->c()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/umeng/ccg/d$c;->a(Ljava/util/ArrayList;)J

    move-result-wide v3

    .line 152
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v5

    const/16 v6, 0x12e

    .line 153
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v7

    const/4 v8, 0x0

    mul-long v9, v3, v0

    .line 152
    invoke-static/range {v5 .. v10}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;J)V

    goto :goto_83

    :cond_7e
    const-string p2, "don\'t report screen_off event."

    .line 155
    invoke-static {v2, p2}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_83
    :goto_83
    const-string p2, "android.intent.action.USER_PRESENT"

    .line 158
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_bd

    const-string p1, "recv intent : ACTION_USER_PRESENT"

    .line 159
    invoke-static {v2, p1}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-static {}, Lcom/umeng/ccg/d;->d()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/umeng/ccg/d$c;->b(Ljava/util/ArrayList;)Z

    move-result p1

    if-eqz p1, :cond_b8

    const-string p1, "report screen_unlock event."

    .line 162
    invoke-static {v2, p1}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    invoke-static {}, Lcom/umeng/ccg/d;->d()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/umeng/ccg/d$c;->a(Ljava/util/ArrayList;)J

    move-result-wide p1

    .line 164
    invoke-static {}, Lcom/umeng/commonsdk/service/UMGlobalContext;->getAppContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, 0x12f

    .line 165
    invoke-static {}, Lcom/umeng/ccg/d;->a()Lcom/umeng/ccg/d;

    move-result-object v4

    const/4 v5, 0x0

    mul-long v6, p1, v0

    .line 164
    invoke-static/range {v2 .. v7}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;J)V

    goto :goto_bd

    :cond_b8
    const-string p1, "don\'t report screen_unlock event."

    .line 167
    invoke-static {v2, p1}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_bd
    .catchall {:try_start_17 .. :try_end_bd} :catchall_bd

    :catchall_bd
    :cond_bd
    :goto_bd
    return-void
.end method
