###### Class cn.leancloud.callback.SaveCallback (cn.leancloud.callback.SaveCallback)
.class public abstract Lcn/leancloud/callback/SaveCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "SaveCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcn/leancloud/LCObject;",
        ">",
        "Lcn/leancloud/callback/LCCallback<",
        "TT;>;"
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

.method protected final internalDone0(Lcn/leancloud/LCObject;Lcn/leancloud/LCException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation

    .line 16
    invoke-virtual {p0, p2}, Lcn/leancloud/callback/SaveCallback;->done(Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 6
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/SaveCallback;->internalDone0(Lcn/leancloud/LCObject;Lcn/leancloud/LCException;)V

    return-void
.end method
