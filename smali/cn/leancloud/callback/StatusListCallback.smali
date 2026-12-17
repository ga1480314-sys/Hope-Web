###### Class cn.leancloud.callback.StatusListCallback (cn.leancloud.callback.StatusListCallback)
.class public abstract Lcn/leancloud/callback/StatusListCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "StatusListCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcn/leancloud/callback/LCCallback<",
        "Ljava/util/List<",
        "Lcn/leancloud/LCStatus;",
        ">;>;"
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
            "Lcn/leancloud/LCStatus;",
            ">;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 8
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/StatusListCallback;->internalDone0(Ljava/util/List;Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected final internalDone0(Ljava/util/List;Lcn/leancloud/LCException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation

    .line 18
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/StatusListCallback;->done(Ljava/util/List;Lcn/leancloud/LCException;)V

    return-void
.end method
