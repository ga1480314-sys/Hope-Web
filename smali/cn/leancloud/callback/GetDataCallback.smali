###### Class cn.leancloud.callback.GetDataCallback (cn.leancloud.callback.GetDataCallback)
.class public abstract Lcn/leancloud/callback/GetDataCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "GetDataCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcn/leancloud/callback/LCCallback<",
        "[B>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Lcn/leancloud/callback/LCCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract done([BLcn/leancloud/LCException;)V
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 5
    check-cast p1, [B

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/GetDataCallback;->internalDone0([BLcn/leancloud/LCException;)V

    return-void
.end method

.method protected final internalDone0([BLcn/leancloud/LCException;)V
    .registers 3

    .line 9
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/GetDataCallback;->done([BLcn/leancloud/LCException;)V

    return-void
.end method
