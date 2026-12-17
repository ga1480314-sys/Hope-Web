###### Class cn.leancloud.core.AppRouter (cn.leancloud.core.AppRouter)
.class public Lcn/leancloud/core/AppRouter;
.super Ljava/lang/Object;
.source "AppRouter.java"


# static fields
.field private static final APP_ROUTER_HOST:Ljava/lang/String; = "https://app-router.com"

.field private static final DEFAULT_REGION_EAST_CHINA:Ljava/lang/String; = "lncldapi.com"

.field private static final DEFAULT_REGION_NORTH_AMERICA:Ljava/lang/String; = "lncldglobal.com"

.field private static final DEFAULT_REGION_NORTH_CHINA:Ljava/lang/String; = "lncld.net"

.field private static final DEFAULT_SERVER_API:Ljava/lang/String;

.field private static final DEFAULT_SERVER_ENGINE:Ljava/lang/String;

.field private static final DEFAULT_SERVER_HOST_FORMAT:Ljava/lang/String; = "https://%s.%s.%s"

.field private static final DEFAULT_SERVER_PUSH:Ljava/lang/String;

.field private static final DEFAULT_SERVER_RTM_ROUTER:Ljava/lang/String;

.field private static final DEFAULT_SERVER_STAT:Ljava/lang/String;

.field private static INSTANCE:Lcn/leancloud/core/AppRouter;

.field private static final LOGGER:Lcn/leancloud/LCLogger;

.field private static final NorthAmericaSpecialApps:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private customizedEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

.field private defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

