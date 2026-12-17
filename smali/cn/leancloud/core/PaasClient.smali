###### Class cn.leancloud.core.PaasClient (cn.leancloud.core.PaasClient)
.class public Lcn/leancloud/core/PaasClient;
.super Ljava/lang/Object;
.source "PaasClient.java"


# static fields
.field private static apiService:Lcn/leancloud/service/APIService;

.field private static globalHttpClient:Lokhttp3/OkHttpClient;

.field private static pushClient:Lcn/leancloud/core/PushClient;

.field private static pushService:Lcn/leancloud/service/PushService;

.field private static storageClient:Lcn/leancloud/core/StorageClient;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcn/leancloud/service/APIService;
    .registers 1

    .line 19
    sget-object v0, Lcn/leancloud/core/PaasClient;->apiService:Lcn/leancloud/service/APIService;

    return-object v0
.end method

.method static synthetic access$002(Lcn/leancloud/service/APIService;)Lcn/leancloud/service/APIService;
    .registers 1

    .line 19
    sput-object p0, Lcn/leancloud/core/PaasClient;->apiService:Lcn/leancloud/service/APIService;

    return-object p0
.end method

.method static synthetic access$102(Lcn/leancloud/core/StorageClient;)Lcn/leancloud/core/StorageClient;
    .registers 1

    .line 19
    sput-object p0, Lcn/leancloud/core/PaasClient;->storageClient:Lcn/leancloud/core/StorageClient;

    return-object p0
.end method

