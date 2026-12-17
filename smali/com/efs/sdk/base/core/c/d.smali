###### Class com.efs.sdk.base.core.c.d (com.efs.sdk.base.core.c.d)
.class public final Lcom/efs/sdk/base/core/c/d;
.super Landroid/os/Handler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/base/core/c/d$a;
    }
.end annotation


# instance fields
.field public a:I

.field public b:Lcom/efs/sdk/base/core/c/c;

.field private c:Lcom/efs/sdk/base/core/c/c;

.field private d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/util/concurrent/atomic/AtomicInteger;

.field private f:Lcom/efs/sdk/base/core/b/f;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 62
    sget-object v0, Lcom/efs/sdk/base/core/util/concurrent/a;->a:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 v0, 0x5

    .line 46
    iput v0, p0, Lcom/efs/sdk/base/core/c/d;->a:I

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/c/d;->d:Ljava/util/List;

    .line 57
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/efs/sdk/base/core/c/d;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 63
    new-instance v0, Lcom/efs/sdk/base/core/c/a;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/c/a;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/c/d;->b:Lcom/efs/sdk/base/core/c/c;

    .line 64
    new-instance v0, Lcom/efs/sdk/base/core/f/e;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/f/e;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/c/d;->c:Lcom/efs/sdk/base/core/c/c;

    .line 65
    new-instance v0, Lcom/efs/sdk/base/core/b/h;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/b/h;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/c/d;->f:Lcom/efs/sdk/base/core/b/f;

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 36
    invoke-direct {p0}, Lcom/efs/sdk/base/core/c/d;-><init>()V

    return-void
.end method

