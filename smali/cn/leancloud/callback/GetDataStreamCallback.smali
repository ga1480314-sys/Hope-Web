###### Class cn.leancloud.callback.GetDataStreamCallback (cn.leancloud.callback.GetDataStreamCallback)
.class public abstract Lcn/leancloud/callback/GetDataStreamCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "GetDataStreamCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcn/leancloud/callback/LCCallback<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Lcn/leancloud/callback/LCCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract done(Ljava/io/InputStream;Lcn/leancloud/LCException;)V
.end method

.method protected final internalDone0(Ljava/io/InputStream;Lcn/leancloud/LCException;)V
    .registers 3

    .line 11
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/GetDataStreamCallback;->done(Ljava/io/InputStream;Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 7
    check-cast p1, Ljava/io/InputStream;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/GetDataStreamCallback;->internalDone0(Ljava/io/InputStream;Lcn/leancloud/LCException;)V

    return-void
.end method
