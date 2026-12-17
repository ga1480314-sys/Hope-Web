###### Class com.umeng.pagesdk.c (com.umeng.pagesdk.c)
.class public final Lcom/umeng/pagesdk/c;
.super Ljava/lang/Object;


# instance fields
.field a:F

.field b:J

.field c:I

.field d:I

.field e:I

.field f:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field g:Z

.field h:J

.field i:J

.field j:Ljava/lang/String;

.field private k:Landroid/content/Context;

.field private l:Landroid/view/Choreographer$FrameCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x447a0000    # 1000.0f

    iput v0, p0, Lcom/umeng/pagesdk/c;->a:F

    const/4 v1, 0x6

    iput v1, p0, Lcom/umeng/pagesdk/c;->e:I

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/umeng/pagesdk/c;->f:Ljava/util/Map;

    const-wide/32 v2, 0x493e0

    iput-wide v2, p0, Lcom/umeng/pagesdk/c;->i:J

    new-instance v4, Lcom/umeng/pagesdk/c$1;

    invoke-direct {v4, p0}, Lcom/umeng/pagesdk/c$1;-><init>(Lcom/umeng/pagesdk/c;)V

    iput-object v4, p0, Lcom/umeng/pagesdk/c;->l:Landroid/view/Choreographer$FrameCallback;

    iput-object p1, p0, Lcom/umeng/pagesdk/c;->k:Landroid/content/Context;

    if-eqz p1, :cond_74

    const-string v4, "efs_page"

    const/4 v5, 0x0

    invoke-virtual {p1, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    if-eqz p1, :cond_74

    const-string v4, "apm_pageperf_collect_interval"

    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/umeng/pagesdk/c;->a:F

    const-string v0, "apm_pageperf_collect_interval_together"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/umeng/pagesdk/c;->e:I

    const-string v0, "apm_pageperf_collect_max_period_sec"

    invoke-interface {p1, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/umeng/pagesdk/c;->i:J

    sget-boolean p1, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz p1, :cond_74

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "init fps. diff is "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/umeng/pagesdk/c;->a:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", count diff is "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/umeng/pagesdk/c;->e:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", dlealt time is "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/umeng/pagesdk/c;->i:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PageManger-PageFPSImpl"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_74
    return-void
.end method

.method static synthetic a(Lcom/umeng/pagesdk/c;)V
    .registers 1

    invoke-direct {p0}, Lcom/umeng/pagesdk/c;->c()V

    return-void
.end method

.method private c()V
    .registers 12

    iget-object v0, p0, Lcom/umeng/pagesdk/c;->f:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    if-eqz v0, :cond_c8

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_e
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    if-eqz v3, :cond_e

    if-nez v1, :cond_23

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    :cond_23
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :try_start_28
    invoke-static {}, Lcom/umeng/pagesdk/PageManger;->getRefreshRate()F

    move-result v5

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-lez v5, :cond_7a

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    invoke-static {}, Lcom/umeng/pagesdk/PageManger;->getRefreshRate()F

    move-result v7

    float-to-double v7, v7

    const-wide v9, 0x3ff199999999999aL    # 1.1

    mul-double/2addr v7, v9

    cmpg-double v5, v5, v7

    if-gez v5, :cond_7a

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5
    :try_end_6e
    .catch Lorg/json/JSONException; {:try_start_28 .. :try_end_6e} :catch_76

    const-wide/high16 v7, 0x4044000000000000L    # 40.0

    cmpg-double v3, v5, v7

    if-gez v3, :cond_7a

    const/4 v2, 0x1

    goto :goto_7a

    :catch_76
    move-exception v3

    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    :cond_7a
    :goto_7a
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_e

    :cond_7e
    if-eqz v1, :cond_c8

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_85
    const-string v3, "pN"

    iget-object v4, p0, Lcom/umeng/pagesdk/c;->j:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "pF"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v2, :cond_ae

    iget-object v1, p0, Lcom/umeng/pagesdk/c;->k:Landroid/content/Context;

    invoke-static {v1}, Lcom/umeng/pagesdk/b;->a(Landroid/content/Context;)Lcom/umeng/pagesdk/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/pagesdk/b;->a()Lcom/umeng/pagesdk/a;

    move-result-object v1

    if-eqz v1, :cond_ae

    const-string/jumbo v2, "te"

    iget v3, v1, Lcom/umeng/pagesdk/a;->c:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "le"

    iget v1, v1, Lcom/umeng/pagesdk/a;->a:I

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_ae
    new-instance v1, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;

    const-string v2, "fpsperf"

    invoke-direct {v1, v2}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;-><init>(Ljava/lang/String;)V

    const-string v2, "fps"

    invoke-virtual {v1, v2, v0}, Lcom/efs/sdk/base/protocol/record/EfsJSONLog;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/umeng/pagesdk/PageManger;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object v0

    if-eqz v0, :cond_c3

    invoke-virtual {v0, v1}, Lcom/efs/sdk/base/EfsReporter;->send(Lcom/efs/sdk/base/protocol/ILogProtocol;)V
    :try_end_c3
    .catch Lorg/json/JSONException; {:try_start_85 .. :try_end_c3} :catch_c4

    :cond_c3
    return-void

    :catch_c4
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_c8
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    iget-boolean v0, p0, Lcom/umeng/pagesdk/c;->g:Z

    const-string v1, "PageManger-PageFPSImpl"

    if-eqz v0, :cond_11

    sget-boolean v0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz v0, :cond_10

    const-string/jumbo v0, "state is start!"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    return-void

    :cond_11
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/umeng/pagesdk/c;->g:Z

    sget-boolean v0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz v0, :cond_2d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "start, page is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/umeng/pagesdk/c;->j:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2d
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/pagesdk/c;->l:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/pagesdk/c;->l:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method public final b()V
    .registers 4

    sget-boolean v0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz v0, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "stop, page is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/umeng/pagesdk/c;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PageManger-PageFPSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    invoke-direct {p0}, Lcom/umeng/pagesdk/c;->c()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/umeng/pagesdk/c;->g:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/umeng/pagesdk/c;->h:J

    iput-wide v1, p0, Lcom/umeng/pagesdk/c;->b:J

    iput v0, p0, Lcom/umeng/pagesdk/c;->c:I

    iget-object v1, p0, Lcom/umeng/pagesdk/c;->f:Ljava/util/Map;

    if-eqz v1, :cond_30

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    :cond_30
    iput v0, p0, Lcom/umeng/pagesdk/c;->d:I

    return-void
.end method

###### Class com.umeng.pagesdk.c.AnonymousClass1 (com.umeng.pagesdk.c$1)
.class final Lcom/umeng/pagesdk/c$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/pagesdk/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/pagesdk/c;


# direct methods
.method constructor <init>(Lcom/umeng/pagesdk/c;)V
    .registers 2

    iput-object p1, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final doFrame(J)V
    .registers 9

    sget-boolean v0, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    iget-object v0, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget-boolean v0, v0, Lcom/umeng/pagesdk/c;->g:Z

    if-eqz v0, :cond_eb

    iget-object v0, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget-wide v0, v0, Lcom/umeng/pagesdk/c;->h:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, v0, Lcom/umeng/pagesdk/c;->h:J

    :cond_1a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v4, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget-wide v4, v4, Lcom/umeng/pagesdk/c;->h:J

    sub-long/2addr v0, v4

    iget-object v4, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget-wide v4, v4, Lcom/umeng/pagesdk/c;->i:J

    cmp-long v0, v0, v4

    if-lez v0, :cond_31

    iget-object p1, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    invoke-virtual {p1}, Lcom/umeng/pagesdk/c;->b()V

    return-void

    :cond_31
    iget-object v0, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget-wide v0, v0, Lcom/umeng/pagesdk/c;->b:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_3d

    iget-object v0, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iput-wide p1, v0, Lcom/umeng/pagesdk/c;->b:J

    :cond_3d
    iget-object v0, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget-wide v0, v0, Lcom/umeng/pagesdk/c;->b:J

    sub-long/2addr p1, v0

    long-to-float p1, p1

    const p2, 0x49742400    # 1000000.0f

    div-float/2addr p1, p2

    iget-object p2, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget p2, p2, Lcom/umeng/pagesdk/c;->a:F

    cmpl-float p2, p1, p2

    if-lez p2, :cond_dc

    iget-object p2, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget p2, p2, Lcom/umeng/pagesdk/c;->c:I

    int-to-long v0, p2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v0, v4

    long-to-double v0, v0

    float-to-double p1, p1

    div-double/2addr v0, p1

    iget-object p1, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    const/4 p2, 0x0

    iput p2, p1, Lcom/umeng/pagesdk/c;->c:I

    iget-object p1, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iput-wide v2, p1, Lcom/umeng/pagesdk/c;->b:J

    sget-boolean p1, Lcom/umeng/pagesdk/PageManger;->isDebug:Z

    if-eqz p1, :cond_9b

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "doFrame: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ", map size is "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget-object v2, v2, Lcom/umeng/pagesdk/c;->f:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ", page is "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget-object v2, v2, Lcom/umeng/pagesdk/c;->j:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "PageManger-PageFPSImpl"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9b
    iget-object p1, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget-object p1, p1, Lcom/umeng/pagesdk/c;->f:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-interface {p1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget v0, p1, Lcom/umeng/pagesdk/c;->d:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/umeng/pagesdk/c;->d:I

    iget-object p1, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget p1, p1, Lcom/umeng/pagesdk/c;->d:I

    iget-object v0, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget v0, v0, Lcom/umeng/pagesdk/c;->e:I

    if-lt p1, v0, :cond_e4

    iget-object p1, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    invoke-static {p1}, Lcom/umeng/pagesdk/c;->a(Lcom/umeng/pagesdk/c;)V

    iget-object p1, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iput p2, p1, Lcom/umeng/pagesdk/c;->d:I

    iget-object p2, p1, Lcom/umeng/pagesdk/c;->f:Ljava/util/Map;

    if-eqz p2, :cond_e4

    iget-object p1, p1, Lcom/umeng/pagesdk/c;->f:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    goto :goto_e4

    :cond_dc
    iget-object p1, p0, Lcom/umeng/pagesdk/c$1;->a:Lcom/umeng/pagesdk/c;

    iget p2, p1, Lcom/umeng/pagesdk/c;->c:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lcom/umeng/pagesdk/c;->c:I

    :cond_e4
    :goto_e4
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_eb
    return-void
.end method
