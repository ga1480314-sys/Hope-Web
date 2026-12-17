###### Class com.umeng.analytics.pro.l (com.umeng.analytics.pro.l)
.class public Lcom/umeng/analytics/pro/l;
.super Ljava/lang/Object;
.source "AutoViewPageTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/analytics/pro/l$a;
    }
.end annotation


# static fields
.field public static a:Ljava/lang/String;

.field static d:Ljava/lang/String;

.field static e:I

.field private static i:Lorg/json/JSONArray;

.field private static j:Ljava/lang/Object;

.field private static k:Landroid/app/Application;

.field private static o:Z

.field private static p:Ljava/lang/Object;

.field private static q:Lcom/umeng/analytics/pro/bm;


# instance fields
.field b:Z

.field c:Z

.field f:Lcom/umeng/analytics/vshelper/a;

.field g:Landroid/app/Application$ActivityLifecycleCallbacks;

.field private final h:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private l:Z

.field private m:I

.field private n:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 62
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    sput-object v0, Lcom/umeng/analytics/pro/l;->i:Lorg/json/JSONArray;

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/umeng/analytics/pro/l;->j:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 65
    sput-object v0, Lcom/umeng/analytics/pro/l;->k:Landroid/app/Application;

    .line 87
    sput-object v0, Lcom/umeng/analytics/pro/l;->d:Ljava/lang/String;

    const/4 v0, -0x1

    .line 88
    sput v0, Lcom/umeng/analytics/pro/l;->e:I

    const/4 v0, 0x1

    .line 90
    sput-boolean v0, Lcom/umeng/analytics/pro/l;->o:Z

    .line 91
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/umeng/analytics/pro/l;->p:Ljava/lang/Object;

    .line 92
    new-instance v0, Lcom/umeng/analytics/vshelper/b;

    invoke-direct {v0}, Lcom/umeng/analytics/vshelper/b;-><init>()V

    sput-object v0, Lcom/umeng/analytics/pro/l;->q:Lcom/umeng/analytics/pro/bm;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/umeng/analytics/pro/l;->h:Ljava/util/Map;

    const/4 v0, 0x0

    .line 71
    iput-boolean v0, p0, Lcom/umeng/analytics/pro/l;->l:Z

    .line 80
    iput-boolean v0, p0, Lcom/umeng/analytics/pro/l;->b:Z

    .line 83
    iput-boolean v0, p0, Lcom/umeng/analytics/pro/l;->c:Z

    .line 85
    iput v0, p0, Lcom/umeng/analytics/pro/l;->m:I

    .line 86
    iput v0, p0, Lcom/umeng/analytics/pro/l;->n:I

    .line 114
    invoke-static {}, Lcom/umeng/analytics/vshelper/PageNameMonitor;->getInstance()Lcom/umeng/analytics/vshelper/PageNameMonitor;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/analytics/pro/l;->f:Lcom/umeng/analytics/vshelper/a;

    .line 265
    new-instance v0, Lcom/umeng/analytics/pro/l$1;

    invoke-direct {v0, p0}, Lcom/umeng/analytics/pro/l$1;-><init>(Lcom/umeng/analytics/pro/l;)V

    iput-object v0, p0, Lcom/umeng/analytics/pro/l;->g:Landroid/app/Application$ActivityLifecycleCallbacks;

    .line 137
    monitor-enter p0

    .line 138
    :try_start_23
    sget-object v0, Lcom/umeng/analytics/pro/l;->k:Landroid/app/Application;

    if-eqz v0, :cond_2a

    .line 139
    invoke-direct {p0}, Lcom/umeng/analytics/pro/l;->g()V

    .line 143
    :cond_2a
    monitor-exit p0

    return-void

    :catchall_2c
    move-exception v0

    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_23 .. :try_end_2e} :catchall_2c

    throw v0
.end method

.method synthetic constructor <init>(Lcom/umeng/analytics/pro/l$1;)V
    .registers 2

    .line 59
    invoke-direct {p0}, Lcom/umeng/analytics/pro/l;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/umeng/analytics/pro/l;)I
    .registers 3

    .line 59
    iget v0, p0, Lcom/umeng/analytics/pro/l;->n:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/umeng/analytics/pro/l;->n:I

    return v0