.field private retrofit:Lretrofit2/Retrofit;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 31
    const-class v0, Lcn/leancloud/core/AppRouter;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/core/AppRouter;->LOGGER:Lcn/leancloud/LCLogger;

    const/4 v0, 0x0

    .line 33
    sput-object v0, Lcn/leancloud/core/AppRouter;->INSTANCE:Lcn/leancloud/core/AppRouter;

    .line 43
    sget-object v0, Lcn/leancloud/core/LeanService;->API:Lcn/leancloud/core/LeanService;

    invoke-virtual {v0}, Lcn/leancloud/core/LeanService;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/leancloud/core/AppRouter;->DEFAULT_SERVER_API:Ljava/lang/String;

    .line 44
    sget-object v0, Lcn/leancloud/core/LeanService;->STATS:Lcn/leancloud/core/LeanService;

    invoke-virtual {v0}, Lcn/leancloud/core/LeanService;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/leancloud/core/AppRouter;->DEFAULT_SERVER_STAT:Ljava/lang/String;

    .line 45
    sget-object v0, Lcn/leancloud/core/LeanService;->ENGINE:Lcn/leancloud/core/LeanService;

    invoke-virtual {v0}, Lcn/leancloud/core/LeanService;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/leancloud/core/AppRouter;->DEFAULT_SERVER_ENGINE:Ljava/lang/String;

    .line 46
    sget-object v0, Lcn/leancloud/core/LeanService;->PUSH:Lcn/leancloud/core/LeanService;

    invoke-virtual {v0}, Lcn/leancloud/core/LeanService;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/leancloud/core/AppRouter;->DEFAULT_SERVER_PUSH:Ljava/lang/String;

    .line 47
    sget-object v0, Lcn/leancloud/core/LeanService;->RTM:Lcn/leancloud/core/LeanService;

    invoke-virtual {v0}, Lcn/leancloud/core/LeanService;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/leancloud/core/AppRouter;->DEFAULT_SERVER_RTM_ROUTER:Ljava/lang/String;

    .line 53
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcn/leancloud/core/AppRouter;->NorthAmericaSpecialApps:Ljava/util/Set;

    const-string v1, "143mgzglqmg4d0simqtn1zswggcro2ykugj76th8l38u3cm5"

    .line 55
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "18ry1wsn1p7808tagf2ka7sy1omna3nihe45cet0ne4xhg46"

    .line 56
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "7az5r9i0v95acx932a518ygz7mvr26uc7e3xxaq9s389sd2o"

    .line 57
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "8FfQwpvihLHK4htqmtEvkNrv"

    .line 58
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "AjQYwoIyObTeEkD16v1eCq55"

    .line 59
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "E0mVu1VMWrwBodUFWBpWzLNV"

    .line 60
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "J0Ev9alAhaS4IdnxBA95wKgn"

    .line 61
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "Ol0Cw6zL1xP9IIqJpiSv9uYC"

    .line 62
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "W9BCIPx2biwKiKfUvVJtc8kF"

    .line 63
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "YHE5exCaW7UolMFJUtHvXTUY"

    .line 64
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "glvame9g0qlj3a4o29j5xdzzrypxvvb30jt4vnvm66klph4r"

    .line 65
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "iuuztdrr4mj683kbsmwoalt1roaypb5d25eu0f23lrfsthgn"

    .line 66
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "kekxwm8uz1wtgxzvv5kitsgsammjcx4lcgm5b159qia5rqo5"

    .line 67
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "msjqtclsfmfeznwvm29dqvuwddt3cqmziszf0rjddxho8eis"

    .line 68
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "nHptjiXlt3g8mcraXYRDpYFT"

    .line 69
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "nf3udjhnnsbe99qg04j7oslck4w1yp2geewcy1kp6wskbu5w"

    .line 70
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "pFcwt2MaALYf70POa7bIqe0J"

    .line 71
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "q3er6vs0dkawy15skjeuktf7l4eam438wn5jkts2j7fpf2y3"

    .line 72
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string/jumbo v1, "tsvezhhlefbdj1jbkohynipehgtpk353sfonvbtlyxaraqxy"

    .line 73
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string/jumbo v1, "wnDg0lPt0wcYGJSiHRwHBhD4"

    .line 74
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected constructor <init>()V
    .registers 5

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 93
    iput-object v0, p0, Lcn/leancloud/core/AppRouter;->retrofit:Lretrofit2/Retrofit;

    .line 94
    iput-object v0, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    .line 95
    new-instance v0, Lcn/leancloud/service/AppAccessEndpoint;

    invoke-direct {v0}, Lcn/leancloud/service/AppAccessEndpoint;-><init>()V

    iput-object v0, p0, Lcn/leancloud/core/AppRouter;->customizedEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    .line 98
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    const-wide/16 v1, 0xf

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 99
    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xa

    .line 100
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 101
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v1, Lcn/leancloud/core/LoggingInterceptor;

    invoke-direct {v1}, Lcn/leancloud/core/LoggingInterceptor;-><init>()V

    .line 102
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v1, Lcn/leancloud/network/DNSDetoxicant;

    invoke-direct {v1}, Lcn/leancloud/network/DNSDetoxicant;-><init>()V

    .line 103
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->dns(Lokhttp3/Dns;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    .line 105
    new-instance v1, Lretrofit2/Retrofit$Builder;

    invoke-direct {v1}, Lretrofit2/Retrofit$Builder;-><init>()V

    const-string v2, "https://app-router.com"

    .line 106
    invoke-virtual {v1, v2}, Lretrofit2/Retrofit$Builder;->baseUrl(Ljava/lang/String;)Lretrofit2/Retrofit$Builder;

    move-result-object v1

    .line 107
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getRetrofitConverterFactory()Lretrofit2/Converter$Factory;

    move-result-object v2

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit$Builder;->addConverterFactory(Lretrofit2/Converter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object v1

    .line 108
    invoke-static {}, Lretrofit2/adapter/rxjava2/RxJava2CallAdapterFactory;->create()Lretrofit2/adapter/rxjava2/RxJava2CallAdapterFactory;

    move-result-object v2

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit$Builder;->addCallAdapterFactory(Lretrofit2/CallAdapter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object v1

    .line 109
    invoke-virtual {v1, v0}, Lretrofit2/Retrofit$Builder;->client(Lokhttp3/OkHttpClient;)Lretrofit2/Retrofit$Builder;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Lretrofit2/Retrofit$Builder;->build()Lretrofit2/Retrofit;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/core/AppRouter;->retrofit:Lretrofit2/Retrofit;

    return-void
.end method

.method static synthetic access$000()Lcn/leancloud/LCLogger;
    .registers 1

    .line 30
    sget-object v0, Lcn/leancloud/core/AppRouter;->LOGGER:Lcn/leancloud/LCLogger;

    return-object v0
.end method

.method static synthetic access$100(Lcn/leancloud/core/AppRouter;)Lcn/leancloud/service/AppAccessEndpoint;
    .registers 1

    .line 30
    iget-object p0, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    return-object p0
.end method

.method static synthetic access$102(Lcn/leancloud/core/AppRouter;Lcn/leancloud/service/AppAccessEndpoint;)Lcn/leancloud/service/AppAccessEndpoint;
    .registers 2

    .line 30
    iput-object p1, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    return-object p1
.end method

.method private fetchRTMServerFromRemote(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/reactivex/Observable;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/service/RTMConnectionServerResponse;",
            ">;"
        }
    .end annotation

    .line 284
    sget-object v0, Lcn/leancloud/core/AppRouter;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fetchRTMServerFromRemote. router="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", appId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", installationId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 286
    iget-object v0, p0, Lcn/leancloud/core/AppRouter;->retrofit:Lretrofit2/Retrofit;

    invoke-virtual {v0}, Lretrofit2/Retrofit;->newBuilder()Lretrofit2/Retrofit$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lretrofit2/Retrofit$Builder;->baseUrl(Ljava/lang/String;)Lretrofit2/Retrofit$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lretrofit2/Retrofit$Builder;->build()Lretrofit2/Retrofit;

    move-result-object v0

    .line 287
    const-class v1, Lcn/leancloud/service/AppRouterService;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/service/AppRouterService;

    .line 288
    invoke-interface {v0, p2, p3, p4}, Lcn/leancloud/service/AppRouterService;->getRTMConnectionServer(Ljava/lang/String;Ljava/lang/String;I)Lio/reactivex/Observable;

    move-result-object p3

    .line 289
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isAsynchronized()Z

    move-result p4

    if-eqz p4, :cond_50

    .line 290
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p4

    invoke-virtual {p3, p4}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p3

    .line 292
    :cond_50
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultScheduler()Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    move-result-object p4

    if-eqz p4, :cond_5e

    .line 294
    invoke-interface {p4}, Lcn/leancloud/core/AppConfiguration$SchedulerCreator;->create()Lio/reactivex/Scheduler;

    move-result-object p4

    invoke-virtual {p3, p4}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p3

    .line 296
    :cond_5e
    new-instance p4, Lcn/leancloud/core/AppRouter$3;

    invoke-direct {p4, p0, p2, p1}, Lcn/leancloud/core/AppRouter$3;-><init>(Lcn/leancloud/core/AppRouter;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method private fetchServerFromRemote(Ljava/lang/String;Lcn/leancloud/core/LeanService;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/core/LeanService;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 145
    invoke-virtual {p0, p1}, Lcn/leancloud/core/AppRouter;->fetchServerHostsInBackground(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/core/AppRouter$1;

    invoke-direct {v0, p0, p2}, Lcn/leancloud/core/AppRouter$1;-><init>(Lcn/leancloud/core/AppRouter;Lcn/leancloud/core/LeanService;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public static getAppRegion(Ljava/lang/String;)Lcn/leancloud/core/LeanCloud$REGION;
    .registers 3

    .line 78
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getRegion()Lcn/leancloud/core/LeanCloud$REGION;

    move-result-object v0

    sget-object v1, Lcn/leancloud/core/LeanCloud$REGION;->NorthChina:Lcn/leancloud/core/LeanCloud$REGION;

    if-eq v0, v1, :cond_d

    .line 79
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getRegion()Lcn/leancloud/core/LeanCloud$REGION;

    move-result-object p0

    return-object p0

    .line 81
    :cond_d
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 82
    sget-object p0, Lcn/leancloud/core/LeanCloud$REGION;->NorthChina:Lcn/leancloud/core/LeanCloud$REGION;

    return-object p0

    :cond_16
    const-string v0, "-MdYXbMMI"

    .line 84
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_35

    sget-object v0, Lcn/leancloud/core/AppRouter;->NorthAmericaSpecialApps:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_35

    :cond_27
    const-string v0, "-9Nh9j0Va"

    .line 87
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_32

    .line 88
    sget-object p0, Lcn/leancloud/core/LeanCloud$REGION;->EastChina:Lcn/leancloud/core/LeanCloud$REGION;

    return-object p0

    .line 90
    :cond_32
    sget-object p0, Lcn/leancloud/core/LeanCloud$REGION;->NorthChina:Lcn/leancloud/core/LeanCloud$REGION;

    return-object p0

    .line 85
    :cond_35
    :goto_35
    sget-object p0, Lcn/leancloud/core/LeanCloud$REGION;->NorthAmerica:Lcn/leancloud/core/LeanCloud$REGION;

    return-object p0
.end method

.method private getEndpoint(Ljava/lang/String;Lcn/leancloud/core/LeanService;Z)Lio/reactivex/Observable;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/core/LeanService;",
            "Z)",
            "Lio/reactivex/Observable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 193
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_14

    .line 194
    sget-object p1, Lcn/leancloud/core/AppRouter;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application id is empty."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->e(Ljava/lang/String;)V

    .line 195
    invoke-static {v1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 197
    :cond_14
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x8

    if-gt v0, v2, :cond_35

    .line 198
    sget-object p2, Lcn/leancloud/core/AppRouter;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "application id is invalid(too short):"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcn/leancloud/LCLogger;->e(Ljava/lang/String;)V

    .line 199
    invoke-static {v1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 201
    :cond_35
    iget-object v0, p0, Lcn/leancloud/core/AppRouter;->customizedEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {v0, p2}, Lcn/leancloud/service/AppAccessEndpoint;->getServerHost(Lcn/leancloud/core/LeanService;)Ljava/lang/String;

    move-result-object v0

    .line 202
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_46

    .line 203
    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_46
    if-eqz p3, :cond_4d

    .line 208
    invoke-direct {p0, p1, p2}, Lcn/leancloud/core/AppRouter;->fetchServerFromRemote(Ljava/lang/String;Lcn/leancloud/core/LeanService;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 211
    :cond_4d
    iget-object p3, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    const/4 v0, 0x1

    if-nez p3, :cond_90

    .line 212
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultSetting()Lcn/leancloud/cache/SystemSetting;

    move-result-object p3

    const/4 v2, 0x0

    if-eqz p3, :cond_62

    .line 215
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/core/AppRouter;->getPersistenceKeyZone(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p3, v3, p1, v1}, Lcn/leancloud/cache/SystemSetting;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_63

    :cond_62
    move-object p3, v2

    .line 217
    :goto_63
    invoke-static {p3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_86

    .line 218
    const-class v3, Lcn/leancloud/service/AppAccessEndpoint;

    invoke-static {p3, v3}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcn/leancloud/service/AppAccessEndpoint;

    iput-object p3, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    .line 219
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    .line 220
    iget-object p3, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {p3}, Lcn/leancloud/service/AppAccessEndpoint;->getTtl()J

    move-result-wide v5

    cmp-long p3, v3, v5

    if-lez p3, :cond_86

    .line 221
    iput-object v2, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    .line 224
    :cond_86
    iget-object p3, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    if-nez p3, :cond_90

    .line 225
    invoke-virtual {p0, p1}, Lcn/leancloud/core/AppRouter;->buildDefaultEndpoint(Ljava/lang/String;)Lcn/leancloud/service/AppAccessEndpoint;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    .line 230
    :cond_90
    sget-object p1, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanService:[I

    invoke-virtual {p2}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result p2

    aget p1, p1, p2

    if-eq p1, v0, :cond_c3

    const/4 p2, 0x2

    if-eq p1, p2, :cond_bc

    const/4 p2, 0x3

    if-eq p1, p2, :cond_b5

    const/4 p2, 0x4

    if-eq p1, p2, :cond_ae

    const/4 p2, 0x5

    if-eq p1, p2, :cond_a7

    goto :goto_c9

    .line 244
    :cond_a7
    iget-object p1, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getStatsServer()Ljava/lang/String;

    move-result-object v1

    goto :goto_c9

    .line 241
    :cond_ae
    iget-object p1, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getRtmRouterServer()Ljava/lang/String;

    move-result-object v1

    goto :goto_c9

    .line 238
    :cond_b5
    iget-object p1, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getPushServer()Ljava/lang/String;

    move-result-object v1

    goto :goto_c9

    .line 235
    :cond_bc
    iget-object p1, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getEngineServer()Ljava/lang/String;

    move-result-object v1

    goto :goto_c9

    .line 232
    :cond_c3
    iget-object p1, p0, Lcn/leancloud/core/AppRouter;->defaultEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getApiServer()Ljava/lang/String;

    move-result-object v1

    .line 249
    :goto_c9
    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_e6

    const-string p1, "http"

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_e6

    .line 250
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "https://"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 252
    :cond_e6
    invoke-static {v1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public static declared-synchronized getInstance()Lcn/leancloud/core/AppRouter;
    .registers 2

    const-class v0, Lcn/leancloud/core/AppRouter;

    monitor-enter v0

    .line 36
    :try_start_3
    sget-object v1, Lcn/leancloud/core/AppRouter;->INSTANCE:Lcn/leancloud/core/AppRouter;

    if-nez v1, :cond_e

    .line 37
    new-instance v1, Lcn/leancloud/core/AppRouter;

    invoke-direct {v1}, Lcn/leancloud/core/AppRouter;-><init>()V

    sput-object v1, Lcn/leancloud/core/AppRouter;->INSTANCE:Lcn/leancloud/core/AppRouter;

    .line 39
    :cond_e
    sget-object v1, Lcn/leancloud/core/AppRouter;->INSTANCE:Lcn/leancloud/core/AppRouter;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method protected buildDefaultEndpoint(Ljava/lang/String;)Lcn/leancloud/service/AppAccessEndpoint;
    .registers 11

    if-eqz p1, :cond_a7

    .line 114
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    if-gt v0, v1, :cond_c

    goto/16 :goto_a7

    .line 117
    :cond_c
    new-instance v0, Lcn/leancloud/service/AppAccessEndpoint;

    invoke-direct {v0}, Lcn/leancloud/service/AppAccessEndpoint;-><init>()V

    const/4 v2, 0x0

    .line 118
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 119
    invoke-static {p1}, Lcn/leancloud/core/AppRouter;->getAppRegion(Ljava/lang/String;)Lcn/leancloud/core/LeanCloud$REGION;

    move-result-object p1

    .line 121
    sget-object v3, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanCloud$REGION:[I

    invoke-virtual {p1}, Lcn/leancloud/core/LeanCloud$REGION;->ordinal()I

    move-result p1

    aget p1, v3, p1

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq p1, v5, :cond_3f

    if-eq p1, v4, :cond_3c

    if-eq p1, v3, :cond_39

    .line 132
    sget-object p1, Lcn/leancloud/core/AppRouter;->LOGGER:Lcn/leancloud/LCLogger;

    const-string v6, "Invalid region"

    invoke-virtual {p1, v6}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    const-string p1, ""

    goto :goto_41

    :cond_39
    const-string p1, "lncldglobal.com"

    goto :goto_41

    :cond_3c
    const-string p1, "lncldapi.com"

    goto :goto_41

    :cond_3f
    const-string p1, "lncld.net"

    :goto_41
    new-array v6, v3, [Ljava/lang/Object;

    aput-object v1, v6, v2

    .line 135
    sget-object v7, Lcn/leancloud/core/AppRouter;->DEFAULT_SERVER_API:Ljava/lang/String;

    aput-object v7, v6, v5

    aput-object p1, v6, v4

    const-string v7, "https://%s.%s.%s"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcn/leancloud/service/AppAccessEndpoint;->setApiServer(Ljava/lang/String;)V

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v1, v6, v2

    .line 136
    sget-object v8, Lcn/leancloud/core/AppRouter;->DEFAULT_SERVER_ENGINE:Ljava/lang/String;

    aput-object v8, v6, v5

    aput-object p1, v6, v4

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcn/leancloud/service/AppAccessEndpoint;->setEngineServer(Ljava/lang/String;)V

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v1, v6, v2

    .line 137
    sget-object v8, Lcn/leancloud/core/AppRouter;->DEFAULT_SERVER_PUSH:Ljava/lang/String;

    aput-object v8, v6, v5

    aput-object p1, v6, v4

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcn/leancloud/service/AppAccessEndpoint;->setPushServer(Ljava/lang/String;)V

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v1, v6, v2

    .line 138
    sget-object v8, Lcn/leancloud/core/AppRouter;->DEFAULT_SERVER_RTM_ROUTER:Ljava/lang/String;

    aput-object v8, v6, v5

    aput-object p1, v6, v4

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcn/leancloud/service/AppAccessEndpoint;->setRtmRouterServer(Ljava/lang/String;)V

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v2

    .line 139
    sget-object v1, Lcn/leancloud/core/AppRouter;->DEFAULT_SERVER_STAT:Ljava/lang/String;

    aput-object v1, v3, v5

    aput-object p1, v3, v4

    invoke-static {v7, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/service/AppAccessEndpoint;->setStatsServer(Ljava/lang/String;)V

    .line 140
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    const-wide/32 v3, 0x8ca0

    add-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcn/leancloud/service/AppAccessEndpoint;->setTtl(J)V

    return-object v0

    :cond_a7
    :goto_a7
    const/4 p1, 0x0

    return-object p1
.end method

.method protected clearEndpoints()V
    .registers 2

    .line 185
    iget-object v0, p0, Lcn/leancloud/core/AppRouter;->customizedEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {v0}, Lcn/leancloud/service/AppAccessEndpoint;->reset()V

    return-void
.end method

.method public fetchRTMConnectionServer(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Lio/reactivex/Observable;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IZ)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/service/RTMConnectionServerResponse;",
            ">;"
        }
    .end annotation

    if-nez p5, :cond_46

    .line 315
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultSetting()Lcn/leancloud/cache/SystemSetting;

    move-result-object p5

    if-eqz p5, :cond_46

    const/4 v0, 0x0

    .line 317
    invoke-virtual {p0, p2, v0}, Lcn/leancloud/core/AppRouter;->getPersistenceKeyZone(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {p5, v1, p1, v2}, Lcn/leancloud/cache/SystemSetting;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 318
    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_46

    .line 320
    :try_start_19
    const-class v2, Lcn/leancloud/service/RTMConnectionServerResponse;

    invoke-static {v1, v2}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/service/RTMConnectionServerResponse;

    .line 321
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 322
    invoke-virtual {v1}, Lcn/leancloud/service/RTMConnectionServerResponse;->getTtl()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-lez v2, :cond_38

    .line 324
    invoke-virtual {p0, p2, v0}, Lcn/leancloud/core/AppRouter;->getPersistenceKeyZone(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p5, v1, p1}, Lcn/leancloud/cache/SystemSetting;->removeKey(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_38
    if-eqz v1, :cond_46

    .line 328
    invoke-static {v1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_3e} :catch_3f

    return-object p1

    .line 332
    :catch_3f
    invoke-virtual {p0, p2, v0}, Lcn/leancloud/core/AppRouter;->getPersistenceKeyZone(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p5, v0, p1}, Lcn/leancloud/cache/SystemSetting;->removeKey(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    :cond_46
    invoke-direct {p0, p1, p2, p3, p4}, Lcn/leancloud/core/AppRouter;->fetchRTMServerFromRemote(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public fetchServerHostsInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/service/AppAccessEndpoint;",
            ">;"
        }
    .end annotation

    .line 256
    iget-object v0, p0, Lcn/leancloud/core/AppRouter;->retrofit:Lretrofit2/Retrofit;

    const-class v1, Lcn/leancloud/service/AppRouterService;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/service/AppRouterService;

    .line 257
    invoke-interface {v0, p1}, Lcn/leancloud/service/AppRouterService;->getRouter(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    .line 258
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isAsynchronized()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 259
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 261
    :cond_1c
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultScheduler()Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 263
    invoke-interface {v1}, Lcn/leancloud/core/AppConfiguration$SchedulerCreator;->create()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 265
    :cond_2a
    new-instance v1, Lcn/leancloud/core/AppRouter$2;

    invoke-direct {v1, p0, p1}, Lcn/leancloud/core/AppRouter$2;-><init>(Lcn/leancloud/core/AppRouter;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public freezeEndpoint(Lcn/leancloud/core/LeanService;Ljava/lang/String;)V
    .registers 4

    .line 181
    iget-object v0, p0, Lcn/leancloud/core/AppRouter;->customizedEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/service/AppAccessEndpoint;->freezeEndpoint(Lcn/leancloud/core/LeanService;Ljava/lang/String;)V

    return-void
.end method

.method public getEndpoint(Ljava/lang/String;Lcn/leancloud/core/LeanService;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/core/LeanService;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 189
    invoke-direct {p0, p1, p2, v0}, Lcn/leancloud/core/AppRouter;->getEndpoint(Ljava/lang/String;Lcn/leancloud/core/LeanService;Z)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method protected getPersistenceKeyZone(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 4

    if-eqz p2, :cond_12

    .line 342
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "com.avos.avoscloud.approuter."

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 344
    :cond_12
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "com.avos.push.router.server.cache"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hasFrozenEndpoint()Z
    .registers 2

    .line 177
    iget-object v0, p0, Lcn/leancloud/core/AppRouter;->customizedEndpoint:Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {v0}, Lcn/leancloud/service/AppAccessEndpoint;->hasSpecifiedEndpoint()Z

    move-result v0

    return v0
.end method

###### Class cn.leancloud.core.AppRouter.AnonymousClass1 (cn.leancloud.core.AppRouter$1)
.class Lcn/leancloud/core/AppRouter$1;
.super Ljava/lang/Object;
.source "AppRouter.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/AppRouter;->fetchServerFromRemote(Ljava/lang/String;Lcn/leancloud/core/LeanService;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/service/AppAccessEndpoint;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/AppRouter;

.field final synthetic val$service:Lcn/leancloud/core/LeanService;


# direct methods
.method constructor <init>(Lcn/leancloud/core/AppRouter;Lcn/leancloud/core/LeanService;)V
    .registers 3

    .line 145
    iput-object p1, p0, Lcn/leancloud/core/AppRouter$1;->this$0:Lcn/leancloud/core/AppRouter;

    iput-object p2, p0, Lcn/leancloud/core/AppRouter$1;->val$service:Lcn/leancloud/core/LeanService;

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

    .line 145
    check-cast p1, Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/AppRouter$1;->apply(Lcn/leancloud/service/AppAccessEndpoint;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcn/leancloud/service/AppAccessEndpoint;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    sget-object v0, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanService:[I

    iget-object v1, p0, Lcn/leancloud/core/AppRouter$1;->val$service:Lcn/leancloud/core/LeanService;

    invoke-virtual {v1}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_30

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2b

    const/4 v1, 0x3

    if-eq v0, v1, :cond_26

    const/4 v1, 0x4

    if-eq v0, v1, :cond_21

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1c

    const-string p1, ""

    goto :goto_34

    .line 163
    :cond_1c
    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getStatsServer()Ljava/lang/String;

    move-result-object p1

    goto :goto_34

    .line 160
    :cond_21
    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getRtmRouterServer()Ljava/lang/String;

    move-result-object p1

    goto :goto_34

    .line 157
    :cond_26
    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getPushServer()Ljava/lang/String;

    move-result-object p1

    goto :goto_34

    .line 154
    :cond_2b
    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getEngineServer()Ljava/lang/String;

    move-result-object p1

    goto :goto_34

    .line 151
    :cond_30
    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getApiServer()Ljava/lang/String;

    move-result-object p1

    .line 168
    :goto_34
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_51

    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_51

    .line 169
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_51
    return-object p1
.end method

###### Class cn.leancloud.core.AppRouter.AnonymousClass2 (cn.leancloud.core.AppRouter$2)
.class Lcn/leancloud/core/AppRouter$2;
.super Ljava/lang/Object;
.source "AppRouter.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/AppRouter;->fetchServerHostsInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/service/AppAccessEndpoint;",
        "Lcn/leancloud/service/AppAccessEndpoint;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/AppRouter;

.field final synthetic val$appId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/AppRouter;Ljava/lang/String;)V
    .registers 3

    .line 265
    iput-object p1, p0, Lcn/leancloud/core/AppRouter$2;->this$0:Lcn/leancloud/core/AppRouter;

    iput-object p2, p0, Lcn/leancloud/core/AppRouter$2;->val$appId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/service/AppAccessEndpoint;)Lcn/leancloud/service/AppAccessEndpoint;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 269
    invoke-static {}, Lcn/leancloud/core/AppRouter;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 270
    iget-object v0, p0, Lcn/leancloud/core/AppRouter$2;->this$0:Lcn/leancloud/core/AppRouter;

    invoke-static {v0, p1}, Lcn/leancloud/core/AppRouter;->access$102(Lcn/leancloud/core/AppRouter;Lcn/leancloud/service/AppAccessEndpoint;)Lcn/leancloud/service/AppAccessEndpoint;

    .line 271
    iget-object v0, p0, Lcn/leancloud/core/AppRouter$2;->this$0:Lcn/leancloud/core/AppRouter;

    invoke-static {v0}, Lcn/leancloud/core/AppRouter;->access$100(Lcn/leancloud/core/AppRouter;)Lcn/leancloud/service/AppAccessEndpoint;

    move-result-object v0

    invoke-virtual {p1}, Lcn/leancloud/service/AppAccessEndpoint;->getTtl()J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    add-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcn/leancloud/service/AppAccessEndpoint;->setTtl(J)V

    .line 272
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultSetting()Lcn/leancloud/cache/SystemSetting;

    move-result-object p1

    if-eqz p1, :cond_43

    .line 274
    iget-object v0, p0, Lcn/leancloud/core/AppRouter$2;->this$0:Lcn/leancloud/core/AppRouter;

    invoke-static {v0}, Lcn/leancloud/core/AppRouter;->access$100(Lcn/leancloud/core/AppRouter;)Lcn/leancloud/service/AppAccessEndpoint;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 275
    iget-object v1, p0, Lcn/leancloud/core/AppRouter$2;->this$0:Lcn/leancloud/core/AppRouter;

    iget-object v2, p0, Lcn/leancloud/core/AppRouter$2;->val$appId:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcn/leancloud/core/AppRouter;->getPersistenceKeyZone(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcn/leancloud/core/AppRouter$2;->val$appId:Ljava/lang/String;

    invoke-interface {p1, v1, v2, v0}, Lcn/leancloud/cache/SystemSetting;->saveString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    :cond_43
    iget-object p1, p0, Lcn/leancloud/core/AppRouter$2;->this$0:Lcn/leancloud/core/AppRouter;

    invoke-static {p1}, Lcn/leancloud/core/AppRouter;->access$100(Lcn/leancloud/core/AppRouter;)Lcn/leancloud/service/AppAccessEndpoint;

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

    .line 265
    check-cast p1, Lcn/leancloud/service/AppAccessEndpoint;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/AppRouter$2;->apply(Lcn/leancloud/service/AppAccessEndpoint;)Lcn/leancloud/service/AppAccessEndpoint;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.AppRouter.AnonymousClass3 (cn.leancloud.core.AppRouter$3)
.class Lcn/leancloud/core/AppRouter$3;
.super Ljava/lang/Object;
.source "AppRouter.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/AppRouter;->fetchRTMServerFromRemote(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/service/RTMConnectionServerResponse;",
        "Lcn/leancloud/service/RTMConnectionServerResponse;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/core/AppRouter;

.field final synthetic val$appId:Ljava/lang/String;

.field final synthetic val$routerHost:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/core/AppRouter;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 296
    iput-object p1, p0, Lcn/leancloud/core/AppRouter$3;->this$0:Lcn/leancloud/core/AppRouter;

    iput-object p2, p0, Lcn/leancloud/core/AppRouter$3;->val$appId:Ljava/lang/String;

    iput-object p3, p0, Lcn/leancloud/core/AppRouter$3;->val$routerHost:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/service/RTMConnectionServerResponse;)Lcn/leancloud/service/RTMConnectionServerResponse;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 299
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultSetting()Lcn/leancloud/cache/SystemSetting;

    move-result-object v0

    if-eqz p1, :cond_29

    if-eqz v0, :cond_29

    .line 301
    invoke-virtual {p1}, Lcn/leancloud/service/RTMConnectionServerResponse;->getTtl()J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    add-long/2addr v1, v3

    invoke-virtual {p1, v1, v2}, Lcn/leancloud/service/RTMConnectionServerResponse;->setTtl(J)V

    .line 302
    invoke-static {p1}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 303
    iget-object v2, p0, Lcn/leancloud/core/AppRouter$3;->this$0:Lcn/leancloud/core/AppRouter;

    iget-object v3, p0, Lcn/leancloud/core/AppRouter$3;->val$appId:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcn/leancloud/core/AppRouter;->getPersistenceKeyZone(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcn/leancloud/core/AppRouter$3;->val$routerHost:Ljava/lang/String;

    invoke-interface {v0, v2, v3, v1}, Lcn/leancloud/cache/SystemSetting;->saveString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_29
    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 296
    check-cast p1, Lcn/leancloud/service/RTMConnectionServerResponse;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/AppRouter$3;->apply(Lcn/leancloud/service/RTMConnectionServerResponse;)Lcn/leancloud/service/RTMConnectionServerResponse;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.core.AppRouter.AnonymousClass4 (cn.leancloud.core.AppRouter$4)
.class synthetic Lcn/leancloud/core/AppRouter$4;
.super Ljava/lang/Object;
.source "AppRouter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/core/AppRouter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$cn$leancloud$core$LeanCloud$REGION:[I

.field static final synthetic $SwitchMap$cn$leancloud$core$LeanService:[I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 149
    invoke-static {}, Lcn/leancloud/core/LeanService;->values()[Lcn/leancloud/core/LeanService;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanService:[I

    const/4 v1, 0x1

    :try_start_a
    sget-object v2, Lcn/leancloud/core/LeanService;->API:Lcn/leancloud/core/LeanService;

    invoke-virtual {v2}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_12} :catch_12

    :catch_12
    const/4 v0, 0x2

    :try_start_13
    sget-object v2, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanService:[I

    sget-object v3, Lcn/leancloud/core/LeanService;->ENGINE:Lcn/leancloud/core/LeanService;

    invoke-virtual {v3}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_1d} :catch_1d

    :catch_1d
    const/4 v2, 0x3

    :try_start_1e
    sget-object v3, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanService:[I

    sget-object v4, Lcn/leancloud/core/LeanService;->PUSH:Lcn/leancloud/core/LeanService;

    invoke-virtual {v4}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v3, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanService:[I

    sget-object v4, Lcn/leancloud/core/LeanService;->RTM:Lcn/leancloud/core/LeanService;

    invoke-virtual {v4}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v4

    const/4 v5, 0x4

    aput v5, v3, v4
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v3, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanService:[I

    sget-object v4, Lcn/leancloud/core/LeanService;->STATS:Lcn/leancloud/core/LeanService;

    invoke-virtual {v4}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v4

    const/4 v5, 0x5

    aput v5, v3, v4
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    .line 121
    :catch_3e
    invoke-static {}, Lcn/leancloud/core/LeanCloud$REGION;->values()[Lcn/leancloud/core/LeanCloud$REGION;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanCloud$REGION:[I

    :try_start_47
    sget-object v4, Lcn/leancloud/core/LeanCloud$REGION;->NorthChina:Lcn/leancloud/core/LeanCloud$REGION;

    invoke-virtual {v4}, Lcn/leancloud/core/LeanCloud$REGION;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_4f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_47 .. :try_end_4f} :catch_4f

    :catch_4f
    :try_start_4f
    sget-object v1, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanCloud$REGION:[I

    sget-object v3, Lcn/leancloud/core/LeanCloud$REGION;->EastChina:Lcn/leancloud/core/LeanCloud$REGION;

    invoke-virtual {v3}, Lcn/leancloud/core/LeanCloud$REGION;->ordinal()I

    move-result v3

    aput v0, v1, v3
    :try_end_59
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4f .. :try_end_59} :catch_59

    :catch_59
    :try_start_59
    sget-object v0, Lcn/leancloud/core/AppRouter$4;->$SwitchMap$cn$leancloud$core$LeanCloud$REGION:[I

    sget-object v1, Lcn/leancloud/core/LeanCloud$REGION;->NorthAmerica:Lcn/leancloud/core/LeanCloud$REGION;

    invoke-virtual {v1}, Lcn/leancloud/core/LeanCloud$REGION;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_63
    .catch Ljava/lang/NoSuchFieldError; {:try_start_59 .. :try_end_63} :catch_63

    :catch_63
    return-void
.end method
