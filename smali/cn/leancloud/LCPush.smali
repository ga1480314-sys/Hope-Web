###### Class cn.leancloud.LCPush (cn.leancloud.LCPush)
.class public Lcn/leancloud/LCPush;
.super Ljava/lang/Object;
.source "LCPush.java"


# static fields
.field private static final APNsTeamIdTag:Ljava/lang/String; = "apns_team_id"

.field private static final APNsTopicTag:Ljava/lang/String; = "topic"

.field private static final DEVICE_TYPES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final FlowControlMinValue:I = 0x3e8

.field private static final FlowControlTag:Ljava/lang/String; = "flow_control"

.field private static final LOGGER:Lcn/leancloud/LCLogger;

.field private static final NotificationIdTag:Ljava/lang/String; = "notification_id"

.field private static final RequestIdTag:Ljava/lang/String; = "req_id"

.field private static final deviceTypeTag:Ljava/lang/String; = "deviceType"

.field public static final iOSEnvironmentDev:Ljava/lang/String; = "dev"

.field public static final iOSEnvironmentProd:Ljava/lang/String; = "prod"

.field private static final iOSEnvironmentTag:Ljava/lang/String; = "prod"


# instance fields
.field private APNsTeamId:Ljava/lang/String;

.field private APNsTopic:Ljava/lang/String;

.field private final channelSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cql:Ljava/lang/String;

.field private expirationTime:J

.field private expirationTimeInterval:J

.field private flowControl:I

.field private iOSEnvironment:Ljava/lang/String;

.field private notification:Lcn/leancloud/LCObject;

.field private notificationId:Ljava/lang/String;

.field private final pushData:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private pushDate:Ljava/util/Date;

.field private pushQuery:Lcn/leancloud/LCQuery;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcn/leancloud/LCQuery<",
            "+",
            "Lcn/leancloud/LCInstallation;",
            ">;"
        }
    .end annotation
.end field

.field private final pushTarget:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private requestId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 17
    const-class v0, Lcn/leancloud/LCPush;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/LCPush;->LOGGER:Lcn/leancloud/LCLogger;

    .line 20
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcn/leancloud/LCPush;->DEVICE_TYPES:Ljava/util/Set;

    const-string v1, "android"

    .line 33
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "ios"

    .line 34
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-object v0, p0, Lcn/leancloud/LCPush;->pushDate:Ljava/util/Date;

    const/4 v1, 0x0

    .line 46
    iput v1, p0, Lcn/leancloud/LCPush;->flowControl:I

    .line 48
    iput-object v0, p0, Lcn/leancloud/LCPush;->iOSEnvironment:Ljava/lang/String;

    .line 49
    iput-object v0, p0, Lcn/leancloud/LCPush;->APNsTopic:Ljava/lang/String;

    .line 50
    iput-object v0, p0, Lcn/leancloud/LCPush;->APNsTeamId:Ljava/lang/String;

    .line 51
    iput-object v0, p0, Lcn/leancloud/LCPush;->notificationId:Ljava/lang/String;

    .line 52
    iput-object v0, p0, Lcn/leancloud/LCPush;->requestId:Ljava/lang/String;

    .line 61
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCPush;->channelSet:Ljava/util/Set;

    .line 62
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCPush;->pushData:Ljava/util/Map;

    .line 63
    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Lcn/leancloud/LCPush;->DEVICE_TYPES:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    .line 64
    invoke-static {}, Lcn/leancloud/LCInstallation;->getQuery()Lcn/leancloud/LCQuery;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCPush;->pushQuery:Lcn/leancloud/LCQuery;

    return-void
.end method

.method static synthetic access$000(Lcn/leancloud/LCPush;)Lcn/leancloud/LCObject;
    .registers 1

    .line 16
    iget-object p0, p0, Lcn/leancloud/LCPush;->notification:Lcn/leancloud/LCObject;

    return-object p0
.end method

