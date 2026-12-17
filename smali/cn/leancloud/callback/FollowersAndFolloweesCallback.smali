###### Class cn.leancloud.callback.FollowersAndFolloweesCallback (cn.leancloud.callback.FollowersAndFolloweesCallback)
.class public abstract Lcn/leancloud/callback/FollowersAndFolloweesCallback;
.super Lcn/leancloud/callback/LCCallback;
.source "FollowersAndFolloweesCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcn/leancloud/LCObject;",
        ">",
        "Lcn/leancloud/callback/LCCallback<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Ljava/util/List<",
        "TT;>;>;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Lcn/leancloud/callback/LCCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract done(Ljava/util/Map;Lcn/leancloud/LCException;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "TT;>;>;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation
.end method

.method protected bridge synthetic internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 3

    .line 9
    check-cast p1, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/FollowersAndFolloweesCallback;->internalDone0(Ljava/util/Map;Lcn/leancloud/LCException;)V

    return-void
.end method

.method protected final internalDone0(Ljava/util/Map;Lcn/leancloud/LCException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "TT;>;>;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation

    .line 20
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/FollowersAndFolloweesCallback;->done(Ljava/util/Map;Lcn/leancloud/LCException;)V

    return-void
.end method
