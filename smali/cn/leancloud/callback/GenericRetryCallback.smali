###### Class cn.leancloud.callback.GenericRetryCallback (cn.leancloud.callback.GenericRetryCallback)
.class abstract Lcn/leancloud/callback/GenericRetryCallback;
.super Lcn/leancloud/callback/GenericObjectCallback;
.source "GenericRetryCallback.java"


# instance fields
.field callback:Lcn/leancloud/callback/GenericObjectCallback;


# direct methods
.method public constructor <init>(Lcn/leancloud/callback/GenericObjectCallback;)V
    .registers 2

    .line 8
    invoke-direct {p0}, Lcn/leancloud/callback/GenericObjectCallback;-><init>()V

    .line 9
    iput-object p1, p0, Lcn/leancloud/callback/GenericRetryCallback;->callback:Lcn/leancloud/callback/GenericObjectCallback;

    return-void
.end method


# virtual methods
.method public isRequestStatisticNeed()Z
    .registers 2

    .line 28
    iget-object v0, p0, Lcn/leancloud/callback/GenericRetryCallback;->callback:Lcn/leancloud/callback/GenericObjectCallback;

    invoke-virtual {v0}, Lcn/leancloud/callback/GenericObjectCallback;->isRequestStatisticNeed()Z

    move-result v0

    return v0
.end method

.method public onFailure(Ljava/lang/Throwable;Ljava/lang/String;)V
    .registers 4

    .line 21
    iget-object v0, p0, Lcn/leancloud/callback/GenericRetryCallback;->callback:Lcn/leancloud/callback/GenericObjectCallback;

    if-eqz v0, :cond_7

    .line 22
    invoke-virtual {v0, p1, p2}, Lcn/leancloud/callback/GenericObjectCallback;->onFailure(Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public onSuccess(Ljava/lang/String;Lcn/leancloud/LCException;)V
    .registers 4

    .line 14
    iget-object v0, p0, Lcn/leancloud/callback/GenericRetryCallback;->callback:Lcn/leancloud/callback/GenericObjectCallback;

    if-eqz v0, :cond_7

    .line 15
    invoke-virtual {v0, p1, p2}, Lcn/leancloud/callback/GenericObjectCallback;->onSuccess(Ljava/lang/String;Lcn/leancloud/LCException;)V

    :cond_7
    return-void
.end method
