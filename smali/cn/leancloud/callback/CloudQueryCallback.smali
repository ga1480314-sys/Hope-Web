###### Class cn.leancloud.callback.CloudQueryCallback (cn.leancloud.callback.CloudQueryCallback)
.class public abstract Lcn/leancloud/callback/CloudQueryCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "CloudQueryCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcn/leancloud/query/LCCloudQueryResult;",
        ">",
        "Lcn/leancloud/callback/LCCallback<",
        "Lcn/leancloud/query/LCCloudQueryResult;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Lcn/leancloud/callback/LCCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract done(Lcn/leancloud/query/LCCloudQueryResult;Lcn/leancloud/LCException;)V
.end method

.method protected final internalDone0(Lcn/leancloud/query/LCCloudQueryResult;Lcn/leancloud/LCException;)V
    .registers 3

    .line 12
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/CloudQueryCallback;->done(Lcn/leancloud/query/LCCloudQueryResult;Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 6
    check-cast p1, Lcn/leancloud/query/LCCloudQueryResult;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/CloudQueryCallback;->internalDone0(Lcn/leancloud/query/LCCloudQueryResult;Lcn/leancloud/LCException;)V

    return-void
.end method
