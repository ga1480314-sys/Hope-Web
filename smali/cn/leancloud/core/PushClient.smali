###### Class cn.leancloud.core.PushClient (cn.leancloud.core.PushClient)
.class public Lcn/leancloud/core/PushClient;
.super Ljava/lang/Object;
.source "PushClient.java"


# instance fields
.field private asynchronized:Z

.field private defaultCreator:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

.field private service:Lcn/leancloud/service/PushService;


# direct methods
.method public constructor <init>(Lcn/leancloud/service/PushService;ZLcn/leancloud/core/AppConfiguration$SchedulerCreator;)V
    .registers 4

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p2, 0x0

    .line 15
    iput-boolean p2, p0, Lcn/leancloud/core/PushClient;->asynchronized:Z

    const/4 p2, 0x0

    .line 16
    iput-object p2, p0, Lcn/leancloud/core/PushClient;->defaultCreator:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    .line 19
    iput-object p1, p0, Lcn/leancloud/core/PushClient;->service:Lcn/leancloud/service/PushService;

    .line 20
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isAsynchronized()Z

    move-result p1

    iput-boolean p1, p0, Lcn/leancloud/core/PushClient;->asynchronized:Z

    .line 21
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultScheduler()Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/core/PushClient;->defaultCreator:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    .line 22
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getGlobalOkHttpClient()Lokhttp3/OkHttpClient;

    return-void
.end method

.method private wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 33
    :cond_4
    iget-boolean v0, p0, Lcn/leancloud/core/PushClient;->asynchronized:Z

    if-eqz v0, :cond_10

    .line 34
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 36
    :cond_10
    iget-object v0, p0, Lcn/leancloud/core/PushClient;->defaultCreator:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    if-eqz v0, :cond_1c

    .line 37
    invoke-interface {v0}, Lcn/leancloud/core/AppConfiguration$SchedulerCreator;->create()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 39
    :cond_1c
    new-instance v0, Lcn/leancloud/core/PushClient$1;

    invoke-direct {v0, p0}, Lcn/leancloud/core/PushClient$1;-><init>(Lcn/leancloud/core/PushClient;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->onErrorResumeNext(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public sendPushRequest(Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcn/leancloud/core/PushClient;->service:Lcn/leancloud/service/PushService;

    invoke-static {p1}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p1

    invoke-interface {v0, p1}, Lcn/leancloud/service/PushService;->sendPushRequest(Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/leancloud/core/PushClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.PushClient.AnonymousClass1 (cn.leancloud.core.PushClient$1)
.class Lcn/leancloud/core/PushClient$1;
.super Ljava/lang/Object;
.source "PushClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/PushClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/lang/Throwable;",
        "Lio/reactivex/ObservableSource;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/PushClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/PushClient;)V
    .registers 2

    .line 39
    iput-object p1, p0, Lcn/leancloud/core/PushClient$1;->this$0:Lcn/leancloud/core/PushClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Throwable;)Lio/reactivex/ObservableSource;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    invoke-static {p1}, Lcn/leancloud/utils/ErrorUtils;->propagateException(Ljava/lang/Throwable;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/PushClient$1;->apply(Ljava/lang/Throwable;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method
