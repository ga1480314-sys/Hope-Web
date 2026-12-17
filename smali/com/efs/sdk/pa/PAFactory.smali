###### Class com.efs.sdk.pa.PAFactory (com.efs.sdk.pa.PAFactory)
.class public Lcom/efs/sdk/pa/PAFactory;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/pa/PAFactory$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_TIME_OUT_TIME:J = 0x7d0L

.field private static final INVALID_TIME_OUT_TIME:J = 0x0L

.field private static final MAX_TIME_OUT_TIME:J = 0xfa0L

.field private static final TAG:Ljava/lang/String; = "pafactory"

.field static final sThreadLocal:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/efs/sdk/pa/PA;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mConfigManager:Lcom/efs/sdk/pa/config/ConfigManager;

.field private mContext:Landroid/content/Context;

.field private mExtend:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPaClient:Lcom/efs/sdk/pa/IPaClient;

.field private mReporter:Lcom/efs/sdk/base/EfsReporter;

.field private mReporterFactory:Lcom/efs/sdk/pa/config/IEfsReporter;

.field private mSerial:Ljava/lang/String;

.field private mSver:Ljava/lang/String;

.field private mTimeOutTime:J

.field private mTraceListener:Lcom/efs/sdk/pa/PATraceListener;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/efs/sdk/pa/PAFactory;->sThreadLocal:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/efs/sdk/pa/config/PackageLevel;Lcom/efs/sdk/pa/config/IEfsReporter;ZLjava/lang/String;Ljava/util/HashMap;Ljava/lang/String;JLcom/efs/sdk/pa/PATraceListener;Lcom/efs/sdk/pa/IPaClient;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/efs/sdk/pa/config/PackageLevel;",
            "Lcom/efs/sdk/pa/config/IEfsReporter;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "J",
            "Lcom/efs/sdk/pa/PATraceListener;",
            "Lcom/efs/sdk/pa/IPaClient;",
            ")V"
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p3, p0, Lcom/efs/sdk/pa/PAFactory;->mReporterFactory:Lcom/efs/sdk/pa/config/IEfsReporter;

    .line 78
    iput-object p5, p0, Lcom/efs/sdk/pa/PAFactory;->mSerial:Ljava/lang/String;

    .line 79
    iput-object p6, p0, Lcom/efs/sdk/pa/PAFactory;->mExtend:Ljava/util/HashMap;

    .line 80
    iput-object p7, p0, Lcom/efs/sdk/pa/PAFactory;->mSver:Ljava/lang/String;

    .line 81
    iput-object p1, p0, Lcom/efs/sdk/pa/PAFactory;->mContext:Landroid/content/Context;

    .line 82
    iput-object p10, p0, Lcom/efs/sdk/pa/PAFactory;->mTraceListener:Lcom/efs/sdk/pa/PATraceListener;

    .line 83
    iput-object p11, p0, Lcom/efs/sdk/pa/PAFactory;->mPaClient:Lcom/efs/sdk/pa/IPaClient;

    .line 84
    iput-wide p8, p0, Lcom/efs/sdk/pa/PAFactory;->mTimeOutTime:J

    .line 85
    new-instance p5, Lcom/efs/sdk/pa/config/ConfigManager;

    invoke-direct {p5, p1, p2, p3, p4}, Lcom/efs/sdk/pa/config/ConfigManager;-><init>(Landroid/content/Context;Lcom/efs/sdk/pa/config/PackageLevel;Lcom/efs/sdk/pa/config/IEfsReporter;Z)V

    iput-object p5, p0, Lcom/efs/sdk/pa/PAFactory;->mConfigManager:Lcom/efs/sdk/pa/config/ConfigManager;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/efs/sdk/pa/config/PackageLevel;Lcom/efs/sdk/pa/config/IEfsReporter;ZLjava/lang/String;Ljava/util/HashMap;Ljava/lang/String;JLcom/efs/sdk/pa/PATraceListener;Lcom/efs/sdk/pa/IPaClient;Lcom/efs/sdk/pa/PAFactory$1;)V
    .registers 13

    .line 30
    invoke-direct/range {p0 .. p11}, Lcom/efs/sdk/pa/PAFactory;-><init>(Landroid/content/Context;Lcom/efs/sdk/pa/config/PackageLevel;Lcom/efs/sdk/pa/config/IEfsReporter;ZLjava/lang/String;Ljava/util/HashMap;Ljava/lang/String;JLcom/efs/sdk/pa/PATraceListener;Lcom/efs/sdk/pa/IPaClient;)V

    return-void
