###### Class cn.leancloud.LCLogger (cn.leancloud.LCLogger)
.class public Lcn/leancloud/LCLogger;
.super Ljava/lang/Object;
.source "LCLogger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/LCLogger$Level;
    }
.end annotation


# instance fields
.field private internalLogger:Lcn/leancloud/logging/InternalLogger;

.field private tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Lcn/leancloud/LCLogger;->internalLogger:Lcn/leancloud/logging/InternalLogger;

    .line 23
    iput-object p1, p0, Lcn/leancloud/LCLogger;->tag:Ljava/lang/String;

    return-void
.end method

.method private declared-synchronized getInternalLogger()Lcn/leancloud/logging/InternalLogger;
    .registers 3

    monitor-enter p0

    .line 71
    :try_start_1
    iget-object v0, p0, Lcn/leancloud/LCLogger;->internalLogger:Lcn/leancloud/logging/InternalLogger;

    if-nez v0, :cond_11

    .line 72
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getLogAdapter()Lcn/leancloud/logging/InternalLoggerAdapter;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/LCLogger;->tag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcn/leancloud/logging/InternalLoggerAdapter;->getLogger(Ljava/lang/String;)Lcn/leancloud/logging/InternalLogger;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCLogger;->internalLogger:Lcn/leancloud/logging/InternalLogger;

    .line 74
    :cond_11
    iget-object v0, p0, Lcn/leancloud/LCLogger;->internalLogger:Lcn/leancloud/logging/InternalLogger;
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    monitor-exit p0

    return-object v0

    :catchall_15
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public d(Ljava/lang/String;)V
    .registers 3

    .line 35
    sget-object v0, Lcn/leancloud/LCLogger$Level;->DEBUG:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V

    return-void
.end method

.method public d(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 39
    sget-object v0, Lcn/leancloud/LCLogger$Level;->DEBUG:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1, p2}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 3

    .line 63
    sget-object v0, Lcn/leancloud/LCLogger$Level;->ERROR:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V

    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 67
    sget-object v0, Lcn/leancloud/LCLogger$Level;->ERROR:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1, p2}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public i(Ljava/lang/String;)V
    .registers 3

    .line 43
    sget-object v0, Lcn/leancloud/LCLogger$Level;->INFO:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V

    return-void
.end method

.method public i(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 47
    sget-object v0, Lcn/leancloud/LCLogger$Level;->INFO:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1, p2}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected isEnabled(Lcn/leancloud/LCLogger$Level;)Z
    .registers 3

    .line 78
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getLogLevel()Lcn/leancloud/LCLogger$Level;

    move-result-object v0

    invoke-virtual {v0}, Lcn/leancloud/LCLogger$Level;->intLevel()I

    move-result v0

    invoke-virtual {p1}, Lcn/leancloud/LCLogger$Level;->intLevel()I

    move-result p1

    if-lt v0, p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    return p1
.end method

.method public v(Ljava/lang/String;)V
    .registers 3

    .line 27
    sget-object v0, Lcn/leancloud/LCLogger$Level;->VERBOSE:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V

    return-void
.end method

.method public v(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 31
    sget-object v0, Lcn/leancloud/LCLogger$Level;->VERBOSE:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1, p2}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public w(Ljava/lang/String;)V
    .registers 3

    .line 51
    sget-object v0, Lcn/leancloud/LCLogger$Level;->WARNING:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V

    return-void
.end method

