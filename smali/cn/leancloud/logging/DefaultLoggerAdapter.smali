###### Class cn.leancloud.logging.DefaultLoggerAdapter (cn.leancloud.logging.DefaultLoggerAdapter)
.class public Lcn/leancloud/logging/DefaultLoggerAdapter;
.super Lcn/leancloud/logging/InternalLoggerAdapter;
.source "DefaultLoggerAdapter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Lcn/leancloud/logging/InternalLoggerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getLogger(Ljava/lang/String;)Lcn/leancloud/logging/InternalLogger;
    .registers 3

    .line 5
    new-instance v0, Lcn/leancloud/logging/DefaultLogger;

    invoke-direct {v0, p1}, Lcn/leancloud/logging/DefaultLogger;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
