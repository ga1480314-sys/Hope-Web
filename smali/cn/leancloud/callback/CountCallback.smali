###### Class cn.leancloud.callback.CountCallback (cn.leancloud.callback.CountCallback)
.class public abstract Lcn/leancloud/callback/CountCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "CountCallback.java"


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
.method public abstract done(ILcn/leancloud/LCException;)V
.end method

.method protected final internalDone0(Ljava/lang/Integer;Lcn/leancloud/LCException;)V
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, -0x1

    goto :goto_8

    .line 21
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_8
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/CountCallback;->done(ILcn/leancloud/LCException;)V

    return-void
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 5
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/CountCallback;->internalDone0(Ljava/lang/Integer;Lcn/leancloud/LCException;)V

    return-void
.end method