.method public static getGlobalOkHttpClient()Lokhttp3/OkHttpClient;
    .registers 4

    .line 27
    sget-object v0, Lcn/leancloud/core/PaasClient;->globalHttpClient:Lokhttp3/OkHttpClient;

    if-nez v0, :cond_40

    .line 28
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    const-wide/16 v1, 0xf

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 29
    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xa

    .line 30
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 31
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v1, Lcn/leancloud/core/RequestPaddingInterceptor;

    invoke-direct {v1}, Lcn/leancloud/core/RequestPaddingInterceptor;-><init>()V

    .line 32
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v1, Lcn/leancloud/core/LoggingInterceptor;

    invoke-direct {v1}, Lcn/leancloud/core/LoggingInterceptor;-><init>()V

    .line 33
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v1, Lcn/leancloud/network/DNSDetoxicant;

    invoke-direct {v1}, Lcn/leancloud/network/DNSDetoxicant;-><init>()V

    .line 34
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->dns(Lokhttp3/Dns;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 35
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    sput-object v0, Lcn/leancloud/core/PaasClient;->globalHttpClient:Lokhttp3/OkHttpClient;

    .line 37
    :cond_40
    sget-object v0, Lcn/leancloud/core/PaasClient;->globalHttpClient:Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method public static getPushClient()Lcn/leancloud/core/PushClient;
    .registers 4

    .line 79
    sget-object v0, Lcn/leancloud/core/PaasClient;->pushService:Lcn/leancloud/service/PushService;

    if-nez v0, :cond_58

    .line 80
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getGlobalOkHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    .line 81
    invoke-static {}, Lcn/leancloud/core/AppRouter;->getInstance()Lcn/leancloud/core/AppRouter;

    move-result-object v1

    .line 82
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getApplicationId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcn/leancloud/core/LeanService;->PUSH:Lcn/leancloud/core/LeanService;

    invoke-virtual {v1, v2, v3}, Lcn/leancloud/core/AppRouter;->getEndpoint(Ljava/lang/String;Lcn/leancloud/core/LeanService;)Lio/reactivex/Observable;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 83
    new-instance v2, Lretrofit2/Retrofit$Builder;

    invoke-direct {v2}, Lretrofit2/Retrofit$Builder;-><init>()V

    .line 84
    invoke-virtual {v2, v1}, Lretrofit2/Retrofit$Builder;->baseUrl(Ljava/lang/String;)Lretrofit2/Retrofit$Builder;

    move-result-object v1

    .line 85
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getRetrofitConverterFactory()Lretrofit2/Converter$Factory;

    move-result-object v2

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit$Builder;->addConverterFactory(Lretrofit2/Converter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object v1

    .line 86
    invoke-static {}, Lretrofit2/adapter/rxjava2/RxJava2CallAdapterFactory;->create()Lretrofit2/adapter/rxjava2/RxJava2CallAdapterFactory;

    move-result-object v2

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit$Builder;->addCallAdapterFactory(Lretrofit2/CallAdapter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object v1

    .line 87
    invoke-virtual {v1, v0}, Lretrofit2/Retrofit$Builder;->client(Lokhttp3/OkHttpClient;)Lretrofit2/Retrofit$Builder;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Lretrofit2/Retrofit$Builder;->build()Lretrofit2/Retrofit;

    move-result-object v0

    .line 89
    const-class v1, Lcn/leancloud/service/PushService;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/service/PushService;

    sput-object v0, Lcn/leancloud/core/PaasClient;->pushService:Lcn/leancloud/service/PushService;

    .line 90
    new-instance v0, Lcn/leancloud/core/PushClient;

    sget-object v1, Lcn/leancloud/core/PaasClient;->pushService:Lcn/leancloud/service/PushService;

    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isAsynchronized()Z

    move-result v2

    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultScheduler()Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcn/leancloud/core/PushClient;-><init>(Lcn/leancloud/service/PushService;ZLcn/leancloud/core/AppConfiguration$SchedulerCreator;)V

    sput-object v0, Lcn/leancloud/core/PaasClient;->pushClient:Lcn/leancloud/core/PushClient;

    .line 92
    :cond_58
    sget-object v0, Lcn/leancloud/core/PaasClient;->pushClient:Lcn/leancloud/core/PushClient;

    return-object v0
.end method

.method public static getStorageClient()Lcn/leancloud/core/StorageClient;
    .registers 4

    .line 62
    sget-object v0, Lcn/leancloud/core/PaasClient;->apiService:Lcn/leancloud/service/APIService;

    if-nez v0, :cond_58

    .line 63
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getGlobalOkHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    .line 64
    invoke-static {}, Lcn/leancloud/core/AppRouter;->getInstance()Lcn/leancloud/core/AppRouter;

    move-result-object v1

    .line 65
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getApplicationId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcn/leancloud/core/LeanService;->API:Lcn/leancloud/core/LeanService;

    invoke-virtual {v1, v2, v3}, Lcn/leancloud/core/AppRouter;->getEndpoint(Ljava/lang/String;Lcn/leancloud/core/LeanService;)Lio/reactivex/Observable;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 66
    new-instance v2, Lretrofit2/Retrofit$Builder;

    invoke-direct {v2}, Lretrofit2/Retrofit$Builder;-><init>()V

    .line 67
    invoke-virtual {v2, v1}, Lretrofit2/Retrofit$Builder;->baseUrl(Ljava/lang/String;)Lretrofit2/Retrofit$Builder;

    move-result-object v1

    .line 68
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getRetrofitConverterFactory()Lretrofit2/Converter$Factory;

    move-result-object v2

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit$Builder;->addConverterFactory(Lretrofit2/Converter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object v1

    .line 69
    invoke-static {}, Lretrofit2/adapter/rxjava2/RxJava2CallAdapterFactory;->create()Lretrofit2/adapter/rxjava2/RxJava2CallAdapterFactory;

    move-result-object v2

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit$Builder;->addCallAdapterFactory(Lretrofit2/CallAdapter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object v1

    .line 70
    invoke-virtual {v1, v0}, Lretrofit2/Retrofit$Builder;->client(Lokhttp3/OkHttpClient;)Lretrofit2/Retrofit$Builder;

    move-result-object v0

    .line 71
    invoke-virtual {v0}, Lretrofit2/Retrofit$Builder;->build()Lretrofit2/Retrofit;

    move-result-object v0

    .line 72
    const-class v1, Lcn/leancloud/service/APIService;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/service/APIService;

    sput-object v0, Lcn/leancloud/core/PaasClient;->apiService:Lcn/leancloud/service/APIService;

    .line 73
    new-instance v0, Lcn/leancloud/core/StorageClient;

    sget-object v1, Lcn/leancloud/core/PaasClient;->apiService:Lcn/leancloud/service/APIService;

    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isAsynchronized()Z

    move-result v2

    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultScheduler()Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcn/leancloud/core/StorageClient;-><init>(Lcn/leancloud/service/APIService;ZLcn/leancloud/core/AppConfiguration$SchedulerCreator;)V

    sput-object v0, Lcn/leancloud/core/PaasClient;->storageClient:Lcn/leancloud/core/StorageClient;

    .line 75
    :cond_58
    sget-object v0, Lcn/leancloud/core/PaasClient;->storageClient:Lcn/leancloud/core/StorageClient;

    return-object v0
.end method

.method static initializeGlobalClient()V
    .registers 3

    .line 41
    sget-object v0, Lcn/leancloud/core/PaasClient;->apiService:Lcn/leancloud/service/APIService;

    if-nez v0, :cond_1a

    .line 42
    invoke-static {}, Lcn/leancloud/core/AppRouter;->getInstance()Lcn/leancloud/core/AppRouter;

    move-result-object v0

    .line 43
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getApplicationId()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcn/leancloud/core/LeanService;->API:Lcn/leancloud/core/LeanService;

    invoke-virtual {v0, v1, v2}, Lcn/leancloud/core/AppRouter;->getEndpoint(Ljava/lang/String;Lcn/leancloud/core/LeanService;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/core/PaasClient$1;

    invoke-direct {v1}, Lcn/leancloud/core/PaasClient$1;-><init>()V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    :cond_1a
    return-void
.end method

###### Class cn.leancloud.core.PaasClient.AnonymousClass1 (cn.leancloud.core.PaasClient$1)
.class final Lcn/leancloud/core/PaasClient$1;
.super Ljava/lang/Object;
.source "PaasClient.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/core/PaasClient;->initializeGlobalClient()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Consumer<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcn/leancloud/core/PaasClient$1;->accept(Ljava/lang/String;)V

    return-void
.end method

.method public accept(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getGlobalOkHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    .line 48
    new-instance v1, Lretrofit2/Retrofit$Builder;

    invoke-direct {v1}, Lretrofit2/Retrofit$Builder;-><init>()V

    .line 49
    invoke-virtual {v1, p1}, Lretrofit2/Retrofit$Builder;->baseUrl(Ljava/lang/String;)Lretrofit2/Retrofit$Builder;

    move-result-object p1

    .line 50
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getRetrofitConverterFactory()Lretrofit2/Converter$Factory;

    move-result-object v1

    invoke-virtual {p1, v1}, Lretrofit2/Retrofit$Builder;->addConverterFactory(Lretrofit2/Converter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object p1

    .line 51
    invoke-static {}, Lretrofit2/adapter/rxjava2/RxJava2CallAdapterFactory;->create()Lretrofit2/adapter/rxjava2/RxJava2CallAdapterFactory;

    move-result-object v1

    invoke-virtual {p1, v1}, Lretrofit2/Retrofit$Builder;->addCallAdapterFactory(Lretrofit2/CallAdapter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object p1

    .line 52
    invoke-virtual {p1, v0}, Lretrofit2/Retrofit$Builder;->client(Lokhttp3/OkHttpClient;)Lretrofit2/Retrofit$Builder;

    move-result-object p1

    .line 53
    invoke-virtual {p1}, Lretrofit2/Retrofit$Builder;->build()Lretrofit2/Retrofit;

    move-result-object p1

    .line 54
    const-class v0, Lcn/leancloud/service/APIService;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/service/APIService;

    invoke-static {p1}, Lcn/leancloud/core/PaasClient;->access$002(Lcn/leancloud/service/APIService;)Lcn/leancloud/service/APIService;

    .line 55
    new-instance p1, Lcn/leancloud/core/StorageClient;

    invoke-static {}, Lcn/leancloud/core/PaasClient;->access$000()Lcn/leancloud/service/APIService;

    move-result-object v0

    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isAsynchronized()Z

    move-result v1

    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultScheduler()Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    move-result-object v2

    invoke-direct {p1, v0, v1, v2}, Lcn/leancloud/core/StorageClient;-><init>(Lcn/leancloud/service/APIService;ZLcn/leancloud/core/AppConfiguration$SchedulerCreator;)V

    invoke-static {p1}, Lcn/leancloud/core/PaasClient;->access$102(Lcn/leancloud/core/StorageClient;)Lcn/leancloud/core/StorageClient;

    return-void
.end method
