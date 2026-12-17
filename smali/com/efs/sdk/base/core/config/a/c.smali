###### Class com.efs.sdk.base.core.config.a.c (com.efs.sdk.base.core.config.a.c)
.class public final Lcom/efs/sdk/base/core/config/a/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/base/core/config/a/c$a;
    }
.end annotation


# static fields
.field public static final a:Ljava/util/Random;


# instance fields
.field public b:Lcom/efs/sdk/base/IConfigRefreshAction;

.field public c:Z

.field public d:Lcom/efs/sdk/base/core/config/a/b;

.field public e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/efs/sdk/base/observer/IConfigCallback;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private f:Landroid/os/Handler;

.field private g:Lcom/efs/sdk/base/core/config/a/e;

.field private h:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/efs/sdk/base/core/config/a/c;->a:Ljava/util/Random;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 79
    iput-boolean v0, p0, Lcom/efs/sdk/base/core/config/a/c;->c:Z

    .line 99
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->e:Ljava/util/Map;

    .line 102
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Lcom/efs/sdk/base/core/util/concurrent/a;->a:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->f:Landroid/os/Handler;

    .line 103
    new-instance v0, Lcom/efs/sdk/base/core/config/a/e;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/config/a/e;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->g:Lcom/efs/sdk/base/core/config/a/e;

    .line 104
    invoke-static {}, Lcom/efs/sdk/base/core/config/a/b;->a()Lcom/efs/sdk/base/core/config/a/b;

    move-result-object v0

    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 105
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v0

    iget-wide v0, v0, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->configRefreshDelayMills:J

    iput-wide v0, p0, Lcom/efs/sdk/base/core/config/a/c;->h:J

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 36
    invoke-direct {p0}, Lcom/efs/sdk/base/core/config/a/c;-><init>()V

    return-void
.end method

.method public static a()Lcom/efs/sdk/base/core/config/a/c;
    .registers 1

    .line 119
    invoke-static {}, Lcom/efs/sdk/base/core/config/a/c$a;->a()Lcom/efs/sdk/base/core/config/a/c;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/efs/sdk/base/core/config/a/c;)Ljava/util/Map;
    .registers 1

    .line 36
    iget-object p0, p0, Lcom/efs/sdk/base/core/config/a/c;->e:Ljava/util/Map;

    return-object p0
.end method

.method private a(Lcom/efs/sdk/base/core/config/a/b;)Z
    .registers 4

    .line 386
    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 8124
    iget v0, v0, Lcom/efs/sdk/base/core/config/a/b;->a:I

    .line 9124
    iget v1, p1, Lcom/efs/sdk/base/core/config/a/b;->a:I

    if-lt v0, v1, :cond_a

    const/4 p1, 0x1

    return p1

    .line 390
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "current config version ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 10124
    iget v1, v1, Lcom/efs/sdk/base/core/config/a/b;->a:I

    .line 390
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") is older than another ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 11124
    iget p1, p1, Lcom/efs/sdk/base/core/config/a/b;->a:I

    .line 391
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "efs.config"

    .line 392
    invoke-static {v0, p1}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method static synthetic b(Lcom/efs/sdk/base/core/config/a/c;)Lcom/efs/sdk/base/core/config/a/b;
    .registers 1

    .line 36
    iget-object p0, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    return-object p0
.end method

.method private e()V
    .registers 5

    .line 8056
    invoke-static {}, Lcom/efs/sdk/base/core/c/f$a;->a()Lcom/efs/sdk/base/core/c/f;

    move-result-object v0

    .line 283
    invoke-virtual {v0}, Lcom/efs/sdk/base/core/c/f;->a()Z

    move-result v0

    const-string v1, "efs.config"

    if-nez v0, :cond_12

    const-string v0, "has no permission to refresh config from remote"

    .line 284
    invoke-static {v1, v0}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 289
    :cond_12
    iget-boolean v0, p0, Lcom/efs/sdk/base/core/config/a/c;->c:Z

    if-nez v0, :cond_1c

    const-string v0, "disable refresh config from remote"

    .line 290
    invoke-static {v1, v0}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 294
    :cond_1c
    invoke-direct {p0}, Lcom/efs/sdk/base/core/config/a/c;->g()Lcom/efs/sdk/base/IConfigRefreshAction;

    move-result-object v0

    invoke-interface {v0}, Lcom/efs/sdk/base/IConfigRefreshAction;->refresh()Ljava/lang/String;

    move-result-object v0

    const-string v2, "from server. efs config is "

    .line 295
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_38

    return-void

    .line 302
    :cond_38
    invoke-virtual {p0, v0}, Lcom/efs/sdk/base/core/config/a/c;->a(Ljava/lang/String;)V

    return-void