.end method

.method public static declared-synchronized a(Landroid/content/Context;)Lcom/umeng/analytics/pro/l;
    .registers 3

    const-class v0, Lcom/umeng/analytics/pro/l;

    monitor-enter v0

    .line 101
    :try_start_3
    sget-object v1, Lcom/umeng/analytics/pro/l;->k:Landroid/app/Application;

    if-nez v1, :cond_1e

    if-eqz p0, :cond_1e

    .line 103
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_16

    .line 104
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p0

    sput-object p0, Lcom/umeng/analytics/pro/l;->k:Landroid/app/Application;

    goto :goto_1e

    .line 105
    :cond_16
    instance-of v1, p0, Landroid/app/Application;

    if-eqz v1, :cond_1e

    .line 106
    check-cast p0, Landroid/app/Application;

    sput-object p0, Lcom/umeng/analytics/pro/l;->k:Landroid/app/Application;

    .line 110
    :cond_1e
    :goto_1e
    invoke-static {}, Lcom/umeng/analytics/pro/l$a;->a()Lcom/umeng/analytics/pro/l;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_24

    monitor-exit v0

    return-object p0

    :catchall_24
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private a(Landroid/app/Activity;)V
    .registers 4

    .line 227
    sget-object v0, Lcom/umeng/commonsdk/UMConfigure;->AUTO_ACTIVITY_PAGE_COLLECTION:Lcom/umeng/analytics/MobclickAgent$PageMode;

    sget-object v1, Lcom/umeng/analytics/MobclickAgent$PageMode;->AUTO:Lcom/umeng/analytics/MobclickAgent$PageMode;

    if-eq v0, v1, :cond_1b

    .line 229
    sget-object p1, Lcom/umeng/commonsdk/UMConfigure;->AUTO_ACTIVITY_PAGE_COLLECTION:Lcom/umeng/analytics/MobclickAgent$PageMode;

    sget-object v0, Lcom/umeng/analytics/MobclickAgent$PageMode;->MANUAL:Lcom/umeng/analytics/MobclickAgent$PageMode;

    if-ne p1, v0, :cond_7f

    .line 230
    sget-object p1, Lcom/umeng/analytics/pro/l;->p:Ljava/lang/Object;

    monitor-enter p1

    .line 231
    :try_start_f
    invoke-static {}, Lcom/umeng/analytics/b;->a()Lcom/umeng/analytics/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/analytics/b;->h()V

    .line 232
    monitor-exit p1

    goto :goto_7f

    :catchall_18
    move-exception v0

    monitor-exit p1
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_18

    throw v0

    :cond_1b
    if-eqz p1, :cond_7f

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 237
    iget-object v1, p0, Lcom/umeng/analytics/pro/l;->f:Lcom/umeng/analytics/vshelper/a;

    invoke-interface {v1, v0}, Lcom/umeng/analytics/vshelper/a;->activityResume(Ljava/lang/String;)V

    .line 238
    iget-boolean v1, p0, Lcom/umeng/analytics/pro/l;->b:Z

    if-eqz v1, :cond_6d

    const/4 v1, 0x0

    .line 239
    iput-boolean v1, p0, Lcom/umeng/analytics/pro/l;->b:Z

    .line 240
    sget-object v1, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6a

    .line 241
    sget-object v1, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7f

    .line 242
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/l;->b(Landroid/app/Activity;)V

    .line 243
    sget-object p1, Lcom/umeng/analytics/pro/l;->p:Ljava/lang/Object;

    monitor-enter p1

    .line 244
    :try_start_5e
    invoke-static {}, Lcom/umeng/analytics/b;->a()Lcom/umeng/analytics/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/analytics/b;->h()V

    .line 245
    monitor-exit p1

    goto :goto_7f

    :catchall_67
    move-exception v0

    monitor-exit p1
    :try_end_69
    .catchall {:try_start_5e .. :try_end_69} :catchall_67

    throw v0

    .line 248
    :cond_6a
    sput-object v0, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    goto :goto_7f

    .line 252
    :cond_6d
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/l;->b(Landroid/app/Activity;)V

    .line 253
    sget-object p1, Lcom/umeng/analytics/pro/l;->p:Ljava/lang/Object;

    monitor-enter p1

    .line 254
    :try_start_73
    invoke-static {}, Lcom/umeng/analytics/b;->a()Lcom/umeng/analytics/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/analytics/b;->h()V

    .line 255
    monitor-exit p1

    goto :goto_7f

    :catchall_7c
    move-exception v0

    monitor-exit p1
    :try_end_7e
    .catchall {:try_start_73 .. :try_end_7e} :catchall_7c

    throw v0

    :cond_7f
    :goto_7f
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 182
    sget v0, Lcom/umeng/analytics/pro/l;->e:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_51

    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 183
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "pairUUID"

    .line 184
    sget-object v2, Lcom/umeng/analytics/pro/l;->d:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reason"

    .line 185
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    sget-object p1, Lcom/umeng/analytics/pro/l;->d:Ljava/lang/String;

    if-eqz p1, :cond_23

    const/4 p1, 0x0

    .line 187
    sput-object p1, Lcom/umeng/analytics/pro/l;->d:Ljava/lang/String;

    :cond_23
    if-eqz p0, :cond_51

    .line 191
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "pid"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "isMainProcess"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "Context"

    .line 193
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    invoke-static {}, Lcom/umeng/analytics/b;->a()Lcom/umeng/analytics/b;

    move-result-object p1

    const-string v1, "$$_onUMengEnterBackground"

    invoke-virtual {p1, p0, v1, v0}, Lcom/umeng/analytics/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V

    :cond_51
    return-void
