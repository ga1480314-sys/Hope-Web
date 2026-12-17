###### Class cn.leancloud.logging.InternalLogger (cn.leancloud.logging.InternalLogger)
.class public abstract Lcn/leancloud/logging/InternalLogger;
.super Ljava/lang/Object;
.source "InternalLogger.java"


# instance fields
.field private level:Lcn/leancloud/LCLogger$Level;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    sget-object v0, Lcn/leancloud/LCLogger$Level;->INFO:Lcn/leancloud/LCLogger$Level;

    iput-object v0, p0, Lcn/leancloud/logging/InternalLogger;->level:Lcn/leancloud/LCLogger$Level;

    return-void
.end method


# virtual methods
.method protected abstract internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V
.end method

.method protected abstract internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V
.end method

.method protected abstract internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/Throwable;)V
.end method

.method public setLevel(Lcn/leancloud/LCLogger$Level;)V
    .registers 2

    .line 9
    iput-object p1, p0, Lcn/leancloud/logging/InternalLogger;->level:Lcn/leancloud/LCLogger$Level;

    return-void
.end method

.method public writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V
    .registers 3

    .line 17
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/logging/InternalLogger;->internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V

    return-void
.end method

.method public writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 21
    invoke-virtual {p0, p1, p2, p3}, Lcn/leancloud/logging/InternalLogger;->internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public writeLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/Throwable;)V
    .registers 3

    .line 25
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/logging/InternalLogger;->internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/Throwable;)V

    return-void
.end method
