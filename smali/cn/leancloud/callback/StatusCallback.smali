###### Class cn.leancloud.callback.StatusCallback (cn.leancloud.callback.StatusCallback)
.class public abstract Lcn/leancloud/callback/StatusCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "StatusCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcn/leancloud/callback/LCCallback<",
        "Lcn/leancloud/LCStatus;",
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
.method public abstract done(Lcn/leancloud/LCStatus;Lcn/leancloud/LCException;)V
.end method

.method protected final internalDone0(Lcn/leancloud/LCStatus;Lcn/leancloud/LCException;)V
    .registers 3

    .line 17
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/StatusCallback;->done(Lcn/leancloud/LCStatus;Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 6
    check-cast p1, Lcn/leancloud/LCStatus;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/StatusCallback;->internalDone0(Lcn/leancloud/LCStatus;Lcn/leancloud/LCException;)V

    return-void
.end method
