###### Class cn.leancloud.callback.GenericObjectCallback (cn.leancloud.callback.GenericObjectCallback)
.class public abstract Lcn/leancloud/callback/GenericObjectCallback;
.super Ljava/lang/Object;
.source "GenericObjectCallback.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isRequestStatisticNeed()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public isRetryNeeded(ILjava/lang/Throwable;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public onFailure(ILjava/lang/Throwable;Ljava/lang/String;)V
    .registers 4

    .line 10
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/GenericObjectCallback;->isRetryNeeded(ILjava/lang/Throwable;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 11
    invoke-virtual {p0, p2, p3}, Lcn/leancloud/callback/GenericObjectCallback;->retry(Ljava/lang/Throwable;Ljava/lang/String;)V

    goto :goto_d

    .line 13
    :cond_a
    invoke-virtual {p0, p2, p3}, Lcn/leancloud/callback/GenericObjectCallback;->onFailure(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_d
    return-void
.end method

.method public onFailure(Ljava/lang/Throwable;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public onGroupRequestFinished(IILcn/leancloud/LCObject;)V
    .registers 4

    return-void
.end method

.method public onSuccess(Ljava/lang/String;Lcn/leancloud/LCException;)V
    .registers 3

    return-void
.end method

.method public retry(Ljava/lang/Throwable;Ljava/lang/String;)V
    .registers 3

    return-void
.end method