.method public w(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 55
    sget-object v0, Lcn/leancloud/LCLogger$Level;->WARNING:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1, p2}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public w(Ljava/lang/Throwable;)V
    .registers 3

    .line 59
    sget-object v0, Lcn/leancloud/LCLogger$Level;->WARNING:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V
    .registers 4

    .line 83
    invoke-virtual {p0, p1}, Lcn/leancloud/LCLogger;->isEnabled(Lcn/leancloud/LCLogger$Level;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    if-nez p2, :cond_b

    const-string p2, ""

    .line 89
    :cond_b
    invoke-direct {p0}, Lcn/leancloud/LCLogger;->getInternalLogger()Lcn/leancloud/logging/InternalLogger;

    move-result-object v0

    .line 90
    invoke-virtual {v0, p1, p2}, Lcn/leancloud/logging/InternalLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V

    return-void
.end method

.method protected writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    if-nez p3, :cond_6

    .line 95
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V

    return-void

    .line 98
    :cond_6
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 99
    invoke-virtual {p0, p1, p3}, Lcn/leancloud/LCLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/Throwable;)V

    return-void

    .line 103
    :cond_10
    invoke-virtual {p0, p1}, Lcn/leancloud/LCLogger;->isEnabled(Lcn/leancloud/LCLogger$Level;)Z

    move-result v0

    if-nez v0, :cond_17

    return-void

    .line 106
    :cond_17
    invoke-direct {p0}, Lcn/leancloud/LCLogger;->getInternalLogger()Lcn/leancloud/logging/InternalLogger;

    move-result-object v0

    .line 107
    invoke-virtual {v0, p1, p2, p3}, Lcn/leancloud/logging/InternalLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/Throwable;)V
    .registers 4

    .line 111
    invoke-virtual {p0, p1}, Lcn/leancloud/LCLogger;->isEnabled(Lcn/leancloud/LCLogger$Level;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    if-nez p2, :cond_a

    return-void

    .line 117
    :cond_a
    invoke-direct {p0}, Lcn/leancloud/LCLogger;->getInternalLogger()Lcn/leancloud/logging/InternalLogger;

    move-result-object v0

    .line 118
    invoke-virtual {v0, p1, p2}, Lcn/leancloud/logging/InternalLogger;->writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class cn.leancloud.LCLogger.Level (cn.leancloud.LCLogger$Level)
.class public final enum Lcn/leancloud/LCLogger$Level;
.super Ljava/lang/Enum;
.source "LCLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Level"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCLogger$Level;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCLogger$Level;

.field public static final enum ALL:Lcn/leancloud/LCLogger$Level;

.field public static final enum DEBUG:Lcn/leancloud/LCLogger$Level;

.field public static final enum ERROR:Lcn/leancloud/LCLogger$Level;

.field public static final enum INFO:Lcn/leancloud/LCLogger$Level;

.field public static final enum OFF:Lcn/leancloud/LCLogger$Level;

.field public static final enum VERBOSE:Lcn/leancloud/LCLogger$Level;

.field public static final enum WARNING:Lcn/leancloud/LCLogger$Level;


# instance fields
.field private intLevel:I


# direct methods
.method static constructor <clinit>()V
    .registers 15

    .line 10
    new-instance v0, Lcn/leancloud/LCLogger$Level;

    const-string v1, "OFF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcn/leancloud/LCLogger$Level;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcn/leancloud/LCLogger$Level;->OFF:Lcn/leancloud/LCLogger$Level;

    new-instance v1, Lcn/leancloud/LCLogger$Level;

    const-string v3, "ERROR"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcn/leancloud/LCLogger$Level;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcn/leancloud/LCLogger$Level;->ERROR:Lcn/leancloud/LCLogger$Level;

    new-instance v3, Lcn/leancloud/LCLogger$Level;

    const-string v5, "WARNING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcn/leancloud/LCLogger$Level;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcn/leancloud/LCLogger$Level;->WARNING:Lcn/leancloud/LCLogger$Level;

    new-instance v5, Lcn/leancloud/LCLogger$Level;

    const-string v7, "INFO"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcn/leancloud/LCLogger$Level;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcn/leancloud/LCLogger$Level;->INFO:Lcn/leancloud/LCLogger$Level;

    new-instance v7, Lcn/leancloud/LCLogger$Level;

    const-string v9, "DEBUG"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcn/leancloud/LCLogger$Level;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcn/leancloud/LCLogger$Level;->DEBUG:Lcn/leancloud/LCLogger$Level;

    new-instance v9, Lcn/leancloud/LCLogger$Level;

    const-string v11, "VERBOSE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcn/leancloud/LCLogger$Level;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcn/leancloud/LCLogger$Level;->VERBOSE:Lcn/leancloud/LCLogger$Level;

    new-instance v11, Lcn/leancloud/LCLogger$Level;

    const-string v13, "ALL"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lcn/leancloud/LCLogger$Level;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcn/leancloud/LCLogger$Level;->ALL:Lcn/leancloud/LCLogger$Level;

    const/4 v13, 0x7

    new-array v13, v13, [Lcn/leancloud/LCLogger$Level;

    aput-object v0, v13, v2

    aput-object v1, v13, v4

    aput-object v3, v13, v6

    aput-object v5, v13, v8

    aput-object v7, v13, v10

    aput-object v9, v13, v12

    aput-object v11, v13, v14

    .line 9
    sput-object v13, Lcn/leancloud/LCLogger$Level;->$VALUES:[Lcn/leancloud/LCLogger$Level;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 12
    iput p3, p0, Lcn/leancloud/LCLogger$Level;->intLevel:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCLogger$Level;
    .registers 2

    .line 9
    const-class v0, Lcn/leancloud/LCLogger$Level;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCLogger$Level;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCLogger$Level;
    .registers 1

    .line 9
    sget-object v0, Lcn/leancloud/LCLogger$Level;->$VALUES:[Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v0}, [Lcn/leancloud/LCLogger$Level;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCLogger$Level;

    return-object v0
.end method


# virtual methods
.method public intLevel()I
    .registers 2

    .line 15
    iget v0, p0, Lcn/leancloud/LCLogger$Level;->intLevel:I

    return v0
.end method
