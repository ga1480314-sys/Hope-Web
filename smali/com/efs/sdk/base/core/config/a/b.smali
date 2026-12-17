###### Class com.efs.sdk.base.core.config.a.b (com.efs.sdk.base.core.config.a.b)
.class public final Lcom/efs/sdk/base/core/config/a/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:J

.field public e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field public f:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private g:Ljava/lang/Boolean;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 77
    iput v0, p0, Lcom/efs/sdk/base/core/config/a/b;->a:I

    const-string v0, "https://"

    .line 82
    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/b;->b:Ljava/lang/String;

    const-string v0, "errnewlog.umeng.com"

    .line 87
    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/b;->c:Ljava/lang/String;

    const-wide/16 v0, 0x1e0

    .line 92
    iput-wide v0, p0, Lcom/efs/sdk/base/core/config/a/b;->d:J

    const/4 v0, 0x0

    .line 94
    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/b;->g:Ljava/lang/Boolean;

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/b;->e:Ljava/util/Map;

    .line 105
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/b;->f:Ljava/util/Map;

    return-void
.end method

.method static a()Lcom/efs/sdk/base/core/config/a/b;
    .registers 2

    .line 275
    new-instance v0, Lcom/efs/sdk/base/core/config/a/b;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/config/a/b;-><init>()V

    .line 276
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v1

    invoke-virtual {v1}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->isIntl()Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "errnewlogos.umeng.com"

    .line 5226
    iput-object v1, v0, Lcom/efs/sdk/base/core/config/a/b;->c:Ljava/lang/String;

    goto :goto_18

    :cond_14
    const-string v1, "errnewlog.umeng.com"

    .line 5230
    iput-object v1, v0, Lcom/efs/sdk/base/core/config/a/b;->c:Ljava/lang/String;

    :goto_18
    return-object v0
.end method


# virtual methods
.method final a(Ljava/util/Map;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "updateInteval"

    const-string v1, "gate_way"

    .line 1240
    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 1241
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1243
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_19

    .line 1244
    iput-object v1, p0, Lcom/efs/sdk/base/core/config/a/b;->c:Ljava/lang/String;

    :cond_19
    const-string v1, "gate_way_https"

    .line 1249
    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 1250
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1252
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3a

    .line 1253
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_36

    const-string v1, "https://"

    goto :goto_38

    :cond_36
    const-string v1, "http://"

    .line 2235
    :goto_38
    iput-object v1, p0, Lcom/efs/sdk/base/core/config/a/b;->b:Ljava/lang/String;

    .line 1260
    :cond_3a
    :try_start_3a
    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_57

    .line 1261
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1262
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_57

    .line 1263
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 3115
    iput-wide v0, p0, Lcom/efs/sdk/base/core/config/a/b;->d:J
    :try_end_52
    .catchall {:try_start_3a .. :try_end_52} :catchall_53

    goto :goto_57

    :catchall_53
    move-exception v0

    .line 1268
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3189
    :cond_57
    :goto_57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 3191
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_64
    :goto_64
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 3192
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "data_sampling_rate_"

    .line 3196
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "file_sampling_rate_"

    if-nez v5, :cond_86

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_64

    :cond_86
    const-string v5, ""

    .line 3197
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 3198
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 3202
    :try_start_96
    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4
    :try_end_9a
    .catchall {:try_start_96 .. :try_end_9a} :catchall_9b

    goto :goto_9d

    :catchall_9b
    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    .line 3205
    :goto_9d
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_64

    .line 4185
    :cond_a5
    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/b;->e:Ljava/util/Map;

    .line 5177
    iput-object p1, p0, Lcom/efs/sdk/base/core/config/a/b;->f:Ljava/util/Map;

    return-void
.end method