.end method

.method static synthetic a(Lcom/umeng/analytics/pro/l;Landroid/app/Activity;)V
    .registers 2

    .line 59
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/l;->a(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic a(Z)Z
    .registers 1

    .line 59
    sput-boolean p0, Lcom/umeng/analytics/pro/l;->o:Z

    return p0
.end method

.method static synthetic b(Lcom/umeng/analytics/pro/l;)I
    .registers 3

    .line 59
    iget v0, p0, Lcom/umeng/analytics/pro/l;->m:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/umeng/analytics/pro/l;->m:I

    return v0
.end method

.method private b(Landroid/app/Activity;)V
    .registers 6

    .line 490
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    .line 492
    iget-object p1, p0, Lcom/umeng/analytics/pro/l;->h:Ljava/util/Map;

    monitor-enter p1

    .line 493
    :try_start_24
    iget-object v0, p0, Lcom/umeng/analytics/pro/l;->h:Ljava/util/Map;

    sget-object v1, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 494
    monitor-exit p1

    return-void

    :catchall_35
    move-exception v0

    monitor-exit p1
    :try_end_37
    .catchall {:try_start_24 .. :try_end_37} :catchall_35

    throw v0
.end method

.method static synthetic b(Lcom/umeng/analytics/pro/l;Landroid/app/Activity;)V
    .registers 2

    .line 59
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/l;->c(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic c(Lcom/umeng/analytics/pro/l;)I
    .registers 1

    .line 59
    iget p0, p0, Lcom/umeng/analytics/pro/l;->m:I

    return p0
.end method

.method private c(Landroid/app/Activity;)V
    .registers 9

    .line 501
    :try_start_0
    iget-object v0, p0, Lcom/umeng/analytics/pro/l;->h:Ljava/util/Map;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_88

    .line 502
    :try_start_3
    sget-object v1, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    if-nez v1, :cond_2a

    if-eqz p1, :cond_2a

    .line 504
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    .line 507
    :cond_2a
    sget-object p1, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_57

    .line 508
    iget-object p1, p0, Lcom/umeng/analytics/pro/l;->h:Ljava/util/Map;

    sget-object v1, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_57

    .line 509
    iget-object p1, p0, Lcom/umeng/analytics/pro/l;->h:Ljava/util/Map;

    sget-object v1, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 510
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 511
    iget-object p1, p0, Lcom/umeng/analytics/pro/l;->h:Ljava/util/Map;

    sget-object v5, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    invoke-interface {p1, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5a

    :cond_57
    const-wide/16 v1, 0x0

    move-wide v3, v1

    .line 514
    :goto_5a
    monitor-exit v0
    :try_end_5b
    .catchall {:try_start_3 .. :try_end_5b} :catchall_85

    .line 516
    :try_start_5b
    sget-object p1, Lcom/umeng/analytics/pro/l;->j:Ljava/lang/Object;

    monitor-enter p1
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_88

    .line 518
    :try_start_5e
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "page_name"

    .line 520
    sget-object v6, Lcom/umeng/analytics/pro/l;->a:Ljava/lang/String;

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "duration"

    .line 521
    invoke-virtual {v0, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "page_start"

    .line 522
    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v1, "type"

    const/4 v2, 0x0

    .line 523
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 524
    sget-object v1, Lcom/umeng/analytics/pro/l;->i:Lorg/json/JSONArray;

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_80
    .catchall {:try_start_5e .. :try_end_80} :catchall_80

    .line 527
    :catchall_80
    :try_start_80
    monitor-exit p1

    goto :goto_88

    :catchall_82
    move-exception v0

    monitor-exit p1
    :try_end_84
    .catchall {:try_start_80 .. :try_end_84} :catchall_82

    :try_start_84
    throw v0
    :try_end_85
    .catchall {:try_start_84 .. :try_end_85} :catchall_88

    :catchall_85
    move-exception p1

    .line 514
    :try_start_86
    monitor-exit v0
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_85

    :try_start_87
    throw p1
    :try_end_88
    .catchall {:try_start_87 .. :try_end_88} :catchall_88

    :catchall_88
    :goto_88
    return-void
.end method

.method public static c(Landroid/content/Context;)V
    .registers 5

    if-eqz p0, :cond_3d

    .line 206
    :try_start_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 207
    sget-object v1, Lcom/umeng/analytics/pro/l;->j:Ljava/lang/Object;

    monitor-enter v1
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_3d

    .line 209
    :try_start_a
    sget-object v2, Lcom/umeng/analytics/pro/l;->i:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    .line 210
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    sput-object v3, Lcom/umeng/analytics/pro/l;->i:Lorg/json/JSONArray;

    .line 211
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_a .. :try_end_18} :catchall_3a

    .line 213
    :try_start_18
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3d

    .line 214
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const-string v2, "__b"

    .line 215
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 216
    invoke-static {p0}, Lcom/umeng/analytics/pro/i;->a(Landroid/content/Context;)Lcom/umeng/analytics/pro/i;

    move-result-object p0

    .line 217
    invoke-static {}, Lcom/umeng/analytics/pro/u;->a()Lcom/umeng/analytics/pro/u;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/analytics/pro/u;->c()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/umeng/analytics/pro/i$a;->a:Lcom/umeng/analytics/pro/i$a;

    .line 216
    invoke-virtual {p0, v1, v0, v2}, Lcom/umeng/analytics/pro/i;->a(Ljava/lang/String;Lorg/json/JSONObject;Lcom/umeng/analytics/pro/i$a;)Z
    :try_end_39
    .catchall {:try_start_18 .. :try_end_39} :catchall_3d

    goto :goto_3d

    :catchall_3a
    move-exception p0

    .line 211
    :try_start_3b
    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_3a

    :try_start_3c
    throw p0
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3d

    :catchall_3d
    :cond_3d
    :goto_3d
    return-void
.end method

.method static synthetic d(Lcom/umeng/analytics/pro/l;)I
    .registers 1

    .line 59
    iget p0, p0, Lcom/umeng/analytics/pro/l;->n:I

    return p0
.end method

.method static synthetic d()Ljava/lang/Object;
    .registers 1

    .line 59
    sget-object v0, Lcom/umeng/analytics/pro/l;->p:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic e(Lcom/umeng/analytics/pro/l;)I
    .registers 3

    .line 59
    iget v0, p0, Lcom/umeng/analytics/pro/l;->n:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/umeng/analytics/pro/l;->n:I

    return v0
.end method

.method static synthetic e()Z
    .registers 1

    .line 59
    sget-boolean v0, Lcom/umeng/analytics/pro/l;->o:Z

    return v0
.end method

.method static synthetic f(Lcom/umeng/analytics/pro/l;)I
    .registers 3

    .line 59
    iget v0, p0, Lcom/umeng/analytics/pro/l;->m:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/umeng/analytics/pro/l;->m:I

    return v0
.end method

.method static synthetic f()Lcom/umeng/analytics/pro/bm;
    .registers 1

    .line 59
    sget-object v0, Lcom/umeng/analytics/pro/l;->q:Lcom/umeng/analytics/pro/bm;

    return-object v0
.end method

.method private g()V
    .registers 3

    .line 152
    iget-boolean v0, p0, Lcom/umeng/analytics/pro/l;->l:Z

    if-nez v0, :cond_12

    const/4 v0, 0x1

    .line 153
    iput-boolean v0, p0, Lcom/umeng/analytics/pro/l;->l:Z

    .line 154
    sget-object v0, Lcom/umeng/analytics/pro/l;->k:Landroid/app/Application;

    if-eqz v0, :cond_12

    .line 156
    sget-object v0, Lcom/umeng/analytics/pro/l;->k:Landroid/app/Application;

    iget-object v1, p0, Lcom/umeng/analytics/pro/l;->g:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_12
    return-void
.end method


# virtual methods
.method public a()Z
    .registers 2

    .line 73
    iget-boolean v0, p0, Lcom/umeng/analytics/pro/l;->l:Z

    return v0
.end method

.method public b()V
    .registers 3

    const/4 v0, 0x0

    .line 167
    iput-boolean v0, p0, Lcom/umeng/analytics/pro/l;->l:Z

    .line 168
    sget-object v0, Lcom/umeng/analytics/pro/l;->k:Landroid/app/Application;

    if-eqz v0, :cond_11

    .line 170
    sget-object v0, Lcom/umeng/analytics/pro/l;->k:Landroid/app/Application;

    iget-object v1, p0, Lcom/umeng/analytics/pro/l;->g:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {v0, v1}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    const/4 v0, 0x0

    .line 172
    sput-object v0, Lcom/umeng/analytics/pro/l;->k:Landroid/app/Application;

    :cond_11
    return-void
.end method

.method public b(Landroid/content/Context;)V
    .registers 6

    .line 118
    sget-object v0, Lcom/umeng/analytics/pro/l;->p:Ljava/lang/Object;

    monitor-enter v0

    .line 119
    :try_start_3
    sget-boolean v1, Lcom/umeng/analytics/pro/l;->o:Z

    if-eqz v1, :cond_35

    const/4 v1, 0x0

    .line 120
    sput-boolean v1, Lcom/umeng/analytics/pro/l;->o:Z

    .line 125
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_3e

    .line 126
    invoke-static {p1}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getGlobleActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    if-nez p1, :cond_19

    const-string p1, "MobclickRT"

    const-string v0, "--->>> init\u89e6\u53d1onResume: \u65e0\u524d\u53f0Activity\uff0c\u76f4\u63a5\u9000\u51fa\u3002"

    .line 128
    invoke-static {p1, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 131
    :cond_19
    invoke-virtual {p1}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobclickRT"

    .line 132
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "--->>> init\u89e6\u53d1onResume: \u8865\u6551\u6210\u529f\uff0c\u524d\u53f0Activity\u540d\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/umeng/commonsdk/debug/UMRTLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/l;->a(Landroid/app/Activity;)V

    return-void

    :cond_35
    :try_start_35
    const-string p1, "MobclickRT"

    const-string v1, "--->>> init\u89e6\u53d1onResume: firstResumeCall = false\uff0c\u76f4\u63a5\u8fd4\u56de\u3002"

    .line 122
    invoke-static {p1, v1}, Lcom/umeng/commonsdk/debug/UMRTLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    monitor-exit v0

    return-void

    :catchall_3e
    move-exception p1

    .line 125
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_35 .. :try_end_40} :catchall_3e

    throw p1
.end method

.method public c()V
    .registers 2

    const/4 v0, 0x0

    .line 177
    invoke-direct {p0, v0}, Lcom/umeng/analytics/pro/l;->c(Landroid/app/Activity;)V

    .line 178
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/l;->b()V

    return-void
.end method

###### Class com.umeng.analytics.pro.l.AnonymousClass1 (com.umeng.analytics.pro.l$1)
.class Lcom/umeng/analytics/pro/l$1;
.super Ljava/lang/Object;
.source "AutoViewPageTracker.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/analytics/pro/l;


# direct methods
.method constructor <init>(Lcom/umeng/analytics/pro/l;)V
    .registers 2

    .line 265
    iput-object p1, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 4

    .line 479
    invoke-static {}, Lcom/umeng/analytics/pro/l;->f()Lcom/umeng/analytics/pro/bm;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/umeng/analytics/pro/bm;->a(Landroid/app/Activity;Landroid/os/Bundle;)V

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 4

    const-string v0, "header_first_resume"

    .line 435
    invoke-static {v0}, Lcom/umeng/commonsdk/config/FieldManager;->allow(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "MobclickRT"

    const-string v1, "--->>> onActivityPaused: FirstResumeTrigger enabled."

    .line 436
    invoke-static {v0, v1}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    invoke-static {}, Lcom/umeng/analytics/pro/l;->d()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 438
    :try_start_14
    invoke-static {}, Lcom/umeng/analytics/pro/l;->e()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 439
    monitor-exit v0

    return-void

    .line 441
    :cond_1c
    monitor-exit v0

    goto :goto_28

    :catchall_1e
    move-exception p1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_14 .. :try_end_20} :catchall_1e

    throw p1

    :cond_21
    const-string v0, "MobclickRT"

    const-string v1, "--->>> onActivityPaused: FirstResumeTrigger disabled."

    .line 443
    invoke-static {v0, v1}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    :goto_28
    sget-object v0, Lcom/umeng/commonsdk/UMConfigure;->AUTO_ACTIVITY_PAGE_COLLECTION:Lcom/umeng/analytics/MobclickAgent$PageMode;

    sget-object v1, Lcom/umeng/analytics/MobclickAgent$PageMode;->AUTO:Lcom/umeng/analytics/MobclickAgent$PageMode;

    if-eq v0, v1, :cond_3c

    .line 446
    sget-object p1, Lcom/umeng/commonsdk/UMConfigure;->AUTO_ACTIVITY_PAGE_COLLECTION:Lcom/umeng/analytics/MobclickAgent$PageMode;

    sget-object v0, Lcom/umeng/analytics/MobclickAgent$PageMode;->MANUAL:Lcom/umeng/analytics/MobclickAgent$PageMode;

    if-ne p1, v0, :cond_3b

    .line 447
    invoke-static {}, Lcom/umeng/analytics/b;->a()Lcom/umeng/analytics/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/umeng/analytics/b;->i()V

    :cond_3b
    return-void

    .line 451
    :cond_3c
    iget-object v0, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-static {v0, p1}, Lcom/umeng/analytics/pro/l;->b(Lcom/umeng/analytics/pro/l;Landroid/app/Activity;)V

    .line 452
    invoke-static {}, Lcom/umeng/analytics/b;->a()Lcom/umeng/analytics/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/analytics/b;->i()V

    .line 453
    iget-object v0, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/umeng/analytics/pro/l;->b:Z

    .line 470
    invoke-static {}, Lcom/umeng/analytics/pro/l;->f()Lcom/umeng/analytics/pro/bm;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/umeng/analytics/pro/bm;->d(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 4

    const-string v0, "header_first_resume"

    .line 397
    invoke-static {v0}, Lcom/umeng/commonsdk/config/FieldManager;->allow(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    const-string v0, "MobclickRT"

    const-string v1, "--->>> onActivityResumed: FirstResumeTrigger enabled."

    .line 398
    invoke-static {v0, v1}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    invoke-static {}, Lcom/umeng/analytics/pro/l;->d()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 400
    :try_start_14
    invoke-static {}, Lcom/umeng/analytics/pro/l;->e()Z

    move-result v1

    if-eqz v1, :cond_1e

    const/4 v1, 0x0

    .line 401
    invoke-static {v1}, Lcom/umeng/analytics/pro/l;->a(Z)Z

    .line 403
    :cond_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_14 .. :try_end_1f} :catchall_25

    .line 404
    iget-object v0, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-static {v0, p1}, Lcom/umeng/analytics/pro/l;->a(Lcom/umeng/analytics/pro/l;Landroid/app/Activity;)V

    goto :goto_34

    :catchall_25
    move-exception p1

    .line 403
    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw p1

    :cond_28
    const-string v0, "MobclickRT"

    const-string v1, "--->>> onActivityResumed: FirstResumeTrigger disabled."

    .line 406
    invoke-static {v0, v1}, Lcom/umeng/commonsdk/debug/UMRTLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    iget-object v0, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-static {v0, p1}, Lcom/umeng/analytics/pro/l;->a(Lcom/umeng/analytics/pro/l;Landroid/app/Activity;)V

    .line 410
    :goto_34
    invoke-static {}, Lcom/umeng/analytics/pro/l;->f()Lcom/umeng/analytics/pro/bm;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/umeng/analytics/pro/bm;->c(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 8

    if-eqz p1, :cond_cb

    .line 339
    iget-object v0, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-static {v0}, Lcom/umeng/analytics/pro/l;->c(Lcom/umeng/analytics/pro/l;)I

    move-result v0

    if-gtz v0, :cond_b8

    .line 342
    sget-object v0, Lcom/umeng/analytics/pro/l;->d:Ljava/lang/String;

    if-nez v0, :cond_18

    .line 343
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/umeng/analytics/pro/l;->d:Ljava/lang/String;

    .line 345
    :cond_18
    sget v0, Lcom/umeng/analytics/pro/l;->e:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_23

    .line 346
    invoke-virtual {p1}, Landroid/app/Activity;->isTaskRoot()Z

    move-result v0

    sput v0, Lcom/umeng/analytics/pro/l;->e:I

    .line 348
    :cond_23
    sget v0, Lcom/umeng/analytics/pro/l;->e:I

    const-string v1, "activityName"

    const-string v2, "isMainProcess"

    const-string v3, "pid"

    if-nez v0, :cond_75

    invoke-static {p1}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_75

    .line 349
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 350
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    invoke-static {p1}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    invoke-static {}, Lcom/umeng/analytics/b;->a()Lcom/umeng/analytics/b;

    move-result-object v1

    if-eqz v1, :cond_60

    const-string v2, "$$_onUMengEnterForegroundInitError"

    .line 355
    invoke-virtual {v1, p1, v2, v0}, Lcom/umeng/analytics/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V

    :cond_60
    const/4 p1, -0x2

    .line 358
    sput p1, Lcom/umeng/analytics/pro/l;->e:I

    .line 359
    invoke-static {}, Lcom/umeng/commonsdk/UMConfigure;->isDebugLog()Z

    move-result p1

    if-eqz p1, :cond_b8

    const-string/jumbo p1, "\u8bf7\u5728Application.onCreate\u51fd\u6570\u4e2d\u4f7f\u7528UMConfigure.preInit\u51fd\u6570\u521d\u59cb\u5316\u53cb\u76dfsdk"

    .line 360
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    invoke-static {v0, p1}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(I[Ljava/lang/String;)V

    goto :goto_b8

    .line 362
    :cond_75
    sget v0, Lcom/umeng/analytics/pro/l;->e:I

    const/4 v4, 0x1

    if-eq v0, v4, :cond_80

    invoke-static {p1}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b8

    .line 363
    :cond_80
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v4, "pairUUID"

    .line 364
    sget-object v5, Lcom/umeng/analytics/pro/l;->d:Ljava/lang/String;

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    invoke-static {p1}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    invoke-static {}, Lcom/umeng/analytics/b;->a()Lcom/umeng/analytics/b;

    move-result-object v1

    if-eqz v1, :cond_b8

    .line 370
    invoke-static {}, Lcom/umeng/analytics/b;->a()Lcom/umeng/analytics/b;

    move-result-object v1

    const-string v2, "$$_onUMengEnterForeground"

    invoke-virtual {v1, p1, v2, v0}, Lcom/umeng/analytics/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V

    .line 378
    :cond_b8
    :goto_b8
    iget-object p1, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-static {p1}, Lcom/umeng/analytics/pro/l;->d(Lcom/umeng/analytics/pro/l;)I

    move-result p1

    if-gez p1, :cond_c6

    .line 379
    iget-object p1, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-static {p1}, Lcom/umeng/analytics/pro/l;->e(Lcom/umeng/analytics/pro/l;)I

    goto :goto_cb

    .line 381
    :cond_c6
    iget-object p1, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-static {p1}, Lcom/umeng/analytics/pro/l;->f(Lcom/umeng/analytics/pro/l;)I

    :cond_cb
    :goto_cb
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 5

    .line 270
    sget-object v0, Lcom/umeng/commonsdk/UMConfigure;->AUTO_ACTIVITY_PAGE_COLLECTION:Lcom/umeng/analytics/MobclickAgent$PageMode;

    sget-object v0, Lcom/umeng/analytics/MobclickAgent$PageMode;->AUTO:Lcom/umeng/analytics/MobclickAgent$PageMode;

    if-eqz p1, :cond_83

    .line 293
    invoke-virtual {p1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 294
    iget-object p1, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-static {p1}, Lcom/umeng/analytics/pro/l;->a(Lcom/umeng/analytics/pro/l;)I

    goto :goto_83

    .line 296
    :cond_12
    iget-object v0, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-static {v0}, Lcom/umeng/analytics/pro/l;->b(Lcom/umeng/analytics/pro/l;)I

    .line 298
    iget-object v0, p0, Lcom/umeng/analytics/pro/l$1;->a:Lcom/umeng/analytics/pro/l;

    invoke-static {v0}, Lcom/umeng/analytics/pro/l;->c(Lcom/umeng/analytics/pro/l;)I

    move-result v0

    if-gtz v0, :cond_83

    .line 300
    sget v0, Lcom/umeng/analytics/pro/l;->e:I

    if-nez v0, :cond_2a

    invoke-static {p1}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_83

    .line 302
    :cond_2a
    sget v0, Lcom/umeng/analytics/pro/l;->e:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_39

    sget v0, Lcom/umeng/analytics/pro/l;->e:I

    if-nez v0, :cond_83

    invoke-static {p1}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_83

    :cond_39
    if-eqz p1, :cond_83

    .line 304
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "pairUUID"

    .line 305
    sget-object v2, Lcom/umeng/analytics/pro/l;->d:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reason"

    const-string v2, "Normal"

    .line 306
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "pid"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    invoke-static {p1}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "isMainProcess"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "activityName"

    .line 310
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    invoke-static {}, Lcom/umeng/analytics/b;->a()Lcom/umeng/analytics/b;

    move-result-object v1

    if-eqz v1, :cond_7c

    const-string v2, "$$_onUMengEnterBackground"

    .line 313
    invoke-virtual {v1, p1, v2, v0}, Lcom/umeng/analytics/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V

    .line 316
    :cond_7c
    sget-object p1, Lcom/umeng/analytics/pro/l;->d:Ljava/lang/String;

    if-eqz p1, :cond_83

    const/4 p1, 0x0

    .line 317
    sput-object p1, Lcom/umeng/analytics/pro/l;->d:Ljava/lang/String;

    :cond_83
    :goto_83
    return-void
.end method

###### Class com.umeng.analytics.pro.l.a (com.umeng.analytics.pro.l$a)
.class Lcom/umeng/analytics/pro/l$a;
.super Ljava/lang/Object;
.source "AutoViewPageTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/umeng/analytics/pro/l;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 97
    new-instance v0, Lcom/umeng/analytics/pro/l;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/l;-><init>(Lcom/umeng/analytics/pro/l$1;)V

    sput-object v0, Lcom/umeng/analytics/pro/l$a;->a:Lcom/umeng/analytics/pro/l;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/umeng/analytics/pro/l;
    .registers 1

    .line 96
    sget-object v0, Lcom/umeng/analytics/pro/l$a;->a:Lcom/umeng/analytics/pro/l;

    return-object v0
.end method
