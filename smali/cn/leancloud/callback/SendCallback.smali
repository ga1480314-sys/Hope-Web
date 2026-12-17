###### Class cn.leancloud.callback.SendCallback (cn.leancloud.callback.SendCallback)
.class public abstract Lcn/leancloud/callback/SendCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "SendCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcn/leancloud/callback/LCCallback<",
        "Lcn/leancloud/types/LCNull;",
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
.method public abstract done(Lcn/leancloud/LCException;)V
.end method

.method protected final internalDone0(Lcn/leancloud/types/LCNull;Lcn/leancloud/LCException;)V
    .registers 3

    .line 11
    invoke-virtual {p0, p2}, Lcn/leancloud/callback/SendCallback;->done(Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 6
    check-cast p1, Lcn/leancloud/types/LCNull;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/SendCallback;->internalDone0(Lcn/leancloud/types/LCNull;Lcn/leancloud/LCException;)V

    return-void
.end method
