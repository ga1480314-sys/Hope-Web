###### Class cn.leancloud.callback.SignUpCallback (cn.leancloud.callback.SignUpCallback)
.class public abstract Lcn/leancloud/callback/SignUpCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "SignUpCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcn/leancloud/callback/LCCallback<",
        "Lcn/leancloud/LCUser;",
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

.method protected final internalDone0(Lcn/leancloud/LCUser;Lcn/leancloud/LCException;)V
    .registers 3

    .line 16
    invoke-virtual {p0, p2}, Lcn/leancloud/callback/SignUpCallback;->done(Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 6
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/SignUpCallback;->internalDone0(Lcn/leancloud/LCUser;Lcn/leancloud/LCException;)V

    return-void
.end method
