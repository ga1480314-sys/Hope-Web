###### Class cn.leancloud.logging.SimpleLoggerAdapter (cn.leancloud.logging.SimpleLoggerAdapter)
.class public Lcn/leancloud/logging/SimpleLoggerAdapter;
.super Lcn/leancloud/logging/InternalLoggerAdapter;
.source "SimpleLoggerAdapter.java"


# static fields
.field private static consoleHandler:Ljava/util/logging/ConsoleHandler;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 11
    new-instance v0, Ljava/util/logging/ConsoleHandler;

    invoke-direct {v0}, Ljava/util/logging/ConsoleHandler;-><init>()V

    sput-object v0, Lcn/leancloud/logging/SimpleLoggerAdapter;->consoleHandler:Ljava/util/logging/ConsoleHandler;

    .line 13
    sget-object v1, Ljava/util/logging/Level;->ALL:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/ConsoleHandler;->setLevel(Ljava/util/logging/Level;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Lcn/leancloud/logging/InternalLoggerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getLogger(Ljava/lang/String;)Lcn/leancloud/logging/InternalLogger;
    .registers 3

    .line 17
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {}, Ljava/util/logging/Logger;->getAnonymousLogger()Ljava/util/logging/Logger;

    move-result-object p1

    goto :goto_f

    :cond_b
    invoke-static {p1}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object p1

    .line 18
    :goto_f
    sget-object v0, Lcn/leancloud/logging/SimpleLoggerAdapter;->consoleHandler:Ljava/util/logging/ConsoleHandler;

    invoke-virtual {p1, v0}, Ljava/util/logging/Logger;->addHandler(Ljava/util/logging/Handler;)V

    .line 19
    new-instance v0, Lcn/leancloud/logging/SimpleLogger;

    invoke-direct {v0, p1}, Lcn/leancloud/logging/SimpleLogger;-><init>(Ljava/util/logging/Logger;)V

    .line 20
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getLogLevel()Lcn/leancloud/LCLogger$Level;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/logging/InternalLogger;->setLevel(Lcn/leancloud/LCLogger$Level;)V

    return-object v0
.end method
