###### Class cn.leancloud.logging.InternalLoggerAdapter (cn.leancloud.logging.InternalLoggerAdapter)
.class public abstract Lcn/leancloud/logging/InternalLoggerAdapter;
.super Ljava/lang/Object;
.source "InternalLoggerAdapter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLogger(Ljava/lang/Class;)Lcn/leancloud/logging/InternalLogger;
    .registers 2

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 8
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/logging/InternalLoggerAdapter;->getLogger(Ljava/lang/String;)Lcn/leancloud/logging/InternalLogger;

    move-result-object p1

    return-object p1
.end method

.method public abstract getLogger(Ljava/lang/String;)Lcn/leancloud/logging/InternalLogger;
.end method
