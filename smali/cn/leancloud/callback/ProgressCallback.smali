###### Class cn.leancloud.callback.ProgressCallback (cn.leancloud.callback.ProgressCallback)
.class public abstract Lcn/leancloud/callback/ProgressCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "ProgressCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcn/leancloud/callback/LCCallback<",
        "Ljava/lang/Integer;",
        ">;"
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
.method public abstract done(Ljava/lang/Integer;)V
.end method

.method protected final internalDone0(Ljava/lang/Integer;Lcn/leancloud/LCException;)V
    .registers 3

    .line 14
    invoke-virtual {p0, p1}, Lcn/leancloud/callback/ProgressCallback;->done(Ljava/lang/Integer;)V

    return-void
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 5
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/ProgressCallback;->internalDone0(Ljava/lang/Integer;Lcn/leancloud/LCException;)V

    return-void
.end method