.end method


# virtual methods
.method public getConfigManager()Lcom/efs/sdk/pa/config/ConfigManager;
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mConfigManager:Lcom/efs/sdk/pa/config/ConfigManager;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .registers 2

    .line 120
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getExtend()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mExtend:Ljava/util/HashMap;

    return-object v0
.end method

.method public getPaClient()Lcom/efs/sdk/pa/IPaClient;
    .registers 2

    .line 89
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mPaClient:Lcom/efs/sdk/pa/IPaClient;

    return-object v0
.end method

.method public declared-synchronized getPaInstance()Lcom/efs/sdk/pa/PA;
    .registers 7

    monitor-enter p0

    .line 65
    :try_start_1
    sget-object v0, Lcom/efs/sdk/pa/PAFactory;->sThreadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/efs/sdk/pa/PA;

    if-nez v1, :cond_25

    .line 67
    new-instance v1, Lcom/efs/sdk/pa/a/c;

    iget-object v2, p0, Lcom/efs/sdk/pa/PAFactory;->mConfigManager:Lcom/efs/sdk/pa/config/ConfigManager;

    invoke-virtual {v2}, Lcom/efs/sdk/pa/config/ConfigManager;->enableTracer()Z

    move-result v2

    invoke-direct {v1, v2}, Lcom/efs/sdk/pa/a/c;-><init>(Z)V

    .line 68
    iget-object v2, p0, Lcom/efs/sdk/pa/PAFactory;->mContext:Landroid/content/Context;

    new-instance v3, Lcom/efs/sdk/pa/a;

    invoke-direct {v3, p0}, Lcom/efs/sdk/pa/a;-><init>(Lcom/efs/sdk/pa/PAFactory;)V

    iget-wide v4, p0, Lcom/efs/sdk/pa/PAFactory;->mTimeOutTime:J

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/efs/sdk/pa/PA;->registerPAANRListener(Landroid/content/Context;Lcom/efs/sdk/pa/PAANRListener;J)V

    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_27

    .line 71
    :cond_25
    monitor-exit p0

    return-object v1

    :catchall_27
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getReporter()Lcom/efs/sdk/base/EfsReporter;
    .registers 2

    .line 113
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mReporter:Lcom/efs/sdk/base/EfsReporter;

    if-nez v0, :cond_10

    .line 114
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mReporterFactory:Lcom/efs/sdk/pa/config/IEfsReporter;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/efs/sdk/pa/config/IEfsReporter;->getReporter()Lcom/efs/sdk/base/EfsReporter;

    move-result-object v0

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    iput-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mReporter:Lcom/efs/sdk/base/EfsReporter;

    .line 116
    :cond_10
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mReporter:Lcom/efs/sdk/base/EfsReporter;

    return-object v0
.end method

.method public getSerial()Ljava/lang/String;
    .registers 2

    .line 101
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mSerial:Ljava/lang/String;

    return-object v0
.end method

.method public getSver()Ljava/lang/String;
    .registers 2

    .line 105
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mSver:Ljava/lang/String;

    return-object v0
.end method

.method public getTraceListener()Lcom/efs/sdk/pa/PATraceListener;
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory;->mTraceListener:Lcom/efs/sdk/pa/PATraceListener;

    return-object v0
.end method

###### Class com.efs.sdk.pa.PAFactory.AnonymousClass1 (com.efs.sdk.pa.PAFactory$1)
.class final synthetic Lcom/efs/sdk/pa/PAFactory$1;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/pa/PAFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class com.efs.sdk.pa.PAFactory.Builder (com.efs.sdk.pa.PAFactory$Builder)
.class public Lcom/efs/sdk/pa/PAFactory$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/pa/PAFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private a:Lcom/efs/sdk/pa/config/PackageLevel;

.field private b:Lcom/efs/sdk/pa/config/IEfsReporter;

.field private c:Z

.field private d:Landroid/content/Context;

.field private e:Ljava/lang/String;

.field private f:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private g:Ljava/lang/String;

.field private h:J

.field private i:Lcom/efs/sdk/pa/PATraceListener;

