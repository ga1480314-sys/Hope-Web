###### Class cn.leancloud.service.PushService (cn.leancloud.service.PushService)
.class public interface abstract Lcn/leancloud/service/PushService;
.super Ljava/lang/Object;
.source "PushService.java"


# virtual methods
.method public abstract sendPushRequest(Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .param p1    # Lcn/leancloud/json/JSONObject;
        .annotation runtime Lretrofit2/http/Body;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/POST;
        value = "/1.1/push"
    .end annotation
.end method
