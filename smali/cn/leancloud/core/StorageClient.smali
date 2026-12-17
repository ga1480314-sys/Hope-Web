###### Class cn.leancloud.core.StorageClient (cn.leancloud.core.StorageClient)
.class public Lcn/leancloud/core/StorageClient;
.super Ljava/lang/Object;
.source "StorageClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/core/StorageClient$QueryExecutor;
    }
.end annotation


# static fields
.field private static final CUSTOM_ENDPOINT_PREFIX:Ljava/lang/String; = "CUSTOM_ENDPOINT_"

.field private static LOGGER:Lcn/leancloud/LCLogger;


# instance fields
.field private apiService:Lcn/leancloud/service/APIService;

.field private asynchronized:Z

.field private currentUser:Lcn/leancloud/LCUser;

.field private defaultCreator:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

.field private queryResultCache:Lcn/leancloud/cache/QueryResultCache;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    const-class v0, Lcn/leancloud/core/StorageClient;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/core/StorageClient;->LOGGER:Lcn/leancloud/LCLogger;

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/service/APIService;ZLcn/leancloud/core/AppConfiguration$SchedulerCreator;)V
    .registers 6

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    const/4 v1, 0x0

    .line 35
    iput-boolean v1, p0, Lcn/leancloud/core/StorageClient;->asynchronized:Z

    .line 36
    iput-object v0, p0, Lcn/leancloud/core/StorageClient;->defaultCreator:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    .line 37
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v1

    iput-object v1, p0, Lcn/leancloud/core/StorageClient;->queryResultCache:Lcn/leancloud/cache/QueryResultCache;

    .line 38
    iput-object v0, p0, Lcn/leancloud/core/StorageClient;->currentUser:Lcn/leancloud/LCUser;

    .line 41
    iput-object p1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    .line 42
    iput-boolean p2, p0, Lcn/leancloud/core/StorageClient;->asynchronized:Z

    .line 43
    iput-object p3, p0, Lcn/leancloud/core/StorageClient;->defaultCreator:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    return-void
.end method

.method static synthetic access$000()Lcn/leancloud/LCLogger;
    .registers 1

    .line 30
    sget-object v0, Lcn/leancloud/core/StorageClient;->LOGGER:Lcn/leancloud/LCLogger;

    return-object v0
.end method