.end method

.method private f()V
    .registers 5

    .line 331
    :try_start_0
    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->g:Lcom/efs/sdk/base/core/config/a/e;

    iget-object v1, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    invoke-virtual {v0, v1}, Lcom/efs/sdk/base/core/config/a/e;->a(Lcom/efs/sdk/base/core/config/a/b;)Z

    move-result v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    goto :goto_a

    :catchall_9
    const/4 v0, 0x0

    :goto_a
    if-nez v0, :cond_14

    .line 337
    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->f:Landroid/os/Handler;

    const/4 v1, 0x3

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_14
    return-void
.end method

.method private g()Lcom/efs/sdk/base/IConfigRefreshAction;
    .registers 2

    .line 361
    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->b:Lcom/efs/sdk/base/IConfigRefreshAction;

    if-nez v0, :cond_8

    invoke-static {}, Lcom/efs/sdk/base/core/config/a/a;->a()Lcom/efs/sdk/base/core/config/a/a;

    move-result-object v0

    :cond_8
    return-object v0
.end method

.method private h()Z
    .registers 7

    .line 371
    invoke-static {}, Lcom/efs/sdk/base/core/config/a/e;->b()V

    const-wide/16 v0, 0x0

    .line 377
    :try_start_5
    iget-object v2, p0, Lcom/efs/sdk/base/core/config/a/c;->g:Lcom/efs/sdk/base/core/config/a/e;

    .line 8103
    invoke-virtual {v2}, Lcom/efs/sdk/base/core/config/a/e;->c()V

    .line 8105
    iget-object v3, v2, Lcom/efs/sdk/base/core/config/a/e;->a:Landroid/content/SharedPreferences;

    if-nez v3, :cond_f

    goto :goto_17

    .line 8109
    :cond_f
    iget-object v2, v2, Lcom/efs/sdk/base/core/config/a/e;->a:Landroid/content/SharedPreferences;

    const-string v3, "last_refresh_time"

    invoke-interface {v2, v3, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_17

    .line 382
    :catchall_17
    :goto_17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 8111
    iget-wide v0, v0, Lcom/efs/sdk/base/core/config/a/b;->d:J

    const-wide/16 v4, 0x3c

    mul-long/2addr v0, v4

    const-wide/16 v4, 0x3e8

    mul-long/2addr v0, v4

    cmp-long v0, v2, v0

    if-ltz v0, :cond_2c

    const/4 v0, 0x1

    return v0

    :cond_2c
    const/4 v0, 0x0

    return v0
.end method

.method private i()V
    .registers 7

    .line 402
    :try_start_0
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->getCallback(I)Ljava/util/List;

    move-result-object v0

    .line 404
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/webkit/ValueCallback;

    .line 405
    new-instance v3, Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 11157
    iget-object v4, v4, Lcom/efs/sdk/base/core/config/a/b;->f:Ljava/util/Map;

    .line 405
    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v4, v1, v3}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 406
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v4

    .line 407
    new-instance v5, Landroid/util/Pair;

    invoke-direct {v5, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v2, v5}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 408
    invoke-virtual {v3}, Landroid/os/Message;->recycle()V

    .line 409
    invoke-virtual {v4}, Landroid/os/Message;->recycle()V

    goto :goto_d

    .line 413
    :cond_3e
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v0

    .line 414
    invoke-virtual {v0}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->getEfsReporterObservers()Ljava/util/List;

    move-result-object v0

    .line 416
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/efs/sdk/base/observer/IEfsReporterObserver;

    .line 417
    invoke-interface {v1}, Lcom/efs/sdk/base/observer/IEfsReporterObserver;->onConfigChange()V
    :try_end_59
    .catchall {:try_start_0 .. :try_end_59} :catchall_5b

    goto :goto_4a

    :cond_5a
    return-void

    :catchall_5b
    move-exception v0

    const-string v1, "efs.config"

    .line 420
    invoke-static {v1, v0}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public final a(Z)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_16

    .line 191
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "https://"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 1217
    iget-object v0, v0, Lcom/efs/sdk/base/core/config/a/b;->c:Ljava/lang/String;

    .line 191
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 194
    :cond_16
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 1221
    iget-object v0, v0, Lcom/efs/sdk/base/core/config/a/b;->b:Ljava/lang/String;

    .line 194
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 2217
    iget-object v0, v0, Lcom/efs/sdk/base/core/config/a/b;->c:Ljava/lang/String;

    .line 194
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a(I)V
    .registers 4

    .line 131
    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 1124
    iget v0, v0, Lcom/efs/sdk/base/core/config/a/b;->a:I

    if-gt p1, v0, :cond_21

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "current config version is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", no need to refresh"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "efs.config"

    invoke-static {v0, p1}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 136
    :cond_21
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 137
    iput p1, v0, Landroid/os/Message;->arg1:I

    const/4 p1, 0x1

    .line 138
    iput p1, v0, Landroid/os/Message;->what:I

    .line 139
    iget-object p1, p0, Lcom/efs/sdk/base/core/config/a/c;->f:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 5

    .line 306
    invoke-static {}, Lcom/efs/sdk/base/core/config/a/b;->a()Lcom/efs/sdk/base/core/config/a/b;

    move-result-object v0

    .line 307
    invoke-static {p1, v0}, Lcom/efs/sdk/base/core/config/a/d;->a(Ljava/lang/String;Lcom/efs/sdk/base/core/config/a/b;)Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 310
    invoke-direct {p0, v0}, Lcom/efs/sdk/base/core/config/a/c;->a(Lcom/efs/sdk/base/core/config/a/b;)Z

    move-result p1

    if-eqz p1, :cond_11

    return-void

    .line 313
    :cond_11
    iput-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 316
    invoke-direct {p0}, Lcom/efs/sdk/base/core/config/a/c;->f()V

    .line 318
    invoke-direct {p0}, Lcom/efs/sdk/base/core/config/a/c;->i()V

    .line 320
    invoke-virtual {p0}, Lcom/efs/sdk/base/core/config/a/c;->d()V

    return-void

    .line 323
    :cond_1d
    iget-object p1, p0, Lcom/efs/sdk/base/core/config/a/c;->f:Landroid/os/Handler;

    const/4 v0, 0x1

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public final b()V
    .registers 5

    .line 124
    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->f:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 127
    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->f:Landroid/os/Handler;

    const/4 v1, 0x2

    iget-wide v2, p0, Lcom/efs/sdk/base/core/config/a/c;->h:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public final c()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 173
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 1157
    iget-object v1, v1, Lcom/efs/sdk/base/core/config/a/b;->f:Ljava/util/Map;

    .line 173
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public final d()V
    .registers 3

    .line 425
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/efs/sdk/base/core/config/a/c$1;

    invoke-direct {v1, p0}, Lcom/efs/sdk/base/core/config/a/c$1;-><init>(Lcom/efs/sdk/base/core/config/a/c;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 11

    .line 203
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const-string v2, "efs.config"

    if-eqz v0, :cond_85

    if-eq v0, v1, :cond_3a

    const/4 p1, 0x2

    if-eq v0, p1, :cond_16

    const/4 p1, 0x3

    if-eq v0, p1, :cond_11

    goto/16 :goto_116

    .line 221
    :cond_11
    invoke-direct {p0}, Lcom/efs/sdk/base/core/config/a/c;->f()V

    goto/16 :goto_116

    .line 7056
    :cond_16
    :try_start_16
    invoke-static {}, Lcom/efs/sdk/base/core/c/f$a;->a()Lcom/efs/sdk/base/core/c/f;

    move-result-object p1

    .line 6344
    invoke-virtual {p1}, Lcom/efs/sdk/base/core/c/f;->a()Z

    move-result p1

    if-nez p1, :cond_22

    goto/16 :goto_116

    .line 6349
    :cond_22
    invoke-direct {p0}, Lcom/efs/sdk/base/core/config/a/c;->h()Z

    move-result p1

    if-nez p1, :cond_2f

    const-string p1, "No update is required, less than 8h since the last update"

    .line 6350
    invoke-static {v2, p1}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_116

    .line 6353
    :cond_2f
    invoke-direct {p0}, Lcom/efs/sdk/base/core/config/a/c;->e()V
    :try_end_32
    .catchall {:try_start_16 .. :try_end_32} :catchall_34

    goto/16 :goto_116

    :catchall_34
    move-exception p1

    .line 6355
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_116

    .line 4270
    :cond_3a
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 4272
    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 5124
    iget v0, v0, Lcom/efs/sdk/base/core/config/a/b;->a:I

    if-gt p1, v0, :cond_80

    .line 4273
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "current config version is "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", no need to refresh"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 4274
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "current config version("

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 6124
    iget v4, v4, Lcom/efs/sdk/base/core/config/a/b;->a:I

    .line 4274
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ") is "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_116

    .line 4278
    :cond_80
    invoke-direct {p0}, Lcom/efs/sdk/base/core/config/a/c;->e()V

    goto/16 :goto_116

    .line 2231
    :cond_85
    invoke-static {}, Lcom/efs/sdk/base/core/config/a/e;->a()Z

    move-result p1

    const-string v0, "delete old config is "

    .line 2232
    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_9f

    .line 2236
    iget-object p1, p0, Lcom/efs/sdk/base/core/config/a/c;->f:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto/16 :goto_116

    .line 2241
    :cond_9f
    iget-object p1, p0, Lcom/efs/sdk/base/core/config/a/c;->g:Lcom/efs/sdk/base/core/config/a/e;

    .line 3042
    invoke-virtual {p1}, Lcom/efs/sdk/base/core/config/a/e;->c()V

    .line 3044
    iget-object v0, p1, Lcom/efs/sdk/base/core/config/a/e;->a:Landroid/content/SharedPreferences;

    const/4 v3, -0x1

    if-nez v0, :cond_ab

    const/4 p1, 0x0

    goto :goto_ee

    .line 3048
    :cond_ab
    invoke-static {}, Lcom/efs/sdk/base/core/config/a/b;->a()Lcom/efs/sdk/base/core/config/a/b;

    move-result-object v0

    .line 3051
    iget-object v4, p1, Lcom/efs/sdk/base/core/config/a/e;->a:Landroid/content/SharedPreferences;

    const-string v5, "cver"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 3133
    iput v4, v0, Lcom/efs/sdk/base/core/config/a/b;->a:I

    .line 3055
    iget-object v4, p1, Lcom/efs/sdk/base/core/config/a/e;->a:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    .line 3056
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 3058
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_cc
    :goto_cc
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_ea

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 3059
    iget-object v7, p1, Lcom/efs/sdk/base/core/config/a/e;->a:Landroid/content/SharedPreferences;

    const-string v8, ""

    invoke-interface {v7, v6, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 3061
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_cc

    .line 3062
    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_cc

    .line 3065
    :cond_ea
    invoke-virtual {v0, v5}, Lcom/efs/sdk/base/core/config/a/b;->a(Ljava/util/Map;)V

    move-object p1, v0

    :goto_ee
    if-nez p1, :cond_f6

    const-string p1, "first load local config false."

    .line 2245
    invoke-static {v2, p1}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_116

    .line 2250
    :cond_f6
    invoke-direct {p0, p1}, Lcom/efs/sdk/base/core/config/a/c;->a(Lcom/efs/sdk/base/core/config/a/b;)Z

    move-result v0

    if-eqz v0, :cond_102

    const-string p1, "current config to same."

    .line 2251
    invoke-static {v2, p1}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_116

    .line 2255
    :cond_102
    iput-object p1, p0, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 4124
    iget p1, p1, Lcom/efs/sdk/base/core/config/a/b;->a:I

    if-eq v3, p1, :cond_111

    .line 2261
    invoke-direct {p0}, Lcom/efs/sdk/base/core/config/a/c;->i()V

    .line 2263
    invoke-virtual {p0}, Lcom/efs/sdk/base/core/config/a/c;->d()V

    const-string p1, "load config from storage and notify observer"

    goto :goto_113

    :cond_111
    const-string p1, "load config from storage"

    .line 2266
    :goto_113
    invoke-static {v2, p1}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_116
    return v1
.end method

###### Class com.efs.sdk.base.core.config.a.c.AnonymousClass1 (com.efs.sdk.base.core.config.a.c$1)
.class final Lcom/efs/sdk/base/core/config/a/c$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/efs/sdk/base/core/config/a/c;->d()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/efs/sdk/base/core/config/a/c;


# direct methods
.method constructor <init>(Lcom/efs/sdk/base/core/config/a/c;)V
    .registers 2

    .line 425
    iput-object p1, p0, Lcom/efs/sdk/base/core/config/a/c$1;->a:Lcom/efs/sdk/base/core/config/a/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    .line 429
    :try_start_0
    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c$1;->a:Lcom/efs/sdk/base/core/config/a/c;

    invoke-static {v0}, Lcom/efs/sdk/base/core/config/a/c;->a(Lcom/efs/sdk/base/core/config/a/c;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_82

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/efs/sdk/base/observer/IConfigCallback;

    .line 430
    iget-object v2, p0, Lcom/efs/sdk/base/core/config/a/c$1;->a:Lcom/efs/sdk/base/core/config/a/c;

    invoke-static {v2}, Lcom/efs/sdk/base/core/config/a/c;->a(Lcom/efs/sdk/base/core/config/a/c;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 432
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    if-eqz v2, :cond_7e

    .line 433
    array-length v4, v2

    if-eqz v4, :cond_7e

    .line 434
    array-length v4, v2

    const/4 v5, 0x0

    :goto_32
    if-ge v5, v4, :cond_7e

    aget-object v6, v2, v5

    .line 435
    iget-object v7, p0, Lcom/efs/sdk/base/core/config/a/c$1;->a:Lcom/efs/sdk/base/core/config/a/c;

    invoke-static {v7}, Lcom/efs/sdk/base/core/config/a/c;->b(Lcom/efs/sdk/base/core/config/a/c;)Lcom/efs/sdk/base/core/config/a/b;

    move-result-object v7

    .line 1157
    iget-object v7, v7, Lcom/efs/sdk/base/core/config/a/b;->f:Ljava/util/Map;

    .line 435
    invoke-interface {v7, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7b

    .line 436
    iget-object v7, p0, Lcom/efs/sdk/base/core/config/a/c$1;->a:Lcom/efs/sdk/base/core/config/a/c;

    invoke-virtual {v7}, Lcom/efs/sdk/base/core/config/a/c;->c()Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "efs.config"

    .line 437
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "--->>> configCallback key is "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " ## value is "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p0, Lcom/efs/sdk/base/core/config/a/c$1;->a:Lcom/efs/sdk/base/core/config/a/c;

    invoke-virtual {v9}, Lcom/efs/sdk/base/core/config/a/c;->c()Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7b
    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    .line 441
    :cond_7e
    invoke-interface {v1, v3}, Lcom/efs/sdk/base/observer/IConfigCallback;->onChange(Ljava/util/Map;)V

    goto :goto_e

    .line 443
    :cond_82
    iget-object v0, p0, Lcom/efs/sdk/base/core/config/a/c$1;->a:Lcom/efs/sdk/base/core/config/a/c;

    invoke-static {v0}, Lcom/efs/sdk/base/core/config/a/c;->a(Lcom/efs/sdk/base/core/config/a/c;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_8b
    .catchall {:try_start_0 .. :try_end_8b} :catchall_8b

    :catchall_8b
    return-void
.end method

###### Class com.efs.sdk.base.core.config.a.c.a (com.efs.sdk.base.core.config.a.c$a)
.class final Lcom/efs/sdk/base/core/config/a/c$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/base/core/config/a/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/efs/sdk/base/core/config/a/c;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 112
    new-instance v0, Lcom/efs/sdk/base/core/config/a/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/efs/sdk/base/core/config/a/c;-><init>(B)V

    sput-object v0, Lcom/efs/sdk/base/core/config/a/c$a;->a:Lcom/efs/sdk/base/core/config/a/c;

    return-void
.end method

.method static synthetic a()Lcom/efs/sdk/base/core/config/a/c;
    .registers 1

    .line 111
    sget-object v0, Lcom/efs/sdk/base/core/config/a/c$a;->a:Lcom/efs/sdk/base/core/config/a/c;

    return-object v0
.end method