.method public static a()Lcom/efs/sdk/base/core/c/d;
    .registers 1

    .line 79
    invoke-static {}, Lcom/efs/sdk/base/core/c/d$a;->a()Lcom/efs/sdk/base/core/c/d;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method final a(Ljava/lang/Object;I)V
    .registers 5

    .line 101
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x1

    .line 102
    iput v1, v0, Landroid/os/Message;->what:I

    .line 103
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 104
    iput p2, v0, Landroid/os/Message;->arg1:I

    .line 105
    invoke-virtual {p0, v0}, Lcom/efs/sdk/base/core/c/d;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)V
    .registers 14

    .line 84
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 1056
    invoke-static {}, Lcom/efs/sdk/base/core/c/f$a;->a()Lcom/efs/sdk/base/core/c/f;

    move-result-object v0

    .line 85
    invoke-virtual {v0}, Lcom/efs/sdk/base/core/c/f;->a()Z

    move-result v0

    if-eqz v0, :cond_1ce

    .line 86
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "efs.send_log"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_58

    if-eq v0, v2, :cond_19

    goto/16 :goto_1ce

    .line 8112
    :cond_19
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_26

    .line 8116
    iget-object v2, p0, Lcom/efs/sdk/base/core/c/d;->d:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 8119
    :cond_26
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-eqz p1, :cond_31

    .line 8123
    iget-object p1, p0, Lcom/efs/sdk/base/core/c/d;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p1

    goto :goto_32

    :cond_31
    move p1, v3

    .line 8127
    :goto_32
    iget-object v0, p0, Lcom/efs/sdk/base/core/c/d;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1ce

    const/4 v0, 0x5

    if-ge p1, v0, :cond_41

    .line 8129
    invoke-virtual {p0, v3}, Lcom/efs/sdk/base/core/c/d;->sendEmptyMessage(I)Z

    return-void

    .line 8133
    :cond_41
    iget-object p1, p0, Lcom/efs/sdk/base/core/c/d;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 8134
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object p1

    invoke-virtual {p1}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->getLogSendDelayMills()J

    move-result-wide v4

    invoke-virtual {p0, v3, v4, v5}, Lcom/efs/sdk/base/core/c/d;->sendEmptyMessageDelayed(IJ)Z

    const-string p1, "request error cnt gt 5, next request delay 10s"

    .line 8135
    invoke-static {v1, p1}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1ce

    .line 1168
    :cond_58
    invoke-static {}, Lcom/efs/sdk/base/core/config/GlobalInfoManager;->getInstance()Lcom/efs/sdk/base/core/config/GlobalInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/efs/sdk/base/core/config/GlobalInfoManager;->getNetStatus()Ljava/lang/String;

    move-result-object p1

    const-string v0, "denied"

    .line 1170
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b6

    const-string v0, "disconnected"

    .line 1171
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_72

    goto/16 :goto_1b6

    .line 1179
    :cond_72
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 2075
    :try_start_76
    invoke-static {}, Lcom/efs/sdk/base/core/b/a$b;->a()Lcom/efs/sdk/base/core/b/a;

    move-result-object v0

    .line 1182
    iget v1, p0, Lcom/efs/sdk/base/core/c/d;->a:I

    iget-object v4, p0, Lcom/efs/sdk/base/core/c/d;->f:Lcom/efs/sdk/base/core/b/f;

    .line 2162
    invoke-virtual {v0}, Lcom/efs/sdk/base/core/b/a;->a()V

    .line 3117
    invoke-virtual {v0}, Lcom/efs/sdk/base/core/b/a;->a()V

    .line 3120
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v5

    iget-object v5, v5, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->mAppContext:Landroid/content/Context;

    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v6

    invoke-virtual {v6}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->getAppid()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/efs/sdk/base/core/util/a;->f(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 3122
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_a1

    .line 3123
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    goto :goto_10f

    .line 3126
    :cond_a1
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/b;->d(Ljava/io/File;)Ljava/util/List;

    move-result-object v5

    .line 3129
    iget-boolean v6, v0, Lcom/efs/sdk/base/core/b/a;->b:Z

    if-eqz v6, :cond_dd

    .line 4053
    invoke-static {}, Lcom/efs/sdk/base/core/f/f$a;->a()Lcom/efs/sdk/base/core/f/f;

    move-result-object v6

    .line 3130
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    .line 4106
    iget-object v8, v6, Lcom/efs/sdk/base/core/f/f;->b:Lcom/efs/sdk/base/core/controller/ControllerCenter;

    if-eqz v8, :cond_db

    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v8

    invoke-virtual {v8}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->isEnableWaStat()Z

    move-result v8

    if-nez v8, :cond_c0

    goto :goto_db

    .line 4109
    :cond_c0
    new-instance v8, Lcom/efs/sdk/base/core/f/b;

    const-string v9, "efs_core"

    const-string v10, "log_lag"

    iget-object v11, v6, Lcom/efs/sdk/base/core/f/f;->a:Lcom/efs/sdk/base/core/f/c;

    iget-object v11, v11, Lcom/efs/sdk/base/core/f/c;->c:Ljava/lang/String;

    invoke-direct {v8, v9, v10, v11}, Lcom/efs/sdk/base/core/f/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v9, "cnt"

    .line 4110
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v8, v9, v7}, Lcom/efs/sdk/base/core/f/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 4111
    iget-object v6, v6, Lcom/efs/sdk/base/core/f/f;->b:Lcom/efs/sdk/base/core/controller/ControllerCenter;

    invoke-virtual {v6, v8}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->send(Lcom/efs/sdk/base/protocol/ILogProtocol;)V

    .line 3131
    :cond_db
    :goto_db
    iput-boolean v3, v0, Lcom/efs/sdk/base/core/b/a;->b:Z

    .line 3135
    :cond_dd
    iget-object v6, v0, Lcom/efs/sdk/base/core/b/a;->d:Lcom/efs/sdk/base/core/b/a$a;

    invoke-static {v5, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 3137
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 3139
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v2

    :goto_ec
    if-ltz v7, :cond_10e

    .line 3141
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v1, :cond_10e

    .line 3144
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 3147
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_10b

    if-eqz v4, :cond_108

    .line 3152
    invoke-interface {v4, v2}, Lcom/efs/sdk/base/core/b/f;->a(Ljava/io/File;)Z

    move-result v8

    if-nez v8, :cond_10b

    .line 3155
    :cond_108
    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_10b
    add-int/lit8 v7, v7, -0x1

    goto :goto_ec

    :cond_10e
    move-object v2, v6

    .line 2165
    :goto_10f
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 2167
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_118
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_147

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 2168
    invoke-virtual {v0, v2}, Lcom/efs/sdk/base/core/b/a;->a(Ljava/io/File;)Lcom/efs/sdk/base/core/d/b;

    move-result-object v5

    if-nez v5, :cond_143

    const-string v5, "efs.cache"

    .line 2171
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "file upload error, name is "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/efs/sdk/base/core/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_118

    .line 2174
    :cond_143
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_146
    .catchall {:try_start_76 .. :try_end_146} :catchall_148

    goto :goto_118

    :cond_147
    move-object p1, v4

    .line 1186
    :catchall_148
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_14c
    :goto_14c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/efs/sdk/base/core/d/b;

    .line 5164
    iget-object v1, v0, Lcom/efs/sdk/base/core/d/b;->a:Lcom/efs/sdk/base/core/d/a;

    iget-object v1, v1, Lcom/efs/sdk/base/core/d/a;->a:Ljava/lang/String;

    const-string/jumbo v2, "wa"

    .line 4205
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_177

    .line 4206
    invoke-static {}, Lcom/efs/sdk/base/core/c/b;->a()Lcom/efs/sdk/base/core/c/b;

    move-result-object v1

    .line 6164
    iget-object v4, v0, Lcom/efs/sdk/base/core/d/b;->a:Lcom/efs/sdk/base/core/d/a;

    iget-object v4, v4, Lcom/efs/sdk/base/core/d/a;->a:Ljava/lang/String;

    .line 4206
    invoke-virtual {v0}, Lcom/efs/sdk/base/core/d/b;->a()J

    move-result-wide v5

    invoke-virtual {v1, v4, v5, v6}, Lcom/efs/sdk/base/core/c/b;->a(Ljava/lang/String;J)Z

    move-result v1

    if-eqz v1, :cond_14c

    .line 4211
    :cond_177
    iget-object v1, p0, Lcom/efs/sdk/base/core/c/d;->b:Lcom/efs/sdk/base/core/c/c;

    .line 7164
    iget-object v4, v0, Lcom/efs/sdk/base/core/d/b;->a:Lcom/efs/sdk/base/core/d/a;

    iget-object v4, v4, Lcom/efs/sdk/base/core/d/a;->a:Ljava/lang/String;

    .line 4213
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_185

    .line 4214
    iget-object v1, p0, Lcom/efs/sdk/base/core/c/d;->c:Lcom/efs/sdk/base/core/c/c;

    .line 4217
    :cond_185
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4218
    iget-object v4, p0, Lcom/efs/sdk/base/core/c/d;->d:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4219
    new-instance v4, Lcom/efs/sdk/base/core/c/e;

    invoke-direct {v4, v0, v1, v2}, Lcom/efs/sdk/base/core/c/e;-><init>(Lcom/efs/sdk/base/core/d/b;Lcom/efs/sdk/base/core/c/c;Ljava/lang/String;)V

    .line 4220
    invoke-static {v4}, Lcom/efs/sdk/base/core/util/concurrent/WorkThreadUtil;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    if-nez v0, :cond_14c

    const/4 v0, -0x1

    .line 4223
    invoke-virtual {p0, v2, v0}, Lcom/efs/sdk/base/core/c/d;->a(Ljava/lang/Object;I)V

    goto :goto_14c

    .line 1191
    :cond_1a2
    iget-object p1, p0, Lcom/efs/sdk/base/core/c/d;->d:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-gtz p1, :cond_1b5

    .line 1192
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object p1

    invoke-virtual {p1}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->getLogSendIntervalMills()J

    move-result-wide v0

    invoke-virtual {p0, v3, v0, v1}, Lcom/efs/sdk/base/core/c/d;->sendEmptyMessageDelayed(IJ)Z

    :cond_1b5
    return-void

    :cond_1b6
    :goto_1b6
    const-string v0, "log cann\'t be send because net status is "

    .line 1172
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1173
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object p1

    invoke-virtual {p1}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->getLogSendIntervalMills()J

    move-result-wide v0

    invoke-virtual {p0, v3, v0, v1}, Lcom/efs/sdk/base/core/c/d;->sendEmptyMessageDelayed(IJ)Z

    :cond_1ce
    :goto_1ce
    return-void
.end method

###### Class com.efs.sdk.base.core.c.d.a (com.efs.sdk.base.core.c.d$a)
.class final Lcom/efs/sdk/base/core/c/d$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/base/core/c/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/efs/sdk/base/core/c/d;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 72
    new-instance v0, Lcom/efs/sdk/base/core/c/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/efs/sdk/base/core/c/d;-><init>(B)V

    sput-object v0, Lcom/efs/sdk/base/core/c/d$a;->a:Lcom/efs/sdk/base/core/c/d;

    return-void
.end method

.method static synthetic a()Lcom/efs/sdk/base/core/c/d;
    .registers 1

    .line 71
    sget-object v0, Lcom/efs/sdk/base/core/c/d$a;->a:Lcom/efs/sdk/base/core/c/d;

    return-object v0
.end method