.method static synthetic access$002(Lcn/leancloud/LCPush;Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 2

    .line 16
    iput-object p1, p0, Lcn/leancloud/LCPush;->notification:Lcn/leancloud/LCObject;

    return-object p1
.end method

.method private expirationDateTime()Ljava/util/Date;
    .registers 4

    .line 260
    new-instance v0, Ljava/util/Date;

    iget-wide v1, p0, Lcn/leancloud/LCPush;->expirationTime:J

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method private postDataMap()Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    .line 405
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 407
    iget-object v1, p0, Lcn/leancloud/LCPush;->pushQuery:Lcn/leancloud/LCQuery;

    if-eqz v1, :cond_79

    .line 408
    iget-object v1, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    const-string v2, "deviceType"

    if-nez v1, :cond_1b

    .line 409
    iget-object v1, p0, Lcn/leancloud/LCPush;->pushQuery:Lcn/leancloud/LCQuery;

    sget-object v3, Lcn/leancloud/LCPush;->DEVICE_TYPES:Ljava/util/Set;

    invoke-virtual {v1, v2, v3}, Lcn/leancloud/LCQuery;->whereNotContainedIn(Ljava/lang/String;Ljava/util/Collection;)Lcn/leancloud/LCQuery;

    goto :goto_32

    .line 410
    :cond_1b
    iget-object v1, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_32

    .line 411
    iget-object v1, p0, Lcn/leancloud/LCPush;->pushQuery:Lcn/leancloud/LCQuery;

    iget-object v3, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-virtual {v1, v2, v3}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    .line 413
    :cond_32
    :goto_32
    iget-object v1, p0, Lcn/leancloud/LCPush;->pushQuery:Lcn/leancloud/LCQuery;

    invoke-virtual {v1}, Lcn/leancloud/LCQuery;->assembleParameters()Ljava/util/Map;

    move-result-object v1

    .line 414
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_53

    iget-object v2, p0, Lcn/leancloud/LCPush;->cql:Ljava/lang/String;

    invoke-static {v2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4b

    goto :goto_53

    .line 415
    :cond_4b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You can\'t use AVQuery and Cloud query at the same time."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 417
    :cond_53
    :goto_53
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_79

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 418
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcn/leancloud/json/JSON;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5b

    .line 422
    :cond_79
    iget-object v1, p0, Lcn/leancloud/LCPush;->cql:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_88

    const-string v1, "cql"

    .line 423
    iget-object v2, p0, Lcn/leancloud/LCPush;->cql:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    :cond_88
    iget-object v1, p0, Lcn/leancloud/LCPush;->channelSet:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_97

    .line 427
    invoke-direct {p0}, Lcn/leancloud/LCPush;->pushChannelsData()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 430
    :cond_97
    iget-wide v1, p0, Lcn/leancloud/LCPush;->expirationTime:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_a8

    const-string v1, "expiration_time"

    .line 431
    invoke-direct {p0}, Lcn/leancloud/LCPush;->expirationDateTime()Ljava/util/Date;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    :cond_a8
    iget-wide v1, p0, Lcn/leancloud/LCPush;->expirationTimeInterval:J

    cmp-long v1, v1, v3

    const-string v2, "push_time"

    if-lez v1, :cond_c7

    .line 435
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->stringFromDate(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 436
    iget-wide v3, p0, Lcn/leancloud/LCPush;->expirationTimeInterval:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v3, "expiration_interval"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 439
    :cond_c7
    iget-object v1, p0, Lcn/leancloud/LCPush;->pushDate:Ljava/util/Date;

    if-eqz v1, :cond_d2

    .line 440
    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->stringFromDate(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 443
    :cond_d2
    iget v1, p0, Lcn/leancloud/LCPush;->flowControl:I

    if-lez v1, :cond_df

    const-string v2, "flow_control"

    .line 444
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    :cond_df
    iget-object v1, p0, Lcn/leancloud/LCPush;->iOSEnvironment:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_ee

    const-string v1, "prod"

    .line 448
    iget-object v2, p0, Lcn/leancloud/LCPush;->iOSEnvironment:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    :cond_ee
    iget-object v1, p0, Lcn/leancloud/LCPush;->APNsTopic:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_fe

    const-string/jumbo v1, "topic"

    .line 452
    iget-object v2, p0, Lcn/leancloud/LCPush;->APNsTopic:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    :cond_fe
    iget-object v1, p0, Lcn/leancloud/LCPush;->APNsTeamId:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10d

    const-string v1, "apns_team_id"

    .line 456
    iget-object v2, p0, Lcn/leancloud/LCPush;->APNsTeamId:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    :cond_10d
    iget-object v1, p0, Lcn/leancloud/LCPush;->notificationId:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11c

    const-string v1, "notification_id"

    .line 460
    iget-object v2, p0, Lcn/leancloud/LCPush;->notificationId:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 463
    :cond_11c
    iget-object v1, p0, Lcn/leancloud/LCPush;->pushData:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method private pushChannelsData()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const-string v0, "channels"

    .line 401
    iget-object v1, p0, Lcn/leancloud/LCPush;->channelSet:Ljava/util/Set;

    invoke-static {v0, v1}, Lcn/leancloud/utils/LCUtils;->createStringObjectMap(Ljava/lang/String;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public static sendDataInBackground(Lcn/leancloud/json/JSONObject;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/json/JSONObject;",
            "Lcn/leancloud/LCQuery<",
            "+",
            "Lcn/leancloud/LCInstallation;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 542
    new-instance v0, Lcn/leancloud/LCPush;

    invoke-direct {v0}, Lcn/leancloud/LCPush;-><init>()V

    .line 543
    invoke-virtual {v0, p0}, Lcn/leancloud/LCPush;->setData(Lcn/leancloud/json/JSONObject;)V

    .line 544
    invoke-virtual {v0, p1}, Lcn/leancloud/LCPush;->setQuery(Lcn/leancloud/LCQuery;)V

    .line 545
    invoke-virtual {v0}, Lcn/leancloud/LCPush;->sendInBackground()Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static sendDataInBackground(Lcn/leancloud/json/JSONObject;Lcn/leancloud/LCQuery;Lcn/leancloud/callback/SendCallback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/json/JSONObject;",
            "Lcn/leancloud/LCQuery<",
            "+",
            "Lcn/leancloud/LCInstallation;",
            ">;",
            "Lcn/leancloud/callback/SendCallback;",
            ")V"
        }
    .end annotation

    .line 520
    new-instance v0, Lcn/leancloud/LCPush;

    invoke-direct {v0}, Lcn/leancloud/LCPush;-><init>()V

    .line 521
    invoke-virtual {v0, p0}, Lcn/leancloud/LCPush;->setData(Lcn/leancloud/json/JSONObject;)V

    .line 522
    invoke-virtual {v0, p1}, Lcn/leancloud/LCPush;->setQuery(Lcn/leancloud/LCQuery;)V

    .line 523
    invoke-virtual {v0, p2}, Lcn/leancloud/LCPush;->sendInBackground(Lcn/leancloud/callback/SendCallback;)V

    return-void
.end method

.method public static sendMessageInBackground(Ljava/lang/String;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCQuery<",
            "+",
            "Lcn/leancloud/LCInstallation;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 563
    new-instance v0, Lcn/leancloud/LCPush;

    invoke-direct {v0}, Lcn/leancloud/LCPush;-><init>()V

    .line 564
    invoke-virtual {v0, p0}, Lcn/leancloud/LCPush;->setMessage(Ljava/lang/String;)V

    .line 565
    invoke-virtual {v0, p1}, Lcn/leancloud/LCPush;->setQuery(Lcn/leancloud/LCQuery;)V

    .line 566
    invoke-virtual {v0}, Lcn/leancloud/LCPush;->sendInBackground()Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static sendMessageInBackground(Ljava/lang/String;Lcn/leancloud/LCQuery;Lcn/leancloud/callback/SendCallback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCQuery<",
            "+",
            "Lcn/leancloud/LCInstallation;",
            ">;",
            "Lcn/leancloud/callback/SendCallback;",
            ")V"
        }
    .end annotation

    .line 585
    new-instance v0, Lcn/leancloud/LCPush;

    invoke-direct {v0}, Lcn/leancloud/LCPush;-><init>()V

    .line 586
    invoke-virtual {v0, p0}, Lcn/leancloud/LCPush;->setMessage(Ljava/lang/String;)V

    .line 587
    invoke-virtual {v0, p1}, Lcn/leancloud/LCPush;->setQuery(Lcn/leancloud/LCQuery;)V

    .line 588
    invoke-virtual {v0, p2}, Lcn/leancloud/LCPush;->sendInBackground(Lcn/leancloud/callback/SendCallback;)V

    return-void
.end method


# virtual methods
.method public clearExpiration()V
    .registers 3

    const-wide/16 v0, 0x0

    .line 373
    iput-wide v0, p0, Lcn/leancloud/LCPush;->expirationTime:J

    .line 374
    iput-wide v0, p0, Lcn/leancloud/LCPush;->expirationTimeInterval:J

    return-void
.end method

.method public getChannelSet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcn/leancloud/LCPush;->channelSet:Ljava/util/Set;

    return-object v0
.end method

.method public getExpirationTime()J
    .registers 3

    .line 105
    iget-wide v0, p0, Lcn/leancloud/LCPush;->expirationTime:J

    return-wide v0
.end method

.method public getExpirationTimeInterval()J
    .registers 3

    .line 113
    iget-wide v0, p0, Lcn/leancloud/LCPush;->expirationTimeInterval:J

    return-wide v0
.end method

.method public getFlowControl()I
    .registers 2

    .line 137
    iget v0, p0, Lcn/leancloud/LCPush;->flowControl:I

    return v0
.end method

.method public getNotification()Lcn/leancloud/LCObject;
    .registers 2

    .line 81
    iget-object v0, p0, Lcn/leancloud/LCPush;->notification:Lcn/leancloud/LCObject;

    return-object v0
.end method

.method public getPushData()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lcn/leancloud/LCPush;->pushData:Ljava/util/Map;

    return-object v0
.end method

.method public getPushDate()Ljava/util/Date;
    .registers 2

    .line 97
    iget-object v0, p0, Lcn/leancloud/LCPush;->pushDate:Ljava/util/Date;

    return-object v0
.end method

.method public getPushQuery()Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcn/leancloud/LCQuery<",
            "+",
            "Lcn/leancloud/LCInstallation;",
            ">;"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lcn/leancloud/LCPush;->pushQuery:Lcn/leancloud/LCQuery;

    return-object v0
.end method

.method public getPushTarget()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    return-object v0
.end method

.method public send()V
    .registers 2

    .line 383
    invoke-virtual {p0}, Lcn/leancloud/LCPush;->sendInBackground()Lio/reactivex/Observable;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Observable;->blockingFirst()Ljava/lang/Object;

    return-void
.end method

.method public sendInBackground()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 393
    :try_start_0
    invoke-direct {p0}, Lcn/leancloud/LCPush;->postDataMap()Ljava/util/Map;

    move-result-object v0

    .line 394
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getPushClient()Lcn/leancloud/core/PushClient;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcn/leancloud/core/PushClient;->sendPushRequest(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    :catch_d
    move-exception v0

    .line 396
    invoke-static {v0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public sendInBackground(Lcn/leancloud/callback/SendCallback;)V
    .registers 4

    .line 474
    invoke-virtual {p0}, Lcn/leancloud/LCPush;->sendInBackground()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/LCPush$1;

    invoke-direct {v1, p0, p1}, Lcn/leancloud/LCPush$1;-><init>(Lcn/leancloud/LCPush;Lcn/leancloud/callback/SendCallback;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    return-void
.end method

.method public setAPNsTeamId(Ljava/lang/String;)V
    .registers 2

    .line 183
    iput-object p1, p0, Lcn/leancloud/LCPush;->APNsTeamId:Ljava/lang/String;

    return-void
.end method

.method public setAPNsTopic(Ljava/lang/String;)V
    .registers 2

    .line 174
    iput-object p1, p0, Lcn/leancloud/LCPush;->APNsTopic:Ljava/lang/String;

    return-void
.end method

.method public setChannel(Ljava/lang/String;)V
    .registers 3

    .line 213
    iget-object v0, p0, Lcn/leancloud/LCPush;->channelSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 214
    iget-object v0, p0, Lcn/leancloud/LCPush;->channelSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setChannels(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 225
    iget-object v0, p0, Lcn/leancloud/LCPush;->channelSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 226
    iget-object v0, p0, Lcn/leancloud/LCPush;->channelSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setCloudQuery(Ljava/lang/String;)V
    .registers 2

    .line 366
    iput-object p1, p0, Lcn/leancloud/LCPush;->cql:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcn/leancloud/json/JSONObject;)V
    .registers 5

    .line 247
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 248
    invoke-virtual {p1}, Lcn/leancloud/json/JSONObject;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 249
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 250
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 251
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    .line 253
    :cond_25
    iget-object p1, p0, Lcn/leancloud/LCPush;->pushData:Ljava/util/Map;

    const-string v1, "data"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2c} :catch_2d

    goto :goto_33

    :catch_2d
    move-exception p1

    .line 255
    sget-object v0, Lcn/leancloud/LCPush;->LOGGER:Lcn/leancloud/LCLogger;

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V

    :goto_33
    return-void
.end method

.method public setData(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 237
    iget-object v0, p0, Lcn/leancloud/LCPush;->pushData:Ljava/util/Map;

    const-string v1, "data"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setExpirationTime(J)V
    .registers 3

    .line 281
    iput-wide p1, p0, Lcn/leancloud/LCPush;->expirationTime:J

    return-void
.end method

.method public setExpirationTimeInterval(J)V
    .registers 3

    .line 293
    iput-wide p1, p0, Lcn/leancloud/LCPush;->expirationTimeInterval:J

    return-void
.end method

.method public setFlowControl(I)V
    .registers 3

    const/16 v0, 0x3e8

    if-ge p1, v0, :cond_5

    move p1, v0

    .line 152
    :cond_5
    iput p1, p0, Lcn/leancloud/LCPush;->flowControl:I

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .registers 4

    .line 302
    iget-object v0, p0, Lcn/leancloud/LCPush;->pushData:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const-string v0, "alert"

    .line 303
    invoke-static {v0, p1}, Lcn/leancloud/utils/LCUtils;->createStringObjectMap(Ljava/lang/String;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 304
    iget-object v0, p0, Lcn/leancloud/LCPush;->pushData:Ljava/util/Map;

    const-string v1, "data"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setNotificationId(Ljava/lang/String;)V
    .registers 2

    .line 193
    iput-object p1, p0, Lcn/leancloud/LCPush;->notificationId:Ljava/lang/String;

    return-void
.end method

.method public setPushDate(Ljava/util/Date;)V
    .registers 2

    .line 269
    iput-object p1, p0, Lcn/leancloud/LCPush;->pushDate:Ljava/util/Date;

    return-void
.end method

.method public setPushToAndroid(Z)V
    .registers 3

    const-string v0, "android"

    if-eqz p1, :cond_a

    .line 313
    iget-object p1, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 315
    :cond_a
    iget-object p1, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :goto_f
    return-void
.end method

.method public setPushToIOS(Z)V
    .registers 3

    const-string v0, "ios"

    if-eqz p1, :cond_a

    .line 325
    iget-object p1, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 327
    :cond_a
    iget-object p1, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :goto_f
    return-void
.end method

.method public setPushToWindowsPhone(Z)V
    .registers 3

    const-string/jumbo v0, "wp"

    if-eqz p1, :cond_b

    .line 337
    iget-object p1, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 339
    :cond_b
    iget-object p1, p0, Lcn/leancloud/LCPush;->pushTarget:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :goto_10
    return-void
.end method

.method public setQuery(Lcn/leancloud/LCQuery;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCQuery<",
            "+",
            "Lcn/leancloud/LCInstallation;",
            ">;)V"
        }
    .end annotation

    .line 352
    iput-object p1, p0, Lcn/leancloud/LCPush;->pushQuery:Lcn/leancloud/LCQuery;

    return-void
.end method

.method public setRequestId(Ljava/lang/String;)V
    .registers 2

    .line 203
    iput-object p1, p0, Lcn/leancloud/LCPush;->requestId:Ljava/lang/String;

    return-void
.end method

.method public setiOSEnvironment(Ljava/lang/String;)V
    .registers 2

    .line 165
    iput-object p1, p0, Lcn/leancloud/LCPush;->iOSEnvironment:Ljava/lang/String;

    return-void
.end method

###### Class cn.leancloud.LCPush.AnonymousClass1 (cn.leancloud.LCPush$1)
.class Lcn/leancloud/LCPush$1;
.super Ljava/lang/Object;
.source "LCPush.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCPush;->sendInBackground(Lcn/leancloud/callback/SendCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Lcn/leancloud/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCPush;

.field final synthetic val$callback:Lcn/leancloud/callback/SendCallback;


# direct methods
.method constructor <init>(Lcn/leancloud/LCPush;Lcn/leancloud/callback/SendCallback;)V
    .registers 3

    .line 474
    iput-object p1, p0, Lcn/leancloud/LCPush$1;->this$0:Lcn/leancloud/LCPush;

    iput-object p2, p0, Lcn/leancloud/LCPush$1;->val$callback:Lcn/leancloud/callback/SendCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 1

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 4

    .line 491
    iget-object v0, p0, Lcn/leancloud/LCPush$1;->val$callback:Lcn/leancloud/callback/SendCallback;

    if-eqz v0, :cond_c

    .line 492
    new-instance v1, Lcn/leancloud/LCException;

    invoke-direct {v1, p1}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcn/leancloud/callback/SendCallback;->internalDone(Lcn/leancloud/LCException;)V

    :cond_c
    return-void
.end method

.method public onNext(Lcn/leancloud/json/JSONObject;)V
    .registers 5

    .line 482
    iget-object v0, p0, Lcn/leancloud/LCPush$1;->this$0:Lcn/leancloud/LCPush;

    new-instance v1, Lcn/leancloud/LCObject;

    const-string v2, "_Notification"

    invoke-direct {v1, v2}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcn/leancloud/LCPush;->access$002(Lcn/leancloud/LCPush;Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    .line 483
    iget-object v0, p0, Lcn/leancloud/LCPush$1;->this$0:Lcn/leancloud/LCPush;

    invoke-static {v0}, Lcn/leancloud/LCPush;->access$000(Lcn/leancloud/LCPush;)Lcn/leancloud/LCObject;

    move-result-object v0

    invoke-virtual {p1}, Lcn/leancloud/json/JSONObject;->getInnerMap()Ljava/util/Map;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCObject;->resetServerData(Ljava/util/Map;)V

    .line 484
    iget-object p1, p0, Lcn/leancloud/LCPush$1;->val$callback:Lcn/leancloud/callback/SendCallback;

    if-eqz p1, :cond_21

    const/4 v0, 0x0

    .line 485
    invoke-virtual {p1, v0}, Lcn/leancloud/callback/SendCallback;->internalDone(Lcn/leancloud/LCException;)V

    :cond_21
    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 474
    check-cast p1, Lcn/leancloud/json/JSONObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCPush$1;->onNext(Lcn/leancloud/json/JSONObject;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 2

    return-void
.end method