.field private j:Lcom/efs/sdk/pa/IPaClient;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/efs/sdk/pa/config/IEfsReporter;)V
    .registers 5

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x7d0

    .line 131
    iput-wide v0, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->h:J

    if-eqz p1, :cond_18

    if-eqz p2, :cond_10

    .line 143
    iput-object p2, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->b:Lcom/efs/sdk/pa/config/IEfsReporter;

    .line 144
    iput-object p1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->d:Landroid/content/Context;

    return-void

    .line 141
    :cond_10
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "reporter Should Not Empty"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 138
    :cond_18
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "context Should Not null"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public build()Lcom/efs/sdk/pa/PAFactory;
    .registers 15

    .line 197
    iget-object v0, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->a:Lcom/efs/sdk/pa/config/PackageLevel;

    if-eqz v0, :cond_20

    .line 198
    new-instance v0, Lcom/efs/sdk/pa/PAFactory;

    iget-object v2, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->d:Landroid/content/Context;

    iget-object v3, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->a:Lcom/efs/sdk/pa/config/PackageLevel;

    iget-object v4, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->b:Lcom/efs/sdk/pa/config/IEfsReporter;

    iget-boolean v5, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->c:Z

    iget-object v6, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->e:Ljava/lang/String;

    iget-object v7, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->f:Ljava/util/HashMap;

    iget-object v8, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->g:Ljava/lang/String;

    iget-wide v9, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->h:J

    iget-object v11, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->i:Lcom/efs/sdk/pa/PATraceListener;

    iget-object v12, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->j:Lcom/efs/sdk/pa/IPaClient;

    const/4 v13, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v13}, Lcom/efs/sdk/pa/PAFactory;-><init>(Landroid/content/Context;Lcom/efs/sdk/pa/config/PackageLevel;Lcom/efs/sdk/pa/config/IEfsReporter;ZLjava/lang/String;Ljava/util/HashMap;Ljava/lang/String;JLcom/efs/sdk/pa/PATraceListener;Lcom/efs/sdk/pa/IPaClient;Lcom/efs/sdk/pa/PAFactory$1;)V

    return-object v0

    .line 1008
    :cond_20
    new-instance v0, Ljava/lang/RuntimeException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, ""

    aput-object v3, v1, v2

    const-string v2, "%s Should Not Null"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public extendLogInfo(Ljava/util/HashMap;)Lcom/efs/sdk/pa/PAFactory$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/efs/sdk/pa/PAFactory$Builder;"
        }
    .end annotation

    .line 163
    iput-object p1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->f:Ljava/util/HashMap;

    return-object p0
.end method

.method public isNewInstall(Z)Lcom/efs/sdk/pa/PAFactory$Builder;
    .registers 2

    .line 153
    iput-boolean p1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->c:Z

    return-object p0
.end method

.method public packageLevel(Lcom/efs/sdk/pa/config/PackageLevel;)Lcom/efs/sdk/pa/PAFactory$Builder;
    .registers 2

    .line 148
    iput-object p1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->a:Lcom/efs/sdk/pa/config/PackageLevel;

    return-object p0
.end method

.method public serial(Ljava/lang/String;)Lcom/efs/sdk/pa/PAFactory$Builder;
    .registers 2

    .line 158
    iput-object p1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->e:Ljava/lang/String;

    return-object p0
.end method

.method public setPaClient(Lcom/efs/sdk/pa/IPaClient;)Lcom/efs/sdk/pa/PAFactory$Builder;
    .registers 2

    .line 178
    iput-object p1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->j:Lcom/efs/sdk/pa/IPaClient;

    return-object p0
.end method

.method public sver(Ljava/lang/String;)Lcom/efs/sdk/pa/PAFactory$Builder;
    .registers 2

    .line 168
    iput-object p1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->g:Ljava/lang/String;

    return-object p0
.end method

.method public timeoutTime(J)Lcom/efs/sdk/pa/PAFactory$Builder;
    .registers 9

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const-wide/16 v1, 0x7d0

    const-string v3, "pafactory"

    if-gtz v0, :cond_12

    const-string p1, "Timeout time is invalid, and the default value 2s will be used"

    .line 184
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iput-wide v1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->h:J

    goto :goto_22

    :cond_12
    const-wide/16 v4, 0xfa0

    cmp-long v0, p1, v4

    if-lez v0, :cond_20

    const-string p1, "Timeout time over 4s is not recommended, and the default value 2s will be used"

    .line 187
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iput-wide v1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->h:J

    return-object p0

    .line 191
    :cond_20
    iput-wide p1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->h:J

    :goto_22
    return-object p0
.end method

.method public traceListener(Lcom/efs/sdk/pa/PATraceListener;)Lcom/efs/sdk/pa/PAFactory$Builder;
    .registers 2

    .line 173
    iput-object p1, p0, Lcom/efs/sdk/pa/PAFactory$Builder;->i:Lcom/efs/sdk/pa/PATraceListener;

    return-object p0
.end method
