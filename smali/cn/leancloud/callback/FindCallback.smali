###### Class cn.leancloud.callback.FindCallback (cn.leancloud.callback.FindCallback)
.class public abstract Lcn/leancloud/callback/FindCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "FindCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcn/leancloud/LCObject;",
        ">",
        "Lcn/leancloud/callback/LCCallback<",
        "Ljava/util/List<",
        "TT;>;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Lcn/leancloud/callback/LCCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract done(Ljava/util/List;Lcn/leancloud/LCException;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 8
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/FindCallback;->internalDone0(Ljava/util/List;Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected final internalDone0(Ljava/util/List;Lcn/leancloud/LCException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation

    .line 18
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/FindCallback;->done(Ljava/util/List;Lcn/leancloud/LCException;)V

    return-void
.end method
