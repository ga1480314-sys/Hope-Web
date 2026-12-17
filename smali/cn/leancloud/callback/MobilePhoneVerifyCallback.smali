###### Class cn.leancloud.callback.MobilePhoneVerifyCallback (cn.leancloud.callback.MobilePhoneVerifyCallback)
.class public abstract Lcn/leancloud/callback/MobilePhoneVerifyCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "MobilePhoneVerifyCallback.java"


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

    .line 33
    invoke-virtual {p0, p2}, Lcn/leancloud/callback/MobilePhoneVerifyCallback;->done(Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 6
    check-cast p1, Lcn/leancloud/types/LCNull;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/MobilePhoneVerifyCallback;->internalDone0(Lcn/leancloud/types/LCNull;Lcn/leancloud/LCException;)V

    return-void
.end method
