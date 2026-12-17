###### Class cn.leancloud.callback.FunctionCallback (cn.leancloud.callback.FunctionCallback)
.class public abstract Lcn/leancloud/callback/FunctionCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "FunctionCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcn/leancloud/callback/LCCallback<",
        "TT;>;"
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
.method public abstract done(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation
.end method

.method protected final internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation

    .line 15
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/FunctionCallback;->done(Ljava/lang/Object;Lcn/leancloud/LCException;)V

    return-void
.end method
