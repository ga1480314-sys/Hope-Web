###### Class cn.leancloud.callback.LogInCallback (cn.leancloud.callback.LogInCallback)
.class public abstract Lcn/leancloud/callback/LogInCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "LogInCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcn/leancloud/LCUser;",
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
.method public abstract done(Lcn/leancloud/LCUser;Lcn/leancloud/LCException;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation
.end method

.method protected final internalDone0(Lcn/leancloud/LCUser;Lcn/leancloud/LCException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation

    .line 16
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/LogInCallback;->done(Lcn/leancloud/LCUser;Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 6
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/LogInCallback;->internalDone0(Lcn/leancloud/LCUser;Lcn/leancloud/LCException;)V

    return-void
.end method
