###### Class cn.leancloud.logging.SimpleLogger (cn.leancloud.logging.SimpleLogger)
.class public Lcn/leancloud/logging/SimpleLogger;
.super Lcn/leancloud/logging/InternalLogger;
.source "SimpleLogger.java"


# instance fields
.field private logger:Ljava/util/logging/Logger;


# direct methods
.method public constructor <init>(Ljava/util/logging/Logger;)V
    .registers 3

    .line 11
    invoke-direct {p0}, Lcn/leancloud/logging/InternalLogger;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lcn/leancloud/logging/SimpleLogger;->logger:Ljava/util/logging/Logger;

    if-eqz p1, :cond_b

    .line 15
    iput-object p1, p0, Lcn/leancloud/logging/SimpleLogger;->logger:Ljava/util/logging/Logger;

    return-void

    .line 13
    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Logger is null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getNativeLevel(Lcn/leancloud/LCLogger$Level;)Ljava/util/logging/Level;
    .registers 3

    .line 26
    sget-object v0, Lcn/leancloud/logging/SimpleLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    invoke-virtual {p1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_20

    .line 46
    sget-object p1, Ljava/util/logging/Level;->ALL:Ljava/util/logging/Level;

    goto :goto_1f

    .line 43
    :pswitch_e
    sget-object p1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    goto :goto_1f

    .line 40
    :pswitch_11
    sget-object p1, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    goto :goto_1f

    .line 37
    :pswitch_14
    sget-object p1, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    goto :goto_1f

    .line 34
    :pswitch_17
    sget-object p1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    goto :goto_1f

    .line 31
    :pswitch_1a
    sget-object p1, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    goto :goto_1f

    .line 28
    :pswitch_1d
    sget-object p1, Ljava/util/logging/Level;->OFF:Ljava/util/logging/Level;

    :goto_1f
    return-object p1

    :pswitch_data_20
    .packed-switch 0x1
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
    .end packed-switch
.end method


# virtual methods
.method protected internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V
    .registers 7

    .line 53
    invoke-direct {p0, p1}, Lcn/leancloud/logging/SimpleLogger;->getNativeLevel(Lcn/leancloud/LCLogger$Level;)Ljava/util/logging/Level;

    move-result-object p1

    .line 54
    iget-object v0, p0, Lcn/leancloud/logging/SimpleLogger;->logger:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[Thread-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    return-void
.end method

.method protected internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 8

    .line 58
    invoke-direct {p0, p1}, Lcn/leancloud/logging/SimpleLogger;->getNativeLevel(Lcn/leancloud/LCLogger$Level;)Ljava/util/logging/Level;

    move-result-object p1

    .line 59
    iget-object v0, p0, Lcn/leancloud/logging/SimpleLogger;->logger:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[Thread-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/Throwable;)V
    .registers 5

    .line 63
    invoke-direct {p0, p1}, Lcn/leancloud/logging/SimpleLogger;->getNativeLevel(Lcn/leancloud/LCLogger$Level;)Ljava/util/logging/Level;

    move-result-object p1

    .line 64
    new-instance v0, Ljava/util/logging/LogRecord;

    const-string v1, ""

    invoke-direct {v0, p1, v1}, Ljava/util/logging/LogRecord;-><init>(Ljava/util/logging/Level;Ljava/lang/String;)V

    .line 65
    invoke-virtual {v0, p2}, Ljava/util/logging/LogRecord;->setThrown(Ljava/lang/Throwable;)V

    .line 66
    iget-object p1, p0, Lcn/leancloud/logging/SimpleLogger;->logger:Ljava/util/logging/Logger;

    invoke-virtual {p1, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/LogRecord;)V

    return-void
.end method

.method public setLevel(Lcn/leancloud/LCLogger$Level;)V
    .registers 3

    .line 20
    invoke-super {p0, p1}, Lcn/leancloud/logging/InternalLogger;->setLevel(Lcn/leancloud/LCLogger$Level;)V

    .line 21
    iget-object v0, p0, Lcn/leancloud/logging/SimpleLogger;->logger:Ljava/util/logging/Logger;

    invoke-direct {p0, p1}, Lcn/leancloud/logging/SimpleLogger;->getNativeLevel(Lcn/leancloud/LCLogger$Level;)Ljava/util/logging/Level;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/logging/Logger;->setLevel(Ljava/util/logging/Level;)V

    return-void
.end method

###### Class cn.leancloud.logging.SimpleLogger.AnonymousClass1 (cn.leancloud.logging.SimpleLogger$1)
.class synthetic Lcn/leancloud/logging/SimpleLogger$1;
.super Ljava/lang/Object;
.source "SimpleLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/logging/SimpleLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$cn$leancloud$LCLogger$Level:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 26
    invoke-static {}, Lcn/leancloud/LCLogger$Level;->values()[Lcn/leancloud/LCLogger$Level;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcn/leancloud/logging/SimpleLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    :try_start_9
    sget-object v1, Lcn/leancloud/LCLogger$Level;->OFF:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcn/leancloud/logging/SimpleLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    sget-object v1, Lcn/leancloud/LCLogger$Level;->ERROR:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcn/leancloud/logging/SimpleLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    sget-object v1, Lcn/leancloud/LCLogger$Level;->WARNING:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcn/leancloud/logging/SimpleLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    sget-object v1, Lcn/leancloud/LCLogger$Level;->INFO:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcn/leancloud/logging/SimpleLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    sget-object v1, Lcn/leancloud/LCLogger$Level;->DEBUG:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcn/leancloud/logging/SimpleLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    sget-object v1, Lcn/leancloud/LCLogger$Level;->VERBOSE:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    return-void
.end method