.method static synthetic access$100(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4

    .line 30
    invoke-direct {p0, p1, p2, p3}, Lcn/leancloud/core/StorageClient;->queryRemoteServer(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcn/leancloud/core/StorageClient;Lcn/leancloud/json/JSONObject;Lcn/leancloud/LCUser;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Lcn/leancloud/core/StorageClient;->attachLoginInfo(Lcn/leancloud/json/JSONObject;Lcn/leancloud/LCUser;)V

    return-void
.end method

.method private attachLoginInfo(Lcn/leancloud/json/JSONObject;Lcn/leancloud/LCUser;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Lcn/leancloud/json/JSONObject;",
            "TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_33

    if-nez p2, :cond_5

    goto :goto_33

    :cond_5
    const-string v0, "email"

    .line 444
    invoke-virtual {p1, v0}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 445
    invoke-virtual {p1, v0}, Lcn/leancloud/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcn/leancloud/LCUser;->setEmail(Ljava/lang/String;)V

    :cond_14
    const-string/jumbo v0, "username"

    .line 447
    invoke-virtual {p1, v0}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 448
    invoke-virtual {p1, v0}, Lcn/leancloud/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcn/leancloud/LCUser;->setUsername(Ljava/lang/String;)V

    :cond_24
    const-string v0, "mobilePhoneNumber"

    .line 450
    invoke-virtual {p1, v0}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 451
    invoke-virtual {p1, v0}, Lcn/leancloud/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcn/leancloud/LCUser;->setMobilePhoneNumber(Ljava/lang/String;)V

    :cond_33
    :goto_33
    return-void
.end method

.method private getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;
    .registers 2

    if-nez p1, :cond_1b

    .line 128
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isIncognitoMode()Z

    move-result p1

    if-nez p1, :cond_18

    invoke-static {}, Lcn/leancloud/LCUser;->currentUser()Lcn/leancloud/LCUser;

    move-result-object p1

    if-nez p1, :cond_f

    goto :goto_18

    .line 131
    :cond_f
    invoke-static {}, Lcn/leancloud/LCUser;->currentUser()Lcn/leancloud/LCUser;

    move-result-object p1

    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_18
    :goto_18
    const-string p1, ""

    return-object p1

    .line 134
    :cond_1b
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private queryRemoteServer(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/query/LCQueryResult;",
            ">;"
        }
    .end annotation

    .line 139
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "_User"

    .line 140
    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 141
    iget-object p2, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p2, p1, p3}, Lcn/leancloud/service/APIService;->queryUsers(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_17
    const-string v0, "_Blocklist"

    .line 142
    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 143
    iget-object p2, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p2, p1, p3}, Lcn/leancloud/service/APIService;->getBlockListOfFriend(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_2a
    const-string v0, "CUSTOM_ENDPOINT_"

    .line 144
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_43

    const/16 v0, 0x10

    .line 145
    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 146
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3}, Lcn/leancloud/service/APIService;->queryObjectsByCustomEndPoint(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 148
    :cond_43
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3}, Lcn/leancloud/service/APIService;->queryObjects(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method private wrapObservableInBackground(Lio/reactivex/Observable;)Lio/reactivex/Observable;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 90
    :cond_4
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    .line 91
    iget-boolean v1, p0, Lcn/leancloud/core/StorageClient;->asynchronized:Z

    if-eqz v1, :cond_10

    .line 92
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 94
    :cond_10
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public acceptFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendshipRequest;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/LCFriendshipRequest;",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendshipRequest;",
            ">;"
        }
    .end annotation

    .line 485
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 486
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    .line 487
    invoke-virtual {p2}, Lcn/leancloud/LCFriendshipRequest;->getObjectId()Ljava/lang/String;

    move-result-object v1

    .line 486
    invoke-interface {v0, p1, v1, p3}, Lcn/leancloud/service/APIService;->acceptFriendshipRequest(Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    if-nez p1, :cond_16

    const/4 p1, 0x0

    return-object p1

    .line 491
    :cond_16
    new-instance p3, Lcn/leancloud/core/StorageClient$18;

    invoke-direct {p3, p0, p2}, Lcn/leancloud/core/StorageClient$18;-><init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCFriendshipRequest;)V

    invoke-virtual {p1, p3}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public applyFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendshipRequest;",
            ">;"
        }
    .end annotation

    .line 470
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 471
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->applyFriendship(Ljava/lang/String;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    if-nez p1, :cond_12

    const/4 p1, 0x0

    return-object p1

    .line 475
    :cond_12
    new-instance p2, Lcn/leancloud/core/StorageClient$17;

    invoke-direct {p2, p0}, Lcn/leancloud/core/StorageClient$17;-><init>(Lcn/leancloud/core/StorageClient;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public batchSave(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;>;"
        }
    .end annotation

    .line 408
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 409
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->batchCreate(Ljava/lang/String;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public batchUpdate(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 417
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 418
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->batchUpdate(Ljava/lang/String;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public blockFriend(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 680
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 681
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->blockFriendByObjectId(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public callFunction(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 790
    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/core/StorageClient;->callFunction(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method callFunction(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;)Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 795
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 796
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3}, Lcn/leancloud/service/APIService;->cloudFunction(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    if-nez p1, :cond_12

    const/4 p1, 0x0

    return-object p1

    .line 800
    :cond_12
    new-instance p2, Lcn/leancloud/core/StorageClient$28;

    invoke-direct {p2, p0, p4, p5}, Lcn/leancloud/core/StorageClient$28;-><init>(Lcn/leancloud/core/StorageClient;ZLjava/lang/String;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public callFunctionWithCachePolicy(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcn/leancloud/LCQuery$CachePolicy;",
            "J",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 909
    invoke-static/range {p2 .. p3}, Lcn/leancloud/cache/QueryResultCache;->generateCachedKey(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v7

    .line 910
    new-instance v14, Lcn/leancloud/core/StorageClient$33;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object v3, v7

    move-wide/from16 v4, p5

    move-object/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Lcn/leancloud/core/StorageClient$33;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Class;)V

    new-instance v15, Lcn/leancloud/core/StorageClient$34;

    move-object v0, v15

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lcn/leancloud/core/StorageClient$34;-><init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;Ljava/lang/String;)V

    move-object/from16 v8, p0

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move-wide/from16 v12, p5

    invoke-virtual/range {v8 .. v15}, Lcn/leancloud/core/StorageClient;->executeCachedQuery(Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLcn/leancloud/core/StorageClient$QueryExecutor;Lcn/leancloud/core/StorageClient$QueryExecutor;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public callRPC(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/Observable;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 753
    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/core/StorageClient;->callRPC(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method callRPC(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;)Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Z",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 758
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 759
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3}, Lcn/leancloud/service/APIService;->cloudRPC(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    if-nez p1, :cond_12

    const/4 p1, 0x0

    return-object p1

    .line 763
    :cond_12
    new-instance p2, Lcn/leancloud/core/StorageClient$27;

    invoke-direct {p2, p0, p4, p5}, Lcn/leancloud/core/StorageClient$27;-><init>(Lcn/leancloud/core/StorageClient;ZLjava/lang/String;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public callRPCWithCachePolicy(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcn/leancloud/LCQuery$CachePolicy;",
            "J",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 870
    invoke-static/range {p2 .. p3}, Lcn/leancloud/cache/QueryResultCache;->generateCachedKey(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v7

    .line 871
    new-instance v14, Lcn/leancloud/core/StorageClient$31;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object v3, v7

    move-wide/from16 v4, p5

    move-object/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Lcn/leancloud/core/StorageClient$31;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Class;)V

    new-instance v15, Lcn/leancloud/core/StorageClient$32;

    move-object v0, v15

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lcn/leancloud/core/StorageClient$32;-><init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;Ljava/lang/String;)V

    move-object/from16 v8, p0

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move-wide/from16 v12, p5

    invoke-virtual/range {v8 .. v15}, Lcn/leancloud/core/StorageClient;->executeCachedQuery(Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLcn/leancloud/core/StorageClient$QueryExecutor;Lcn/leancloud/core/StorageClient$QueryExecutor;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public checkAuthenticated(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 518
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    const-string v1, "session_token"

    .line 519
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 520
    iget-object v1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v1, p1, v0}, Lcn/leancloud/service/APIService;->checkAuthenticated(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    if-nez p1, :cond_21

    const/4 p1, 0x0

    .line 522
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 524
    :cond_21
    new-instance v0, Lcn/leancloud/core/StorageClient$20;

    invoke-direct {v0, p0}, Lcn/leancloud/core/StorageClient$20;-><init>(Lcn/leancloud/core/StorageClient;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public cloudQuery(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/query/LCQueryResult;",
            ">;"
        }
    .end annotation

    .line 284
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 285
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->cloudQuery(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public createLeaderboard(Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1020
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1}, Lcn/leancloud/service/APIService;->createLeaderboard(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public createObject(Lcn/leancloud/LCUser;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Lcn/leancloud/json/JSONObject;",
            "Z",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 311
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object v1

    .line 312
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Lcn/leancloud/service/APIService;->createObject(Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    if-nez p1, :cond_16

    const/4 p1, 0x0

    return-object p1

    .line 317
    :cond_16
    new-instance p3, Lcn/leancloud/core/StorageClient$11;

    invoke-direct {p3, p0, p2}, Lcn/leancloud/core/StorageClient$11;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public createUserBySession(Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 536
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    const-string v1, "session_token"

    .line 537
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 538
    iget-object v1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v1, p1, v0}, Lcn/leancloud/service/APIService;->checkAuthenticated(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 539
    new-instance v0, Lcn/leancloud/core/StorageClient$21;

    invoke-direct {v0, p0, p2}, Lcn/leancloud/core/StorageClient$21;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public declineFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendshipRequest;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/LCFriendshipRequest;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendshipRequest;",
            ">;"
        }
    .end annotation

    .line 504
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 505
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-virtual {p2}, Lcn/leancloud/LCFriendshipRequest;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcn/leancloud/service/APIService;->declineFriendshipRequest(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 506
    new-instance v0, Lcn/leancloud/core/StorageClient$19;

    invoke-direct {v0, p0, p2}, Lcn/leancloud/core/StorageClient$19;-><init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCFriendshipRequest;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public deleteInboxStatus(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 748
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 749
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->deleteInboxStatus(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public deleteObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 304
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 305
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3, p4}, Lcn/leancloud/service/APIService;->deleteObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public deleteStatus(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 743
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 744
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->deleteStatus(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public deleteWholeObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 374
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 375
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3, p4}, Lcn/leancloud/service/APIService;->deleteWholeObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public destroyLeaderboard(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1057
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1}, Lcn/leancloud/service/APIService;->destroyLeaderboard(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/core/StorageClient$35;

    invoke-direct {v0, p0}, Lcn/leancloud/core/StorageClient$35;-><init>(Lcn/leancloud/core/StorageClient;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method executeCachedQuery(Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLcn/leancloud/core/StorageClient$QueryExecutor;Lcn/leancloud/core/StorageClient$QueryExecutor;)Lio/reactivex/Observable;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcn/leancloud/LCQuery$CachePolicy;",
            "J",
            "Lcn/leancloud/core/StorageClient$QueryExecutor;",
            "Lcn/leancloud/core/StorageClient$QueryExecutor;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 833
    sget-object p1, Lcn/leancloud/core/StorageClient$36;->$SwitchMap$cn$leancloud$LCQuery$CachePolicy:[I

    invoke-virtual {p3}, Lcn/leancloud/LCQuery$CachePolicy;->ordinal()I

    move-result p2

    aget p1, p1, p2

    const/4 p2, 0x1

    if-eq p1, p2, :cond_32

    const/4 p2, 0x2

    if-eq p1, p2, :cond_24

    const/4 p2, 0x4

    if-eq p1, p2, :cond_16

    .line 860
    invoke-interface {p7}, Lcn/leancloud/core/StorageClient$QueryExecutor;->executor()Lio/reactivex/Observable;

    move-result-object p1

    goto :goto_36

    .line 848
    :cond_16
    invoke-interface {p7}, Lcn/leancloud/core/StorageClient$QueryExecutor;->executor()Lio/reactivex/Observable;

    move-result-object p1

    .line 849
    new-instance p2, Lcn/leancloud/core/StorageClient$30;

    invoke-direct {p2, p0, p6}, Lcn/leancloud/core/StorageClient$30;-><init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/core/StorageClient$QueryExecutor;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->onErrorResumeNext(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    goto :goto_36

    .line 838
    :cond_24
    invoke-interface {p6}, Lcn/leancloud/core/StorageClient$QueryExecutor;->executor()Lio/reactivex/Observable;

    move-result-object p1

    .line 839
    new-instance p2, Lcn/leancloud/core/StorageClient$29;

    invoke-direct {p2, p0, p7}, Lcn/leancloud/core/StorageClient$29;-><init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/core/StorageClient$QueryExecutor;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->onErrorResumeNext(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    goto :goto_36

    .line 835
    :cond_32
    invoke-interface {p6}, Lcn/leancloud/core/StorageClient$QueryExecutor;->executor()Lio/reactivex/Observable;

    move-result-object p1

    :goto_36
    return-object p1
.end method

.method public fetchFile(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFile;",
            ">;"
        }
    .end annotation

    .line 379
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 380
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->fetchFile(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    if-nez p1, :cond_12

    const/4 p1, 0x0

    return-object p1

    .line 384
    :cond_12
    new-instance p2, Lcn/leancloud/core/StorageClient$14;

    invoke-direct {p2, p0}, Lcn/leancloud/core/StorageClient$14;-><init>(Lcn/leancloud/core/StorageClient;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public fetchLeaderboard(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1029
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1}, Lcn/leancloud/service/APIService;->fetchLeaderboard(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public fetchObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 106
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 107
    invoke-static {p4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 108
    iget-object p4, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p4, p1, p2, p3}, Lcn/leancloud/service/APIService;->fetchObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    goto :goto_1f

    .line 110
    :cond_15
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3, p4}, Lcn/leancloud/service/APIService;->fetchObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    :goto_1f
    if-nez p1, :cond_22

    return-object p1

    .line 115
    :cond_22
    new-instance p3, Lcn/leancloud/core/StorageClient$2;

    invoke-direct {p3, p0, p2}, Lcn/leancloud/core/StorageClient$2;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public fetchStatus(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 695
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 696
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->fetchSingleStatus(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public fileCallback(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 398
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 399
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->fileCallback(Ljava/lang/String;Lcn/leancloud/json/JSONObject;)Lretrofit2/Call;

    move-result-object p1

    invoke-interface {p1}, Lretrofit2/Call;->execute()Lretrofit2/Response;

    return-void
.end method

.method public followUser(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 638
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 639
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3, p4}, Lcn/leancloud/service/APIService;->followUser(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getCurrentUser()Lcn/leancloud/LCUser;
    .registers 2

    .line 51
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->currentUser:Lcn/leancloud/LCUser;

    return-object v0
.end method

.method public getEntityStatistics(Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    .line 1125
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1126
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "entityId is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_12
    const-string v0, ","

    .line 1128
    invoke-static {v0, p2}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    .line 1129
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->getEntityStatistics(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getFollowersAndFollowees(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 655
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 656
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->getFollowersAndFollowees(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getGroupStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    .line 1142
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1143
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "leaderboard type is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1145
    :cond_12
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 1146
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p2, "statistic name is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_25
    if-eqz p3, :cond_44

    .line 1148
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_2f

    goto :goto_44

    .line 1151
    :cond_2f
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "ids"

    .line 1152
    invoke-interface {v0, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1153
    iget-object p3, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p3, p1, p2, v0}, Lcn/leancloud/service/APIService;->queryGroupStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1149
    :cond_44
    :goto_44
    new-instance p1, Lcn/leancloud/LCStatisticResult;

    invoke-direct {p1}, Lcn/leancloud/LCStatisticResult;-><init>()V

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getInboxCount(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 738
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 739
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->getInboxCount(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getLeaderboardAroundInGroupResults(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/util/List;I)Lio/reactivex/Observable;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboardResult;",
            ">;"
        }
    .end annotation

    .line 1272
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9c

    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_9c

    :cond_e
    const-string/jumbo v0, "user"

    .line 1275
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 1276
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "only memberType of user is supported."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_23
    if-eqz p3, :cond_90

    .line 1278
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2c

    goto :goto_90

    :cond_2c
    const-string v0, ","

    .line 1281
    invoke-static {v0, p6}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p6

    .line 1282
    invoke-static {v0, p7}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p7

    .line 1283
    invoke-static {v0, p8}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p8

    .line 1284
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    if-lez p5, :cond_4a

    const-string v0, "maxResultsCount"

    .line 1286
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-interface {v4, v0, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1288
    :cond_4a
    invoke-static {p6}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_55

    const-string p5, "selectKeys"

    .line 1289
    invoke-interface {v4, p5, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1291
    :cond_55
    invoke-static {p7}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_60

    const-string p5, "includeKeys"

    .line 1292
    invoke-interface {v4, p5, p7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1294
    :cond_60
    invoke-static {p8}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_6b

    const-string p5, "includeStatistics"

    .line 1295
    invoke-interface {v4, p5, p8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6b
    const/4 p5, -0x1

    if-le p9, p5, :cond_78

    const-string/jumbo p5, "version"

    .line 1298
    invoke-static {p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    invoke-interface {v4, p5, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1300
    :cond_78
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    const-string p5, "ids"

    .line 1301
    invoke-interface {v5, p5, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1302
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p4

    invoke-interface/range {v0 .. v5}, Lcn/leancloud/service/APIService;->queryLeaderboardAroundInGroupResults(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1279
    :cond_90
    :goto_90
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "group user id is empty."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1273
    :cond_9c
    :goto_9c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "memberType or statisticName is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getLeaderboardAroundResults(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;Ljava/util/List;Ljava/util/List;I)Lio/reactivex/Observable;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboardResult;",
            ">;"
        }
    .end annotation

    .line 1238
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_70

    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_70

    :cond_d
    const-string v0, ","

    .line 1241
    invoke-static {v0, p6}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p6

    .line 1242
    invoke-static {v0, p7}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p7

    .line 1243
    invoke-static {v0, p8}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p8

    .line 1244
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-lez p4, :cond_2c

    const-string/jumbo v1, "startPosition"

    .line 1246
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {v0, v1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2c
    if-lez p5, :cond_37

    const-string p4, "maxResultsCount"

    .line 1249
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-interface {v0, p4, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1251
    :cond_37
    invoke-static {p6}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_42

    const-string p4, "selectKeys"

    .line 1252
    invoke-interface {v0, p4, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1254
    :cond_42
    invoke-static {p7}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_4d

    const-string p4, "includeKeys"

    .line 1255
    invoke-interface {v0, p4, p7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1257
    :cond_4d
    invoke-static {p8}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_58

    const-string p4, "includeStatistics"

    .line 1258
    invoke-interface {v0, p4, p8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_58
    const/4 p4, -0x1

    if-le p9, p4, :cond_65

    const-string/jumbo p4, "version"

    .line 1261
    invoke-static {p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-interface {v0, p4, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1263
    :cond_65
    iget-object p4, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p4, p1, p2, p3, v0}, Lcn/leancloud/service/APIService;->getLeaderboardAroundResults(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1239
    :cond_70
    :goto_70
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "memberType or statisticName is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getLeaderboardGroupResults(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IILjava/util/List;Ljava/util/List;Ljava/util/List;I)Lio/reactivex/Observable;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboardResult;",
            ">;"
        }
    .end annotation

    .line 1198
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a5

    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_a5

    :cond_e
    const-string/jumbo v0, "user"

    .line 1201
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 1202
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "only memberType of user is supported."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_23
    if-eqz p3, :cond_99

    .line 1204
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2c

    goto :goto_99

    :cond_2c
    const-string v0, ","

    .line 1207
    invoke-static {v0, p6}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p6

    .line 1208
    invoke-static {v0, p7}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p7

    .line 1209
    invoke-static {v0, p8}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p8

    .line 1210
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-lez p4, :cond_4b

    const-string/jumbo v1, "startPosition"

    .line 1212
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {v0, v1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4b
    if-lez p5, :cond_56

    const-string p4, "maxResultsCount"

    .line 1215
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-interface {v0, p4, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1217
    :cond_56
    invoke-static {p6}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_61

    const-string p4, "selectKeys"

    .line 1218
    invoke-interface {v0, p4, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1220
    :cond_61
    invoke-static {p7}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_6c

    const-string p4, "includeKeys"

    .line 1221
    invoke-interface {v0, p4, p7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1223
    :cond_6c
    invoke-static {p8}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_77

    const-string p4, "includeStatistics"

    .line 1224
    invoke-interface {v0, p4, p8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_77
    const/4 p4, -0x1

    if-le p9, p4, :cond_84

    const-string/jumbo p4, "version"

    .line 1227
    invoke-static {p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-interface {v0, p4, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1229
    :cond_84
    new-instance p4, Ljava/util/HashMap;

    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    const-string p5, "ids"

    .line 1230
    invoke-interface {p4, p5, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1231
    iget-object p3, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p3, p1, p2, v0, p4}, Lcn/leancloud/service/APIService;->queryLeaderboardGroupResults(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1205
    :cond_99
    :goto_99
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "group user id is empty."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1199
    :cond_a5
    :goto_a5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "memberType or statisticName is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getLeaderboardResults(Ljava/lang/String;Ljava/lang/String;IILjava/util/List;Ljava/util/List;Ljava/util/List;IZ)Lio/reactivex/Observable;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IZ)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboardResult;",
            ">;"
        }
    .end annotation

    .line 1161
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7c

    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_7c

    :cond_d
    const-string v0, ","

    .line 1164
    invoke-static {v0, p5}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p5

    .line 1165
    invoke-static {v0, p6}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p6

    .line 1166
    invoke-static {v0, p7}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p7

    .line 1167
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-lez p3, :cond_2c

    const-string/jumbo v1, "startPosition"

    .line 1169
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {v0, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2c
    if-lez p4, :cond_37

    const-string p3, "maxResultsCount"

    .line 1172
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {v0, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1174
    :cond_37
    invoke-static {p5}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_42

    const-string p3, "selectKeys"

    .line 1175
    invoke-interface {v0, p3, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1177
    :cond_42
    invoke-static {p6}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_4d

    const-string p3, "includeKeys"

    .line 1178
    invoke-interface {v0, p3, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1180
    :cond_4d
    invoke-static {p7}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_58

    const-string p3, "includeStatistics"

    .line 1181
    invoke-interface {v0, p3, p7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_58
    const/4 p3, -0x1

    if-le p8, p3, :cond_65

    const-string/jumbo p3, "version"

    .line 1184
    invoke-static {p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {v0, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_65
    if-eqz p9, :cond_71

    const/4 p3, 0x1

    .line 1187
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string p4, "count"

    invoke-interface {v0, p4, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1189
    :cond_71
    iget-object p3, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p3, p1, p2, v0}, Lcn/leancloud/service/APIService;->getLeaderboardResults(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1162
    :cond_7c
    :goto_7c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "memberType or statisticName is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getObjectStatistics(Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    .line 1133
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1134
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "objectId is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_12
    const-string v0, ","

    .line 1136
    invoke-static {v0, p2}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    .line 1137
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->getObjectStatistics(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getServerTime()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCDate;",
            ">;"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0}, Lcn/leancloud/service/APIService;->currentTimeMillis()Lio/reactivex/Observable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public getUserStatistics(Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    .line 1117
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1118
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p2, "userObjectId is invalid."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_13
    const-string v0, ","

    .line 1120
    invoke-static {v0, p2}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    .line 1121
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->getUserStatistics(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getWholeObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 368
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 369
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3, p4}, Lcn/leancloud/service/APIService;->getWholeObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public hasCachedResult(Ljava/lang/String;Ljava/util/Map;J)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;J)Z"
        }
    .end annotation

    .line 123
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcn/leancloud/cache/QueryResultCache;->hasCachedResult(Ljava/lang/String;Ljava/util/Map;J)Z

    move-result p1

    return p1
.end method

.method public logIn(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Lcn/leancloud/json/JSONObject;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 455
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1}, Lcn/leancloud/service/APIService;->login(Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object v0

    if-nez v0, :cond_e

    const/4 p1, 0x0

    return-object p1

    .line 459
    :cond_e
    new-instance v1, Lcn/leancloud/core/StorageClient$16;

    invoke-direct {v1, p0, p2, p1}, Lcn/leancloud/core/StorageClient$16;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/Class;Lcn/leancloud/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public newUploadToken(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/upload/FileUploadToken;",
            ">;"
        }
    .end annotation

    .line 393
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 394
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->createUploadToken(Ljava/lang/String;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservableInBackground(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public postStatus(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 690
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 691
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->postStatus(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public queryCount(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 290
    invoke-direct {p0, p1, p2, p3}, Lcn/leancloud/core/StorageClient;->queryRemoteServer(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 294
    :cond_8
    new-instance p2, Lcn/leancloud/core/StorageClient$10;

    invoke-direct {p2, p0}, Lcn/leancloud/core/StorageClient$10;-><init>(Lcn/leancloud/core/StorageClient;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public queryFriendship(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCFriendship;",
            ">;>;"
        }
    .end annotation

    .line 660
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 661
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    .line 662
    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->getFriends(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/core/StorageClient$24;

    invoke-direct {p2, p0}, Lcn/leancloud/core/StorageClient$24;-><init>(Lcn/leancloud/core/StorageClient;)V

    .line 663
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 661
    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public queryInbox(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;>;"
        }
    .end annotation

    .line 719
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 720
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->queryInbox(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/core/StorageClient$26;

    invoke-direct {p2, p0}, Lcn/leancloud/core/StorageClient$26;-><init>(Lcn/leancloud/core/StorageClient;)V

    .line 721
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 720
    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public queryObjects(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;J)Lio/reactivex/Observable;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcn/leancloud/LCQuery$CachePolicy;",
            "J)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;>;"
        }
    .end annotation

    move-object v7, p0

    move-object v2, p1

    move-object/from16 v5, p2

    move-object/from16 v0, p3

    move-object/from16 v4, p4

    .line 184
    invoke-static {v5, v4}, Lcn/leancloud/cache/QueryResultCache;->generateKeyForQueryCondition(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v6

    if-eqz v0, :cond_26

    .line 188
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_15

    goto :goto_26

    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "CUSTOM_ENDPOINT_"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto :goto_27

    :cond_26
    :goto_26
    move-object v3, v5

    .line 190
    :goto_27
    sget-object v0, Lcn/leancloud/core/StorageClient$36;->$SwitchMap$cn$leancloud$LCQuery$CachePolicy:[I

    invoke-virtual/range {p5 .. p5}, Lcn/leancloud/LCQuery$CachePolicy;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b8

    const/4 v1, 0x2

    if-eq v0, v1, :cond_94

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6f

    const/4 v1, 0x4

    if-eq v0, v1, :cond_4c

    .line 263
    invoke-direct {p0, p1, v3, v4}, Lcn/leancloud/core/StorageClient;->queryRemoteServer(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object v0

    if-eqz v0, :cond_6d

    .line 265
    new-instance v1, Lcn/leancloud/core/StorageClient$9;

    invoke-direct {v1, p0, v5, v6}, Lcn/leancloud/core/StorageClient$9;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    goto/16 :goto_cc

    .line 238
    :cond_4c
    invoke-direct {p0, p1, v3, v4}, Lcn/leancloud/core/StorageClient;->queryRemoteServer(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object v0

    if-eqz v0, :cond_6d

    .line 240
    new-instance v1, Lcn/leancloud/core/StorageClient$8;

    invoke-direct {v1, p0, v5, v6}, Lcn/leancloud/core/StorageClient$8;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v6

    new-instance v8, Lcn/leancloud/core/StorageClient$7;

    move-object v0, v8

    move-object v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-wide/from16 v4, p6

    invoke-direct/range {v0 .. v5}, Lcn/leancloud/core/StorageClient$7;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/util/Map;J)V

    .line 251
    invoke-virtual {v6, v8}, Lio/reactivex/Observable;->onErrorResumeNext(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    goto :goto_cc

    :cond_6d
    const/4 v0, 0x0

    goto :goto_cc

    .line 219
    :cond_6f
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v8

    const/4 v13, 0x1

    move-object/from16 v9, p2

    move-object/from16 v10, p4

    move-wide/from16 v11, p6

    .line 220
    invoke-virtual/range {v8 .. v13}, Lcn/leancloud/cache/QueryResultCache;->getCacheResult(Ljava/lang/String;Ljava/util/Map;JZ)Lio/reactivex/Observable;

    move-result-object v0

    .line 221
    invoke-direct {p0, p1, v3, v4}, Lcn/leancloud/core/StorageClient;->queryRemoteServer(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcn/leancloud/core/StorageClient$6;

    invoke-direct {v2, p0, v5, v6}, Lcn/leancloud/core/StorageClient$6;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v1

    .line 235
    invoke-static {v0, v1}, Lio/reactivex/Observable;->concat(Lio/reactivex/ObservableSource;Lio/reactivex/ObservableSource;)Lio/reactivex/Observable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/leancloud/core/StorageClient;->wrapObservableNoResume(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object v0

    goto :goto_cc

    .line 197
    :cond_94
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v8

    const/4 v13, 0x0

    move-object/from16 v9, p2

    move-object/from16 v10, p4

    move-wide/from16 v11, p6

    invoke-virtual/range {v8 .. v13}, Lcn/leancloud/cache/QueryResultCache;->getCacheResult(Ljava/lang/String;Ljava/util/Map;JZ)Lio/reactivex/Observable;

    move-result-object v0

    .line 196
    invoke-virtual {p0, v0}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object v8

    new-instance v9, Lcn/leancloud/core/StorageClient$5;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v4, p4

    move-object/from16 v5, p2

    invoke-direct/range {v0 .. v6}, Lcn/leancloud/core/StorageClient$5;-><init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    invoke-virtual {v8, v9}, Lio/reactivex/Observable;->onErrorResumeNext(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    goto :goto_cc

    .line 193
    :cond_b8
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    const/4 v6, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-wide/from16 v3, p6

    move v5, v6

    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/cache/QueryResultCache;->getCacheResult(Ljava/lang/String;Ljava/util/Map;JZ)Lio/reactivex/Observable;

    move-result-object v0

    .line 192
    invoke-virtual {p0, v0}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object v0

    :goto_cc
    return-object v0
.end method

.method public queryStatus(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;>;"
        }
    .end annotation

    .line 700
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 701
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->fetchStatuses(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/core/StorageClient$25;

    invoke-direct {p2, p0}, Lcn/leancloud/core/StorageClient$25;-><init>(Lcn/leancloud/core/StorageClient;)V

    .line 702
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 701
    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public refreshSessionToken(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 551
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcn/leancloud/service/APIService;->refreshSessionToken(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/core/StorageClient$22;

    invoke-direct {v1, p0, p1}, Lcn/leancloud/core/StorageClient$22;-><init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public requestCaptcha(Lcn/leancloud/sms/LCCaptchaOption;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/sms/LCCaptchaOption;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/sms/LCCaptchaDigest;",
            ">;"
        }
    .end annotation

    .line 961
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-virtual {p1}, Lcn/leancloud/sms/LCCaptchaOption;->getRequestParam()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Lcn/leancloud/service/APIService;->requestCaptcha(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public requestEmailVerify(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 582
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "email"

    .line 583
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 584
    iget-object p1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p1, v0}, Lcn/leancloud/service/APIService;->requestEmailVerify(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public requestLoginSmsCode(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 601
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "mobilePhoneNumber"

    .line 602
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 603
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_16

    const-string/jumbo p1, "validate_token"

    .line 604
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 606
    :cond_16
    iget-object p1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p1, v0}, Lcn/leancloud/service/APIService;->requestLoginSmsCode(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public requestMobilePhoneVerify(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 588
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "mobilePhoneNumber"

    .line 589
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_16

    const-string/jumbo p1, "validate_token"

    .line 591
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 593
    :cond_16
    iget-object p1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p1, v0}, Lcn/leancloud/service/APIService;->requestMobilePhoneVerify(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public requestResetPassword(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 567
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "email"

    .line 568
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 569
    iget-object p1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p1, v0}, Lcn/leancloud/service/APIService;->requestResetPassword(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public requestResetPasswordBySmsCode(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 573
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "mobilePhoneNumber"

    .line 574
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 575
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_16

    const-string/jumbo p1, "validate_token"

    .line 576
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 578
    :cond_16
    iget-object p1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p1, v0}, Lcn/leancloud/service/APIService;->requestResetPasswordBySmsCode(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public requestSMSCode(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    const-string v0, "mobilePhoneNumber"

    .line 975
    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 976
    iget-object p1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p1, p2}, Lcn/leancloud/service/APIService;->requestSMSCode(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public requestSMSCodeForUpdatingPhoneNumber(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    const-string v0, "mobilePhoneNumber"

    .line 980
    invoke-interface {p3, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 981
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 982
    iget-object p2, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p2, p1, p3}, Lcn/leancloud/service/APIService;->requestSMSCodeForUpdatingPhoneNumber(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public resetLeaderboard(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1048
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1}, Lcn/leancloud/service/APIService;->resetLeaderboard(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public resetPasswordBySmsCode(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 610
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "password"

    .line 611
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 612
    iget-object p2, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p2, p1, v0}, Lcn/leancloud/service/APIService;->resetPasswordBySmsCode(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public retrieveShortToken(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 563
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1}, Lcn/leancloud/service/APIService;->retrieveShortToken(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public saveObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcn/leancloud/json/JSONObject;",
            "Z",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 328
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object v1

    .line 329
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    invoke-interface/range {v0 .. v6}, Lcn/leancloud/service/APIService;->updateObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    if-nez p1, :cond_17

    const/4 p1, 0x0

    return-object p1

    .line 334
    :cond_17
    new-instance p3, Lcn/leancloud/core/StorageClient$12;

    invoke-direct {p3, p0, p2}, Lcn/leancloud/core/StorageClient$12;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public saveWholeObject(Lcn/leancloud/LCUser;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcn/leancloud/json/JSONObject;",
            "Z",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "TE;>;"
        }
    .end annotation

    .line 346
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object v1

    .line 348
    invoke-static {p4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_19

    .line 349
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    move-object v2, p3

    move-object v3, p5

    move v4, p6

    move-object v5, p7

    invoke-interface/range {v0 .. v5}, Lcn/leancloud/service/APIService;->saveWholeObject(Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    goto :goto_28

    .line 351
    :cond_19
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move v5, p6

    move-object v6, p7

    invoke-interface/range {v0 .. v6}, Lcn/leancloud/service/APIService;->saveWholeObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    :goto_28
    if-nez p1, :cond_2c

    const/4 p1, 0x0

    return-object p1

    .line 358
    :cond_2c
    new-instance p3, Lcn/leancloud/core/StorageClient$13;

    invoke-direct {p3, p0, p2}, Lcn/leancloud/core/StorageClient$13;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/Class;)V

    invoke-virtual {p1, p3}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public search(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/search/LCSearchResponse;",
            ">;"
        }
    .end annotation

    .line 1006
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 1007
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->search(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public setCurrentUser(Lcn/leancloud/LCUser;)V
    .registers 2

    .line 47
    iput-object p1, p0, Lcn/leancloud/core/StorageClient;->currentUser:Lcn/leancloud/LCUser;

    return-void
.end method

.method public signUp(Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 423
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1}, Lcn/leancloud/service/APIService;->signup(Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public signUpOrLoginByMobilephone(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Lcn/leancloud/json/JSONObject;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 429
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1}, Lcn/leancloud/service/APIService;->signupByMobilePhone(Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/core/StorageClient$15;

    invoke-direct {v1, p0, p2, p1}, Lcn/leancloud/core/StorageClient$15;-><init>(Lcn/leancloud/core/StorageClient;Ljava/lang/Class;Lcn/leancloud/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public signUpWithFlag(Lcn/leancloud/json/JSONObject;Z)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/json/JSONObject;",
            "Z)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 426
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->signup(Lcn/leancloud/json/JSONObject;Z)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public strictlyQueryUsers(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCUser;",
            ">;>;"
        }
    .end annotation

    .line 155
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 156
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->strictlyQueryUsers(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/core/StorageClient$4;

    invoke-direct {p2, p0}, Lcn/leancloud/core/StorageClient$4;-><init>(Lcn/leancloud/core/StorageClient;)V

    .line 157
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/core/StorageClient$3;

    invoke-direct {p2, p0}, Lcn/leancloud/core/StorageClient$3;-><init>(Lcn/leancloud/core/StorageClient;)V

    .line 168
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public unblockFriend(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 685
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 686
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->unblockFriendByObjectId(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public unfollowUser(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 644
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 645
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3}, Lcn/leancloud/service/APIService;->unfollowUser(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public updateEntityStatistics(Ljava/lang/String;Ljava/util/List;Z)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;Z)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    .line 1106
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1107
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "entityId is invalid."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_12
    if-eqz p2, :cond_27

    .line 1109
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1c

    goto :goto_27

    .line 1113
    :cond_1c
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3}, Lcn/leancloud/service/APIService;->updateEntityStatistics(Ljava/lang/String;Ljava/util/List;I)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1110
    :cond_27
    :goto_27
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "params is invalid."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public updateFriendship(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendship;",
            ">;"
        }
    .end annotation

    .line 650
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 651
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3, p4}, Lcn/leancloud/service/APIService;->updateFriendship(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public updateLeaderboard(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1039
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2}, Lcn/leancloud/service/APIService;->updateLeaderboard(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public updateObjectStatistics(Ljava/lang/String;Ljava/util/List;Z)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;Z)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    .line 1093
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1094
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "objectId is invalid."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_12
    if-eqz p2, :cond_27

    .line 1096
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1c

    goto :goto_27

    .line 1100
    :cond_1c
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1, p2, p3}, Lcn/leancloud/service/APIService;->updateObjectStatistics(Ljava/lang/String;Ljava/util/List;I)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1097
    :cond_27
    :goto_27
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "params is invalid."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public updatePassword(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_f

    .line 617
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p2, "user is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 619
    :cond_f
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_47

    invoke-static {p3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_47

    :cond_1c
    const/4 v0, 0x0

    .line 622
    invoke-static {v0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object v0

    const-string v1, "old_password"

    .line 623
    invoke-virtual {v0, v1, p2}, Lcn/leancloud/json/JSONObject;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "new_password"

    .line 624
    invoke-virtual {v0, p2, p3}, Lcn/leancloud/json/JSONObject;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 625
    iget-object p2, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, p3, v1, v0}, Lcn/leancloud/service/APIService;->updatePassword(Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p2

    new-instance p3, Lcn/leancloud/core/StorageClient$23;

    invoke-direct {p3, p0, p1}, Lcn/leancloud/core/StorageClient$23;-><init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;)V

    .line 626
    invoke-virtual {p2, p3}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 625
    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 620
    :cond_47
    :goto_47
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "old password or new password is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public updateUserStatistics(Lcn/leancloud/LCUser;Ljava/util/List;Z)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;Z)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_f

    .line 1076
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p2, "user is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_f
    if-eqz p2, :cond_3d

    .line 1078
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_19

    goto :goto_3d

    .line 1081
    :cond_19
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object v0

    .line 1083
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->isAuthenticated()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 1084
    iget-object p1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p1, v0, p2, p3}, Lcn/leancloud/service/APIService;->updateAuthenticatedUserStatistics(Ljava/lang/String;Ljava/util/List;I)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1086
    :cond_2e
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2, p3}, Lcn/leancloud/service/APIService;->updateUserStatistics(Ljava/lang/String;Ljava/util/List;I)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1079
    :cond_3d
    :goto_3d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "params is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public verifyCaptcha(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/sms/LCCaptchaValidateResult;",
            ">;"
        }
    .end annotation

    .line 965
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_28

    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_28

    .line 968
    :cond_d
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    const-string v1, "captcha_code"

    .line 969
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "captcha_token"

    .line 970
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 971
    iget-object p1, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p1, v0}, Lcn/leancloud/service/APIService;->verifyCaptcha(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 966
    :cond_28
    :goto_28
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "code or token is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public verifyMobilePhone(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 597
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {v0, p1}, Lcn/leancloud/service/APIService;->verifyMobilePhone(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public verifySMSCode(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 986
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_23

    .line 989
    :cond_d
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    const-string v1, "mobilePhoneNumber"

    .line 990
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 991
    iget-object p2, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p2, p1, v0}, Lcn/leancloud/service/APIService;->verifySMSCode(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 987
    :cond_23
    :goto_23
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "code or mobilePhone is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public verifySMSCodeForUpdatingPhoneNumber(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 995
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2c

    invoke-static {p3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_2c

    .line 998
    :cond_d
    invoke-direct {p0, p1}, Lcn/leancloud/core/StorageClient;->getSessionToken(Lcn/leancloud/LCUser;)Ljava/lang/String;

    move-result-object p1

    .line 999
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    const-string v1, "mobilePhoneNumber"

    .line 1000
    invoke-interface {v0, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p3, "code"

    .line 1001
    invoke-interface {v0, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1002
    iget-object p2, p0, Lcn/leancloud/core/StorageClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-interface {p2, p1, v0}, Lcn/leancloud/service/APIService;->verifySMSCodeForUpdatingPhoneNumber(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 996
    :cond_2c
    :goto_2c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "code or mobilePhone is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 58
    :cond_4
    iget-boolean v0, p0, Lcn/leancloud/core/StorageClient;->asynchronized:Z

    if-eqz v0, :cond_10

    .line 59
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 61
    :cond_10
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->defaultCreator:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    if-eqz v0, :cond_1c

    .line 62
    invoke-interface {v0}, Lcn/leancloud/core/AppConfiguration$SchedulerCreator;->create()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 64
    :cond_1c
    new-instance v0, Lcn/leancloud/core/StorageClient$1;

    invoke-direct {v0, p0}, Lcn/leancloud/core/StorageClient$1;-><init>(Lcn/leancloud/core/StorageClient;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->onErrorResumeNext(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public wrapObservableNoResume(Lio/reactivex/Observable;)Lio/reactivex/Observable;
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 77
    :cond_4
    iget-boolean v0, p0, Lcn/leancloud/core/StorageClient;->asynchronized:Z

    if-eqz v0, :cond_10

    .line 78
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 80
    :cond_10
    iget-object v0, p0, Lcn/leancloud/core/StorageClient;->defaultCreator:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    if-eqz v0, :cond_1c

    .line 81
    invoke-interface {v0}, Lcn/leancloud/core/AppConfiguration$SchedulerCreator;->create()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    :cond_1c
    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass1 (cn.leancloud.core.StorageClient$1)
.class Lcn/leancloud/core/StorageClient$1;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;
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
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$1;->this$0:Lcn/leancloud/core/StorageClient;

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

    .line 67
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

    .line 64
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$1;->apply(Ljava/lang/Throwable;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass10 (cn.leancloud.core.StorageClient$10)
.class Lcn/leancloud/core/StorageClient$10;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->queryCount(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/query/LCQueryResult;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 294
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$10;->this$0:Lcn/leancloud/core/StorageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/query/LCQueryResult;)Ljava/lang/Integer;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 296
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoke within StorageClient.queryCount(). result:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", return:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 297
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getCount()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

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

    .line 294
    check-cast p1, Lcn/leancloud/query/LCQueryResult;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$10;->apply(Lcn/leancloud/query/LCQueryResult;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass11 (cn.leancloud.core.StorageClient$11)
.class Lcn/leancloud/core/StorageClient$11;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->createObject(Lcn/leancloud/LCUser;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$className:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;)V
    .registers 3

    .line 317
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$11;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$11;->val$className:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 4

    .line 319
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 320
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$11;->val$className:Ljava/lang/String;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/String;)Lcn/leancloud/LCObject;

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

    .line 317
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$11;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass12 (cn.leancloud.core.StorageClient$12)
.class Lcn/leancloud/core/StorageClient$12;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->saveObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$className:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;)V
    .registers 3

    .line 334
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$12;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$12;->val$className:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 5

    .line 336
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "saveObject finished. intermediaObj="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", convert to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/leancloud/core/StorageClient$12;->val$className:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 337
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$12;->val$className:Ljava/lang/String;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/String;)Lcn/leancloud/LCObject;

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

    .line 334
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$12;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass13 (cn.leancloud.core.StorageClient$13)
.class Lcn/leancloud/core/StorageClient$13;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->saveWholeObject(Lcn/leancloud/LCUser;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$clazz:Ljava/lang/Class;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/Class;)V
    .registers 3

    .line 358
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$13;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$13;->val$clazz:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCObject;",
            ")TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 361
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$13;->val$clazz:Ljava/lang/Class;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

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

    .line 358
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$13;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass14 (cn.leancloud.core.StorageClient$14)
.class Lcn/leancloud/core/StorageClient$14;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->fetchFile(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCFile;",
        "Lcn/leancloud/LCFile;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 384
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$14;->this$0:Lcn/leancloud/core/StorageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCFile;)Lcn/leancloud/LCFile;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "_File"

    .line 386
    invoke-virtual {p1, v0}, Lcn/leancloud/LCFile;->setClassName(Ljava/lang/String;)V

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 384
    check-cast p1, Lcn/leancloud/LCFile;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$14;->apply(Lcn/leancloud/LCFile;)Lcn/leancloud/LCFile;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass15 (cn.leancloud.core.StorageClient$15)
.class Lcn/leancloud/core/StorageClient$15;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->signUpOrLoginByMobilephone(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCUser;",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$clazz:Ljava/lang/Class;

.field final synthetic val$data:Lcn/leancloud/json/JSONObject;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/Class;Lcn/leancloud/json/JSONObject;)V
    .registers 4

    .line 429
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$15;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$15;->val$clazz:Ljava/lang/Class;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$15;->val$data:Lcn/leancloud/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 432
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$15;->val$clazz:Ljava/lang/Class;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCUser;

    .line 433
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$15;->this$0:Lcn/leancloud/core/StorageClient;

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$15;->val$data:Lcn/leancloud/json/JSONObject;

    invoke-static {v0, v1, p1}, Lcn/leancloud/core/StorageClient;->access$200(Lcn/leancloud/core/StorageClient;Lcn/leancloud/json/JSONObject;Lcn/leancloud/LCUser;)V

    const/4 v0, 0x1

    .line 434
    invoke-static {p1, v0}, Lcn/leancloud/LCUser;->changeCurrentUser(Lcn/leancloud/LCUser;Z)V

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 429
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$15;->apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass16 (cn.leancloud.core.StorageClient$16)
.class Lcn/leancloud/core/StorageClient$16;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->logIn(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCUser;",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$clazz:Ljava/lang/Class;

.field final synthetic val$data:Lcn/leancloud/json/JSONObject;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/Class;Lcn/leancloud/json/JSONObject;)V
    .registers 4

    .line 459
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$16;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$16;->val$clazz:Ljava/lang/Class;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$16;->val$data:Lcn/leancloud/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 461
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$16;->val$clazz:Ljava/lang/Class;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCUser;

    .line 462
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$16;->this$0:Lcn/leancloud/core/StorageClient;

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$16;->val$data:Lcn/leancloud/json/JSONObject;

    invoke-static {v0, v1, p1}, Lcn/leancloud/core/StorageClient;->access$200(Lcn/leancloud/core/StorageClient;Lcn/leancloud/json/JSONObject;Lcn/leancloud/LCUser;)V

    const/4 v0, 0x1

    .line 463
    invoke-static {p1, v0}, Lcn/leancloud/LCUser;->changeCurrentUser(Lcn/leancloud/LCUser;Z)V

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 459
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$16;->apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass17 (cn.leancloud.core.StorageClient$17)
.class Lcn/leancloud/core/StorageClient$17;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->applyFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "Lcn/leancloud/LCFriendshipRequest;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 475
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$17;->this$0:Lcn/leancloud/core/StorageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCFriendshipRequest;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 478
    const-class v0, Lcn/leancloud/LCFriendshipRequest;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCFriendshipRequest;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 475
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$17;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCFriendshipRequest;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass18 (cn.leancloud.core.StorageClient$18)
.class Lcn/leancloud/core/StorageClient$18;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->acceptFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendshipRequest;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "Lcn/leancloud/LCFriendshipRequest;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$request:Lcn/leancloud/LCFriendshipRequest;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCFriendshipRequest;)V
    .registers 3

    .line 491
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$18;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$18;->val$request:Lcn/leancloud/LCFriendshipRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCFriendshipRequest;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 494
    const-class v0, Lcn/leancloud/LCFriendshipRequest;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCFriendshipRequest;

    .line 495
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$18;->val$request:Lcn/leancloud/LCFriendshipRequest;

    invoke-virtual {v0}, Lcn/leancloud/LCFriendshipRequest;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v0

    const-string/jumbo v1, "status"

    const-string v2, "accepted"

    invoke-interface {v0, v1, v2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 496
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$18;->val$request:Lcn/leancloud/LCFriendshipRequest;

    invoke-virtual {v0}, Lcn/leancloud/LCFriendshipRequest;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v0

    const-string/jumbo v1, "updatedAt"

    invoke-virtual {p1}, Lcn/leancloud/LCFriendshipRequest;->getUpdatedAtString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 497
    iget-object p1, p0, Lcn/leancloud/core/StorageClient$18;->val$request:Lcn/leancloud/LCFriendshipRequest;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 491
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$18;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCFriendshipRequest;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass19 (cn.leancloud.core.StorageClient$19)
.class Lcn/leancloud/core/StorageClient$19;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->declineFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendshipRequest;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "Lcn/leancloud/LCFriendshipRequest;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$request:Lcn/leancloud/LCFriendshipRequest;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCFriendshipRequest;)V
    .registers 3

    .line 506
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$19;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$19;->val$request:Lcn/leancloud/LCFriendshipRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCFriendshipRequest;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 509
    const-class v0, Lcn/leancloud/LCFriendshipRequest;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCFriendshipRequest;

    .line 510
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$19;->val$request:Lcn/leancloud/LCFriendshipRequest;

    invoke-virtual {v0}, Lcn/leancloud/LCFriendshipRequest;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v0

    const-string/jumbo v1, "status"

    const-string v2, "declined"

    invoke-interface {v0, v1, v2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$19;->val$request:Lcn/leancloud/LCFriendshipRequest;

    invoke-virtual {v0}, Lcn/leancloud/LCFriendshipRequest;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v0

    const-string/jumbo v1, "updatedAt"

    invoke-virtual {p1}, Lcn/leancloud/LCFriendshipRequest;->getUpdatedAtString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    iget-object p1, p0, Lcn/leancloud/core/StorageClient$19;->val$request:Lcn/leancloud/LCFriendshipRequest;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 506
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$19;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCFriendshipRequest;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass2 (cn.leancloud.core.StorageClient$2)
.class Lcn/leancloud/core/StorageClient$2;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->fetchObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$className:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;)V
    .registers 3

    .line 115
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$2;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$2;->val$className:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$2;->val$className:Ljava/lang/String;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/String;)Lcn/leancloud/LCObject;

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

    .line 115
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$2;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass20 (cn.leancloud.core.StorageClient$20)
.class Lcn/leancloud/core/StorageClient$20;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->checkAuthenticated(Ljava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCUser;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 524
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$20;->this$0:Lcn/leancloud/core/StorageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCUser;)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    .line 527
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_8
    const/4 p1, 0x0

    .line 529
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 524
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$20;->apply(Lcn/leancloud/LCUser;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass21 (cn.leancloud.core.StorageClient$21)
.class Lcn/leancloud/core/StorageClient$21;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->createUserBySession(Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCUser;",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$clazz:Ljava/lang/Class;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/Class;)V
    .registers 3

    .line 539
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$21;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$21;->val$clazz:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p1, :cond_d

    .line 542
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object p1

    const-string v0, "The mapper function returned a null value."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->e(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 545
    :cond_d
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$21;->val$clazz:Ljava/lang/Class;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCUser;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 539
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$21;->apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass22 (cn.leancloud.core.StorageClient$22)
.class Lcn/leancloud/core/StorageClient$22;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->refreshSessionToken(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCUser;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$user:Lcn/leancloud/LCUser;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;)V
    .registers 3

    .line 551
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$22;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$22;->val$user:Lcn/leancloud/LCUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCUser;)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_1b

    .line 553
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 554
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$22;->val$user:Lcn/leancloud/LCUser;

    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCUser;->internalChangeSessionToken(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 555
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_1b
    const/4 p1, 0x0

    .line 557
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 551
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$22;->apply(Lcn/leancloud/LCUser;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass23 (cn.leancloud.core.StorageClient$23)
.class Lcn/leancloud/core/StorageClient$23;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->updatePassword(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCUser;",
        "Lcn/leancloud/types/LCNull;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$user:Lcn/leancloud/LCUser;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;)V
    .registers 3

    .line 626
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$23;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$23;->val$user:Lcn/leancloud/LCUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCUser;)Lcn/leancloud/types/LCNull;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_b

    .line 629
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$23;->val$user:Lcn/leancloud/LCUser;

    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCUser;->internalChangeSessionToken(Ljava/lang/String;)V

    .line 631
    :cond_b
    new-instance p1, Lcn/leancloud/types/LCNull;

    invoke-direct {p1}, Lcn/leancloud/types/LCNull;-><init>()V

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 626
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$23;->apply(Lcn/leancloud/LCUser;)Lcn/leancloud/types/LCNull;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass24 (cn.leancloud.core.StorageClient$24)
.class Lcn/leancloud/core/StorageClient$24;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->queryFriendship(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/query/LCQueryResult;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCFriendship;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 663
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$24;->this$0:Lcn/leancloud/core/StorageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 663
    check-cast p1, Lcn/leancloud/query/LCQueryResult;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$24;->apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/LCQueryResult;",
            ")",
            "Ljava/util/List<",
            "Lcn/leancloud/LCFriendship;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_30

    .line 666
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_30

    .line 669
    :cond_9
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object p1

    .line 670
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 671
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 672
    new-instance v2, Lcn/leancloud/LCFriendship;

    invoke-direct {v2, v1}, Lcn/leancloud/LCFriendship;-><init>(Lcn/leancloud/LCObject;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_2f
    return-object v0

    :cond_30
    :goto_30
    const/4 p1, 0x0

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass25 (cn.leancloud.core.StorageClient$25)
.class Lcn/leancloud/core/StorageClient$25;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->queryStatus(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/query/LCQueryResult;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCStatus;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 702
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$25;->this$0:Lcn/leancloud/core/StorageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 702
    check-cast p1, Lcn/leancloud/query/LCQueryResult;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$25;->apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/LCQueryResult;",
            ")",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p1, :cond_d

    .line 706
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object p1

    const-string v0, "The mapper function returned a null value."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->e(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 709
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 710
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 711
    new-instance v2, Lcn/leancloud/LCStatus;

    invoke-direct {v2, v1}, Lcn/leancloud/LCStatus;-><init>(Lcn/leancloud/LCObject;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_2f
    return-object v0
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass26 (cn.leancloud.core.StorageClient$26)
.class Lcn/leancloud/core/StorageClient$26;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->queryInbox(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/query/LCQueryResult;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCStatus;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 721
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$26;->this$0:Lcn/leancloud/core/StorageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 721
    check-cast p1, Lcn/leancloud/query/LCQueryResult;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$26;->apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/LCQueryResult;",
            ")",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p1, :cond_d

    .line 725
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object p1

    const-string v0, "The mapper function returned a null value."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->e(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 728
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 729
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 730
    new-instance v2, Lcn/leancloud/LCStatus;

    invoke-direct {v2, v1}, Lcn/leancloud/LCStatus;-><init>(Lcn/leancloud/LCObject;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_2f
    return-object v0
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass27 (cn.leancloud.core.StorageClient$27)
.class Lcn/leancloud/core/StorageClient$27;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->callRPC(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "*>;TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$enableCache:Z


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;ZLjava/lang/String;)V
    .registers 4

    .line 763
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$27;->this$0:Lcn/leancloud/core/StorageClient;

    iput-boolean p2, p0, Lcn/leancloud/core/StorageClient$27;->val$enableCache:Z

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$27;->val$cacheKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 763
    check-cast p1, Ljava/util/Map;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$27;->apply(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/util/Map;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "cache rpc result:"

    :try_start_2
    const-string v1, "result"

    .line 766
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 767
    iget-boolean v1, p0, Lcn/leancloud/core/StorageClient$27;->val$enableCache:Z

    if-eqz v1, :cond_39

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$27;->val$cacheKey:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_39

    .line 768
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 772
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$27;->val$cacheKey:Ljava/lang/String;

    invoke-static {p1}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcn/leancloud/cache/QueryResultCache;->cacheResult(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 774
    :cond_39
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_44

    .line 775
    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 776
    :cond_44
    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_4e

    .line 777
    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_4e} :catch_4f

    :cond_4e
    return-object p1

    :catch_4f
    move-exception p1

    .line 782
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RPCFunction error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass28 (cn.leancloud.core.StorageClient$28)
.class Lcn/leancloud/core/StorageClient$28;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->callFunction(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "*>;TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$enableCache:Z


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;ZLjava/lang/String;)V
    .registers 4

    .line 800
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$28;->this$0:Lcn/leancloud/core/StorageClient;

    iput-boolean p2, p0, Lcn/leancloud/core/StorageClient$28;->val$enableCache:Z

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$28;->val$cacheKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 800
    check-cast p1, Ljava/util/Map;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$28;->apply(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/util/Map;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "cache cloud function result:"

    :try_start_2
    const-string v1, "result"

    .line 803
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 804
    iget-boolean v2, p0, Lcn/leancloud/core/StorageClient$28;->val$enableCache:Z

    if-eqz v2, :cond_39

    iget-object v2, p0, Lcn/leancloud/core/StorageClient$28;->val$cacheKey:Ljava/lang/String;

    invoke-static {v2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_39

    .line 805
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 808
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    iget-object v2, p0, Lcn/leancloud/core/StorageClient$28;->val$cacheKey:Ljava/lang/String;

    invoke-static {p1}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcn/leancloud/cache/QueryResultCache;->cacheResult(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 810
    :cond_39
    instance-of p1, v1, Ljava/util/Collection;

    if-eqz p1, :cond_44

    .line 811
    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 812
    :cond_44
    instance-of p1, v1, Ljava/util/Map;

    if-eqz p1, :cond_4f

    .line 813
    check-cast v1, Ljava/util/Map;

    invoke-static {v1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_4e} :catch_50

    return-object p1

    :cond_4f
    return-object v1

    :catch_50
    move-exception p1

    .line 818
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CloudFunction error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass29 (cn.leancloud.core.StorageClient$29)
.class Lcn/leancloud/core/StorageClient$29;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->executeCachedQuery(Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLcn/leancloud/core/StorageClient$QueryExecutor;Lcn/leancloud/core/StorageClient$QueryExecutor;)Lio/reactivex/Observable;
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
        "Lio/reactivex/Observable<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$remoteQueryExecutor:Lcn/leancloud/core/StorageClient$QueryExecutor;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/core/StorageClient$QueryExecutor;)V
    .registers 3

    .line 839
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$29;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$29;->val$remoteQueryExecutor:Lcn/leancloud/core/StorageClient$QueryExecutor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Throwable;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 842
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to query local cache, cause: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", try to query networking"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 843
    iget-object p1, p0, Lcn/leancloud/core/StorageClient$29;->val$remoteQueryExecutor:Lcn/leancloud/core/StorageClient$QueryExecutor;

    invoke-interface {p1}, Lcn/leancloud/core/StorageClient$QueryExecutor;->executor()Lio/reactivex/Observable;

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

    .line 839
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$29;->apply(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass3 (cn.leancloud.core.StorageClient$3)
.class Lcn/leancloud/core/StorageClient$3;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->strictlyQueryUsers(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/util/List<",
        "Lcn/leancloud/LCObject;",
        ">;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCUser;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 168
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$3;->this$0:Lcn/leancloud/core/StorageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 168
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$3;->apply(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Ljava/util/List<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 170
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 171
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    const-string v2, "_User"

    .line 172
    invoke-static {v1, v2}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCUser;

    .line 173
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_25
    return-object v0
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass30 (cn.leancloud.core.StorageClient$30)
.class Lcn/leancloud/core/StorageClient$30;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->executeCachedQuery(Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLcn/leancloud/core/StorageClient$QueryExecutor;Lcn/leancloud/core/StorageClient$QueryExecutor;)Lio/reactivex/Observable;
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
        "Lio/reactivex/Observable<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$cacheQueryExecutor:Lcn/leancloud/core/StorageClient$QueryExecutor;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/core/StorageClient$QueryExecutor;)V
    .registers 3

    .line 849
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$30;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$30;->val$cacheQueryExecutor:Lcn/leancloud/core/StorageClient$QueryExecutor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Throwable;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 852
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to query networking, cause: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", try to query local cache."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 854
    iget-object p1, p0, Lcn/leancloud/core/StorageClient$30;->val$cacheQueryExecutor:Lcn/leancloud/core/StorageClient$QueryExecutor;

    invoke-interface {p1}, Lcn/leancloud/core/StorageClient$QueryExecutor;->executor()Lio/reactivex/Observable;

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

    .line 849
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$30;->apply(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass31 (cn.leancloud.core.StorageClient$31)
.class Lcn/leancloud/core/StorageClient$31;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lcn/leancloud/core/StorageClient$QueryExecutor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->callRPCWithCachePolicy(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$clazz:Ljava/lang/Class;

.field final synthetic val$maxCacheAge:J

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Class;)V
    .registers 7

    .line 872
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$31;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$31;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$31;->val$cacheKey:Ljava/lang/String;

    iput-wide p4, p0, Lcn/leancloud/core/StorageClient$31;->val$maxCacheAge:J

    iput-object p6, p0, Lcn/leancloud/core/StorageClient$31;->val$clazz:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public executor()Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 875
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$31;->val$name:Ljava/lang/String;

    iget-object v2, p0, Lcn/leancloud/core/StorageClient$31;->val$cacheKey:Ljava/lang/String;

    iget-wide v3, p0, Lcn/leancloud/core/StorageClient$31;->val$maxCacheAge:J

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/cache/QueryResultCache;->getCacheRawResult(Ljava/lang/String;Ljava/lang/String;JZ)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/core/StorageClient$31$1;

    invoke-direct {v1, p0}, Lcn/leancloud/core/StorageClient$31$1;-><init>(Lcn/leancloud/core/StorageClient$31;)V

    .line 876
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass31.AnonymousClass1 (cn.leancloud.core.StorageClient$31$1)
.class Lcn/leancloud/core/StorageClient$31$1;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient$31;->executor()Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/lang/String;",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcn/leancloud/core/StorageClient$31;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient$31;)V
    .registers 2

    .line 876
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$31$1;->this$1:Lcn/leancloud/core/StorageClient$31;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 876
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$31$1;->apply(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 879
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 882
    :cond_8
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "found cached rpc result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 883
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$31$1;->this$1:Lcn/leancloud/core/StorageClient$31;

    iget-object v0, v0, Lcn/leancloud/core/StorageClient$31;->val$clazz:Ljava/lang/Class;

    invoke-static {p1, v0}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    .line 884
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_31

    .line 885
    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 886
    :cond_31
    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_3b

    .line 887
    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    :cond_3b
    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass32 (cn.leancloud.core.StorageClient$32)
.class Lcn/leancloud/core/StorageClient$32;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lcn/leancloud/core/StorageClient$QueryExecutor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->callRPCWithCachePolicy(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$asAuthenticatedUser:Lcn/leancloud/LCUser;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$param:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;Ljava/lang/String;)V
    .registers 7

    .line 895
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$32;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$32;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$32;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcn/leancloud/core/StorageClient$32;->val$param:Ljava/util/Map;

    iput-object p5, p0, Lcn/leancloud/core/StorageClient$32;->val$cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    iput-object p6, p0, Lcn/leancloud/core/StorageClient$32;->val$cacheKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public executor()Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 898
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$32;->this$0:Lcn/leancloud/core/StorageClient;

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$32;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    iget-object v2, p0, Lcn/leancloud/core/StorageClient$32;->val$name:Ljava/lang/String;

    iget-object v3, p0, Lcn/leancloud/core/StorageClient$32;->val$param:Ljava/util/Map;

    iget-object v4, p0, Lcn/leancloud/core/StorageClient$32;->val$cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    sget-object v5, Lcn/leancloud/LCQuery$CachePolicy;->IGNORE_CACHE:Lcn/leancloud/LCQuery$CachePolicy;

    if-eq v4, v5, :cond_16

    iget-object v4, p0, Lcn/leancloud/core/StorageClient$32;->val$cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    sget-object v5, Lcn/leancloud/LCQuery$CachePolicy;->NETWORK_ONLY:Lcn/leancloud/LCQuery$CachePolicy;

    if-eq v4, v5, :cond_16

    const/4 v4, 0x1

    goto :goto_17

    :cond_16
    const/4 v4, 0x0

    :goto_17
    iget-object v5, p0, Lcn/leancloud/core/StorageClient$32;->val$cacheKey:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/core/StorageClient;->callRPC(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass33 (cn.leancloud.core.StorageClient$33)
.class Lcn/leancloud/core/StorageClient$33;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lcn/leancloud/core/StorageClient$QueryExecutor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->callFunctionWithCachePolicy(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$clazz:Ljava/lang/Class;

.field final synthetic val$maxCacheAge:J

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Class;)V
    .registers 7

    .line 911
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$33;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$33;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$33;->val$cacheKey:Ljava/lang/String;

    iput-wide p4, p0, Lcn/leancloud/core/StorageClient$33;->val$maxCacheAge:J

    iput-object p6, p0, Lcn/leancloud/core/StorageClient$33;->val$clazz:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public executor()Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 914
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$33;->val$name:Ljava/lang/String;

    iget-object v2, p0, Lcn/leancloud/core/StorageClient$33;->val$cacheKey:Ljava/lang/String;

    iget-wide v3, p0, Lcn/leancloud/core/StorageClient$33;->val$maxCacheAge:J

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/cache/QueryResultCache;->getCacheRawResult(Ljava/lang/String;Ljava/lang/String;JZ)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/core/StorageClient$33$1;

    invoke-direct {v1, p0}, Lcn/leancloud/core/StorageClient$33$1;-><init>(Lcn/leancloud/core/StorageClient$33;)V

    .line 915
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass33.AnonymousClass1 (cn.leancloud.core.StorageClient$33$1)
.class Lcn/leancloud/core/StorageClient$33$1;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient$33;->executor()Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/lang/String;",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcn/leancloud/core/StorageClient$33;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient$33;)V
    .registers 2

    .line 915
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$33$1;->this$1:Lcn/leancloud/core/StorageClient$33;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 915
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$33$1;->apply(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/lang/String;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "result"

    .line 918
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 p1, 0x0

    return-object p1

    .line 921
    :cond_a
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "found cached function result: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 924
    :try_start_20
    invoke-static {p1}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_39

    .line 925
    invoke-virtual {v1, v0}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_39

    .line 926
    invoke-virtual {v1, v0}, Lcn/leancloud/json/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_30} :catch_31

    goto :goto_39

    .line 934
    :catch_31
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$33$1;->this$1:Lcn/leancloud/core/StorageClient$33;

    iget-object v0, v0, Lcn/leancloud/core/StorageClient$33;->val$clazz:Ljava/lang/Class;

    invoke-static {p1, v0}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    .line 936
    :cond_39
    :goto_39
    instance-of p1, v1, Ljava/util/Collection;

    if-eqz p1, :cond_44

    .line 937
    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 938
    :cond_44
    instance-of p1, v1, Ljava/util/Map;

    if-eqz p1, :cond_4f

    .line 939
    check-cast v1, Ljava/util/Map;

    invoke-static {v1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 940
    :cond_4f
    instance-of p1, v1, Ljava/lang/Number;

    if-eqz p1, :cond_5a

    .line 941
    check-cast v1, Ljava/lang/Number;

    invoke-static {v1}, Lcn/leancloud/gson/NumberDeserializerDoubleAsIntFix;->parsePrecisionNumber(Ljava/lang/Number;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_5a
    return-object v1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass34 (cn.leancloud.core.StorageClient$34)
.class Lcn/leancloud/core/StorageClient$34;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lcn/leancloud/core/StorageClient$QueryExecutor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->callFunctionWithCachePolicy(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$asAuthenticatedUser:Lcn/leancloud/LCUser;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$params:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;Ljava/lang/String;)V
    .registers 7

    .line 949
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$34;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$34;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$34;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcn/leancloud/core/StorageClient$34;->val$params:Ljava/util/Map;

    iput-object p5, p0, Lcn/leancloud/core/StorageClient$34;->val$cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    iput-object p6, p0, Lcn/leancloud/core/StorageClient$34;->val$cacheKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public executor()Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 952
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$34;->this$0:Lcn/leancloud/core/StorageClient;

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$34;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    iget-object v2, p0, Lcn/leancloud/core/StorageClient$34;->val$name:Ljava/lang/String;

    iget-object v3, p0, Lcn/leancloud/core/StorageClient$34;->val$params:Ljava/util/Map;

    iget-object v4, p0, Lcn/leancloud/core/StorageClient$34;->val$cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    sget-object v5, Lcn/leancloud/LCQuery$CachePolicy;->IGNORE_CACHE:Lcn/leancloud/LCQuery$CachePolicy;

    if-eq v4, v5, :cond_16

    iget-object v4, p0, Lcn/leancloud/core/StorageClient$34;->val$cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    sget-object v5, Lcn/leancloud/LCQuery$CachePolicy;->NETWORK_ONLY:Lcn/leancloud/LCQuery$CachePolicy;

    if-eq v4, v5, :cond_16

    const/4 v4, 0x1

    goto :goto_17

    :cond_16
    const/4 v4, 0x0

    :goto_17
    iget-object v5, p0, Lcn/leancloud/core/StorageClient$34;->val$cacheKey:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/core/StorageClient;->callFunction(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass35 (cn.leancloud.core.StorageClient$35)
.class Lcn/leancloud/core/StorageClient$35;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->destroyLeaderboard(Ljava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 1057
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$35;->this$0:Lcn/leancloud/core/StorageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    .line 1060
    :goto_5
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 1057
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$35;->apply(Lcn/leancloud/LCObject;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass36 (cn.leancloud.core.StorageClient$36)
.class synthetic Lcn/leancloud/core/StorageClient$36;
.super Ljava/lang/Object;
.source "StorageClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/core/StorageClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$cn$leancloud$LCQuery$CachePolicy:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 190
    invoke-static {}, Lcn/leancloud/LCQuery$CachePolicy;->values()[Lcn/leancloud/LCQuery$CachePolicy;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcn/leancloud/core/StorageClient$36;->$SwitchMap$cn$leancloud$LCQuery$CachePolicy:[I

    :try_start_9
    sget-object v1, Lcn/leancloud/LCQuery$CachePolicy;->CACHE_ONLY:Lcn/leancloud/LCQuery$CachePolicy;

    invoke-virtual {v1}, Lcn/leancloud/LCQuery$CachePolicy;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcn/leancloud/core/StorageClient$36;->$SwitchMap$cn$leancloud$LCQuery$CachePolicy:[I

    sget-object v1, Lcn/leancloud/LCQuery$CachePolicy;->CACHE_ELSE_NETWORK:Lcn/leancloud/LCQuery$CachePolicy;

    invoke-virtual {v1}, Lcn/leancloud/LCQuery$CachePolicy;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcn/leancloud/core/StorageClient$36;->$SwitchMap$cn$leancloud$LCQuery$CachePolicy:[I

    sget-object v1, Lcn/leancloud/LCQuery$CachePolicy;->CACHE_THEN_NETWORK:Lcn/leancloud/LCQuery$CachePolicy;

    invoke-virtual {v1}, Lcn/leancloud/LCQuery$CachePolicy;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcn/leancloud/core/StorageClient$36;->$SwitchMap$cn$leancloud$LCQuery$CachePolicy:[I

    sget-object v1, Lcn/leancloud/LCQuery$CachePolicy;->NETWORK_ELSE_CACHE:Lcn/leancloud/LCQuery$CachePolicy;

    invoke-virtual {v1}, Lcn/leancloud/LCQuery$CachePolicy;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcn/leancloud/core/StorageClient$36;->$SwitchMap$cn$leancloud$LCQuery$CachePolicy:[I

    sget-object v1, Lcn/leancloud/LCQuery$CachePolicy;->IGNORE_CACHE:Lcn/leancloud/LCQuery$CachePolicy;

    invoke-virtual {v1}, Lcn/leancloud/LCQuery$CachePolicy;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    return-void
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass4 (cn.leancloud.core.StorageClient$4)
.class Lcn/leancloud/core/StorageClient$4;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->strictlyQueryUsers(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/query/LCQueryResult;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCObject;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;)V
    .registers 2

    .line 157
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$4;->this$0:Lcn/leancloud/core/StorageClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 157
    check-cast p1, Lcn/leancloud/query/LCQueryResult;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$4;->apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/LCQueryResult;",
            ")",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "_User"

    .line 159
    invoke-virtual {p1, v0}, Lcn/leancloud/query/LCQueryResult;->setClassName(Ljava/lang/String;)V

    .line 160
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/leancloud/LCObject;

    .line 161
    invoke-virtual {v2, v0}, Lcn/leancloud/LCObject;->setClassName(Ljava/lang/String;)V

    goto :goto_d

    .line 163
    :cond_1d
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoke within StorageClient.strictlyQueryUsers(). resultSize:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 164
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_37

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_38

    :cond_37
    const/4 v2, 0x0

    :goto_38
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 163
    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 165
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass5 (cn.leancloud.core.StorageClient$5)
.class Lcn/leancloud/core/StorageClient$5;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->queryObjects(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;J)Lio/reactivex/Observable;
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
        "Lio/reactivex/ObservableSource<",
        "+",
        "Ljava/util/List<",
        "Lcn/leancloud/LCObject;",
        ">;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$authenticatedUser:Lcn/leancloud/LCUser;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$className:Ljava/lang/String;

.field final synthetic val$query:Ljava/util/Map;

.field final synthetic val$validPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 198
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$5;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$5;->val$authenticatedUser:Lcn/leancloud/LCUser;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$5;->val$validPath:Ljava/lang/String;

    iput-object p4, p0, Lcn/leancloud/core/StorageClient$5;->val$query:Ljava/util/Map;

    iput-object p5, p0, Lcn/leancloud/core/StorageClient$5;->val$className:Ljava/lang/String;

    iput-object p6, p0, Lcn/leancloud/core/StorageClient$5;->val$cacheKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Throwable;)Lio/reactivex/ObservableSource;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Lio/reactivex/ObservableSource<",
            "+",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 201
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to query local cache, cause: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", try to query networking"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 202
    iget-object p1, p0, Lcn/leancloud/core/StorageClient$5;->this$0:Lcn/leancloud/core/StorageClient;

    iget-object v0, p0, Lcn/leancloud/core/StorageClient$5;->val$authenticatedUser:Lcn/leancloud/LCUser;

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$5;->val$validPath:Ljava/lang/String;

    iget-object v2, p0, Lcn/leancloud/core/StorageClient$5;->val$query:Ljava/util/Map;

    invoke-static {p1, v0, v1, v2}, Lcn/leancloud/core/StorageClient;->access$100(Lcn/leancloud/core/StorageClient;Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/core/StorageClient$5$1;

    invoke-direct {v0, p0}, Lcn/leancloud/core/StorageClient$5$1;-><init>(Lcn/leancloud/core/StorageClient$5;)V

    .line 203
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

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

    .line 198
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$5;->apply(Ljava/lang/Throwable;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass5.AnonymousClass1 (cn.leancloud.core.StorageClient$5$1)
.class Lcn/leancloud/core/StorageClient$5$1;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient$5;->apply(Ljava/lang/Throwable;)Lio/reactivex/ObservableSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/query/LCQueryResult;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCObject;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcn/leancloud/core/StorageClient$5;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient$5;)V
    .registers 2

    .line 203
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$5$1;->this$1:Lcn/leancloud/core/StorageClient$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 203
    check-cast p1, Lcn/leancloud/query/LCQueryResult;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$5$1;->apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/LCQueryResult;",
            ")",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$5$1;->this$1:Lcn/leancloud/core/StorageClient$5;

    iget-object v0, v0, Lcn/leancloud/core/StorageClient$5;->val$className:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcn/leancloud/query/LCQueryResult;->setClassName(Ljava/lang/String;)V

    .line 206
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 207
    iget-object v2, p0, Lcn/leancloud/core/StorageClient$5$1;->this$1:Lcn/leancloud/core/StorageClient$5;

    iget-object v2, v2, Lcn/leancloud/core/StorageClient$5;->val$className:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcn/leancloud/LCObject;->setClassName(Ljava/lang/String;)V

    goto :goto_f

    .line 209
    :cond_23
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$5$1;->this$1:Lcn/leancloud/core/StorageClient$5;

    iget-object v1, v1, Lcn/leancloud/core/StorageClient$5;->val$cacheKey:Ljava/lang/String;

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->toJSONString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcn/leancloud/cache/QueryResultCache;->cacheResult(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 210
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoke within StorageClient.queryObjects(). resultSize:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 211
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_4c

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_4d

    :cond_4c
    const/4 v2, 0x0

    :goto_4d
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 210
    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 212
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass6 (cn.leancloud.core.StorageClient$6)
.class Lcn/leancloud/core/StorageClient$6;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->queryObjects(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;J)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/query/LCQueryResult;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCObject;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$className:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 222
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$6;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$6;->val$className:Ljava/lang/String;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$6;->val$cacheKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 222
    check-cast p1, Lcn/leancloud/query/LCQueryResult;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$6;->apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/LCQueryResult;",
            ")",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 225
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$6;->val$className:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcn/leancloud/query/LCQueryResult;->setClassName(Ljava/lang/String;)V

    .line 226
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 227
    iget-object v2, p0, Lcn/leancloud/core/StorageClient$6;->val$className:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcn/leancloud/LCObject;->setClassName(Ljava/lang/String;)V

    goto :goto_d

    .line 229
    :cond_1f
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$6;->val$cacheKey:Ljava/lang/String;

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->toJSONString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcn/leancloud/cache/QueryResultCache;->cacheResult(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 230
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoke within StorageClient.queryObjects(). resultSize:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 231
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_46

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_47

    :cond_46
    const/4 v2, 0x0

    :goto_47
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 230
    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 232
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass7 (cn.leancloud.core.StorageClient$7)
.class Lcn/leancloud/core/StorageClient$7;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->queryObjects(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;J)Lio/reactivex/Observable;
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
        "Lio/reactivex/ObservableSource<",
        "+",
        "Ljava/util/List<",
        "Lcn/leancloud/LCObject;",
        ">;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$className:Ljava/lang/String;

.field final synthetic val$maxAgeInMilliseconds:J

.field final synthetic val$query:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/util/Map;J)V
    .registers 6

    .line 251
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$7;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$7;->val$className:Ljava/lang/String;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$7;->val$query:Ljava/util/Map;

    iput-wide p4, p0, Lcn/leancloud/core/StorageClient$7;->val$maxAgeInMilliseconds:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Throwable;)Lio/reactivex/ObservableSource;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Lio/reactivex/ObservableSource<",
            "+",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 254
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to query networking, cause: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", try to query local cache."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 256
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v1

    iget-object v2, p0, Lcn/leancloud/core/StorageClient$7;->val$className:Ljava/lang/String;

    iget-object v3, p0, Lcn/leancloud/core/StorageClient$7;->val$query:Ljava/util/Map;

    iget-wide v4, p0, Lcn/leancloud/core/StorageClient$7;->val$maxAgeInMilliseconds:J

    const/4 v6, 0x1

    invoke-virtual/range {v1 .. v6}, Lcn/leancloud/cache/QueryResultCache;->getCacheResult(Ljava/lang/String;Ljava/util/Map;JZ)Lio/reactivex/Observable;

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

    .line 251
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$7;->apply(Ljava/lang/Throwable;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass8 (cn.leancloud.core.StorageClient$8)
.class Lcn/leancloud/core/StorageClient$8;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->queryObjects(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;J)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/query/LCQueryResult;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCObject;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$className:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 240
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$8;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$8;->val$className:Ljava/lang/String;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$8;->val$cacheKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 240
    check-cast p1, Lcn/leancloud/query/LCQueryResult;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$8;->apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/LCQueryResult;",
            ")",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 242
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$8;->val$className:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcn/leancloud/query/LCQueryResult;->setClassName(Ljava/lang/String;)V

    .line 243
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 244
    iget-object v2, p0, Lcn/leancloud/core/StorageClient$8;->val$className:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcn/leancloud/LCObject;->setClassName(Ljava/lang/String;)V

    goto :goto_d

    .line 246
    :cond_1f
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$8;->val$cacheKey:Ljava/lang/String;

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->toJSONString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcn/leancloud/cache/QueryResultCache;->cacheResult(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 247
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoke within StorageClient.queryObjects(). resultSize:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 248
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_46

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_47

    :cond_46
    const/4 v2, 0x0

    :goto_47
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 247
    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 249
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.AnonymousClass9 (cn.leancloud.core.StorageClient$9)
.class Lcn/leancloud/core/StorageClient$9;
.super Ljava/lang/Object;
.source "StorageClient.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/StorageClient;->queryObjects(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;J)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/query/LCQueryResult;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCObject;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/StorageClient;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$className:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/StorageClient;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 265
    iput-object p1, p0, Lcn/leancloud/core/StorageClient$9;->this$0:Lcn/leancloud/core/StorageClient;

    iput-object p2, p0, Lcn/leancloud/core/StorageClient$9;->val$className:Ljava/lang/String;

    iput-object p3, p0, Lcn/leancloud/core/StorageClient$9;->val$cacheKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 265
    check-cast p1, Lcn/leancloud/query/LCQueryResult;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/StorageClient$9;->apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcn/leancloud/query/LCQueryResult;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/LCQueryResult;",
            ")",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lcn/leancloud/core/StorageClient$9;->val$className:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcn/leancloud/query/LCQueryResult;->setClassName(Ljava/lang/String;)V

    .line 268
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 269
    iget-object v2, p0, Lcn/leancloud/core/StorageClient$9;->val$className:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcn/leancloud/LCObject;->setClassName(Ljava/lang/String;)V

    goto :goto_d

    .line 271
    :cond_1f
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/core/StorageClient$9;->val$cacheKey:Ljava/lang/String;

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->toJSONString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcn/leancloud/cache/QueryResultCache;->cacheResult(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 272
    invoke-static {}, Lcn/leancloud/core/StorageClient;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoke within StorageClient.queryObjects(). resultSize:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 273
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_46

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_47

    :cond_46
    const/4 v2, 0x0

    :goto_47
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 272
    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 274
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.StorageClient.QueryExecutor (cn.leancloud.core.StorageClient$QueryExecutor)
.class interface abstract Lcn/leancloud/core/StorageClient$QueryExecutor;
.super Ljava/lang/Object;
.source "StorageClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/core/StorageClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "QueryExecutor"
.end annotation


# virtual methods
.method public abstract executor()Lio/reactivex/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation
.end method
