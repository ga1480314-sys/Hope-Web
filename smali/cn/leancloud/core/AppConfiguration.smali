###### Class cn.leancloud.core.AppConfiguration (cn.leancloud.core.AppConfiguration)
.class public Lcn/leancloud/core/AppConfiguration;
.super Ljava/lang/Object;
.source "AppConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/core/AppConfiguration$SchedulerCreator;
    }
.end annotation


# static fields
.field public static final DEFAULT_NETWORK_TIMEOUT:I = 0x1e

.field private static final DEFAULT_USER_AGENT:Ljava/lang/String; = "LeanCloud-Java-SDK/8.2.19"

.field private static final SDK_VERSION:Ljava/lang/String; = "8.2.19"

.field private static analyticsCacheDir:Ljava/lang/String; = null

.field private static applicationPackageName:Ljava/lang/String; = null

.field private static asynchronized:Z = false

.field private static autoMergeOperationDataWhenSave:Z = false

.field private static commandCacheDir:Ljava/lang/String; = null

.field private static converterFactory:Lcn/leancloud/json/ConverterFactory; = null

.field private static defaultACL:Lcn/leancloud/LCACL; = null

.field private static defaultScheduler:Lcn/leancloud/core/AppConfiguration$SchedulerCreator; = null

.field private static defaultSetting:Lcn/leancloud/cache/SystemSetting; = null

.field private static documentDir:Ljava/lang/String; = null

.field private static enableLocalCache:Z = false

.field private static fileCacheDir:Ljava/lang/String; = null

.field private static globalNetworkingDetector:Lcn/leancloud/network/NetworkingDetector; = null

.field private static importantFileDir:Ljava/lang/String; = null

.field private static incognitoMode:Z = false

.field private static jsonParser:Lcn/leancloud/json/JSONParser; = null

.field private static logAdapter:Lcn/leancloud/logging/InternalLoggerAdapter; = null

.field private static networkTimeout:I = 0x1e

.field private static queryResultCacheDir:Ljava/lang/String;

.field private static retrofitConverterFactory:Lretrofit2/Converter$Factory;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 27
    new-instance v0, Lcn/leancloud/logging/SimpleLoggerAdapter;

    invoke-direct {v0}, Lcn/leancloud/logging/SimpleLoggerAdapter;-><init>()V

    sput-object v0, Lcn/leancloud/core/AppConfiguration;->logAdapter:Lcn/leancloud/logging/InternalLoggerAdapter;

    const/4 v0, 0x0

    .line 28
    sput-boolean v0, Lcn/leancloud/core/AppConfiguration;->asynchronized:Z

    const/4 v1, 0x0

    .line 29
    sput-object v1, Lcn/leancloud/core/AppConfiguration;->defaultScheduler:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    .line 30
    new-instance v1, Lcn/leancloud/network/SimpleNetworkingDetector;

    invoke-direct {v1}, Lcn/leancloud/network/SimpleNetworkingDetector;-><init>()V

    sput-object v1, Lcn/leancloud/core/AppConfiguration;->globalNetworkingDetector:Lcn/leancloud/network/NetworkingDetector;

    const-string v1, ""

    .line 31
    sput-object v1, Lcn/leancloud/core/AppConfiguration;->applicationPackageName:Ljava/lang/String;

    const-string v1, "./persistFiles/"

    .line 33
    sput-object v1, Lcn/leancloud/core/AppConfiguration;->importantFileDir:Ljava/lang/String;

    const-string v1, "./data/"

    .line 34
    sput-object v1, Lcn/leancloud/core/AppConfiguration;->documentDir:Ljava/lang/String;

    const-string v1, "./file/"

    .line 35
    sput-object v1, Lcn/leancloud/core/AppConfiguration;->fileCacheDir:Ljava/lang/String;

    const-string v1, "./command/"

    .line 36
    sput-object v1, Lcn/leancloud/core/AppConfiguration;->commandCacheDir:Ljava/lang/String;

    const-string v1, "./stats/"

    .line 37
    sput-object v1, Lcn/leancloud/core/AppConfiguration;->analyticsCacheDir:Ljava/lang/String;

    const-string v1, "./PaasKeyValueCache"

    .line 38
    sput-object v1, Lcn/leancloud/core/AppConfiguration;->queryResultCacheDir:Ljava/lang/String;

    .line 39
    new-instance v1, Lcn/leancloud/cache/InMemorySetting;

    invoke-direct {v1}, Lcn/leancloud/cache/InMemorySetting;-><init>()V

    sput-object v1, Lcn/leancloud/core/AppConfiguration;->defaultSetting:Lcn/leancloud/cache/SystemSetting;

    const/4 v1, 0x1

    .line 41
    sput-boolean v1, Lcn/leancloud/core/AppConfiguration;->enableLocalCache:Z

    .line 42
    sput-boolean v0, Lcn/leancloud/core/AppConfiguration;->incognitoMode:Z

    .line 44
    new-instance v0, Lcn/leancloud/gson/GSONConverterFactory;

    invoke-direct {v0}, Lcn/leancloud/gson/GSONConverterFactory;-><init>()V

    sput-object v0, Lcn/leancloud/core/AppConfiguration;->converterFactory:Lcn/leancloud/json/ConverterFactory;

    .line 45
    invoke-interface {v0}, Lcn/leancloud/json/ConverterFactory;->generateRetrofitConverterFactory()Lretrofit2/Converter$Factory;

    move-result-object v0

    sput-object v0, Lcn/leancloud/core/AppConfiguration;->retrofitConverterFactory:Lretrofit2/Converter$Factory;

    .line 46
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->converterFactory:Lcn/leancloud/json/ConverterFactory;

    invoke-interface {v0}, Lcn/leancloud/json/ConverterFactory;->createJSONParser()Lcn/leancloud/json/JSONParser;

    move-result-object v0

    sput-object v0, Lcn/leancloud/core/AppConfiguration;->jsonParser:Lcn/leancloud/json/JSONParser;

    .line 124
    sput-boolean v1, Lcn/leancloud/core/AppConfiguration;->autoMergeOperationDataWhenSave:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static config(ZLcn/leancloud/core/AppConfiguration$SchedulerCreator;)V
    .registers 2

    .line 108
    sput-boolean p0, Lcn/leancloud/core/AppConfiguration;->asynchronized:Z

    .line 109
    sput-object p1, Lcn/leancloud/core/AppConfiguration;->defaultScheduler:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    return-void
.end method

.method public static configCacheSettings(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/cache/SystemSetting;)V
    .registers 9

    .line 175
    sput-object p0, Lcn/leancloud/core/AppConfiguration;->importantFileDir:Ljava/lang/String;

    const-string v0, "/"

    .line 176
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1f

    .line 177
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcn/leancloud/core/AppConfiguration;->importantFileDir:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcn/leancloud/core/AppConfiguration;->importantFileDir:Ljava/lang/String;

    .line 180
    :cond_1f
    sput-object p1, Lcn/leancloud/core/AppConfiguration;->documentDir:Ljava/lang/String;

    .line 181
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3c

    .line 182
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Lcn/leancloud/core/AppConfiguration;->documentDir:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcn/leancloud/core/AppConfiguration;->documentDir:Ljava/lang/String;

    .line 185
    :cond_3c
    sput-object p2, Lcn/leancloud/core/AppConfiguration;->fileCacheDir:Ljava/lang/String;

    .line 186
    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_59

    .line 187
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Lcn/leancloud/core/AppConfiguration;->fileCacheDir:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcn/leancloud/core/AppConfiguration;->fileCacheDir:Ljava/lang/String;

    .line 190
    :cond_59
    sput-object p3, Lcn/leancloud/core/AppConfiguration;->queryResultCacheDir:Ljava/lang/String;

    .line 191
    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_76

    .line 192
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Lcn/leancloud/core/AppConfiguration;->queryResultCacheDir:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcn/leancloud/core/AppConfiguration;->queryResultCacheDir:Ljava/lang/String;

    .line 195
    :cond_76
    sput-object p4, Lcn/leancloud/core/AppConfiguration;->commandCacheDir:Ljava/lang/String;

    .line 196
    invoke-virtual {p4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_93

    .line 197
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Lcn/leancloud/core/AppConfiguration;->commandCacheDir:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcn/leancloud/core/AppConfiguration;->commandCacheDir:Ljava/lang/String;

    .line 200
    :cond_93
    sput-object p5, Lcn/leancloud/core/AppConfiguration;->analyticsCacheDir:Ljava/lang/String;

    .line 201
    invoke-virtual {p5, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_b0

    .line 202
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Lcn/leancloud/core/AppConfiguration;->analyticsCacheDir:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcn/leancloud/core/AppConfiguration;->analyticsCacheDir:Ljava/lang/String;

    .line 205
    :cond_b0
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->makeSureCacheDirWorkable()V

    .line 206
    sput-object p6, Lcn/leancloud/core/AppConfiguration;->defaultSetting:Lcn/leancloud/cache/SystemSetting;

    return-void
.end method

.method public static getAnalyticsCacheDir()Ljava/lang/String;
    .registers 1

    .line 210
    sget-boolean v0, Lcn/leancloud/core/AppConfiguration;->enableLocalCache:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 213
    :cond_6
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->analyticsCacheDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 214
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->analyticsCacheDir:Ljava/lang/String;

    return-object v0
.end method

.method public static getApplicationPackageName()Ljava/lang/String;
    .registers 1

    .line 258
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->applicationPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public static getCommandCacheDir()Ljava/lang/String;
    .registers 1

    .line 218
    sget-boolean v0, Lcn/leancloud/core/AppConfiguration;->enableLocalCache:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 221
    :cond_6
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->commandCacheDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 222
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->commandCacheDir:Ljava/lang/String;

    return-object v0
.end method

.method public static getDefaultACL()Lcn/leancloud/LCACL;
    .registers 1

    .line 66
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->defaultACL:Lcn/leancloud/LCACL;

    return-object v0
.end method

.method public static getDefaultScheduler()Lcn/leancloud/core/AppConfiguration$SchedulerCreator;
    .registers 1

    .line 144
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->defaultScheduler:Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    return-object v0
.end method

.method public static getDefaultSetting()Lcn/leancloud/cache/SystemSetting;
    .registers 1

    .line 266
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->defaultSetting:Lcn/leancloud/cache/SystemSetting;

    return-object v0
.end method

.method public static getDocumentDir()Ljava/lang/String;
    .registers 1

    .line 234
    sget-boolean v0, Lcn/leancloud/core/AppConfiguration;->enableLocalCache:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 237
    :cond_6
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->documentDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 238
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->documentDir:Ljava/lang/String;

    return-object v0
.end method

.method public static getFileCacheDir()Ljava/lang/String;
    .registers 1

    .line 242
    sget-boolean v0, Lcn/leancloud/core/AppConfiguration;->enableLocalCache:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 245
    :cond_6
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->fileCacheDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 246
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->fileCacheDir:Ljava/lang/String;

    return-object v0
.end method

.method public static getGlobalNetworkingDetector()Lcn/leancloud/network/NetworkingDetector;
    .registers 1

    .line 270
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->globalNetworkingDetector:Lcn/leancloud/network/NetworkingDetector;

    return-object v0
.end method

.method public static getImportantFileDir()Ljava/lang/String;
    .registers 1

    .line 226
    sget-boolean v0, Lcn/leancloud/core/AppConfiguration;->enableLocalCache:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 229
    :cond_6
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->importantFileDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 230
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->importantFileDir:Ljava/lang/String;

    return-object v0
.end method

.method public static getJsonParser()Lcn/leancloud/json/JSONParser;
    .registers 1

    .line 104
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->jsonParser:Lcn/leancloud/json/JSONParser;

    return-object v0
.end method

.method public static getLogAdapter()Lcn/leancloud/logging/InternalLoggerAdapter;
    .registers 1

    .line 76
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->logAdapter:Lcn/leancloud/logging/InternalLoggerAdapter;

    return-object v0
.end method

.method public static getNetworkTimeout()I
    .registers 1

    .line 55
    sget v0, Lcn/leancloud/core/AppConfiguration;->networkTimeout:I

    return v0
.end method

.method public static getQueryResultCacheDir()Ljava/lang/String;
    .registers 1

    .line 250
    sget-boolean v0, Lcn/leancloud/core/AppConfiguration;->enableLocalCache:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 253
    :cond_6
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->queryResultCacheDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 254
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->queryResultCacheDir:Ljava/lang/String;

    return-object v0
.end method

.method public static getRetrofitConverterFactory()Lretrofit2/Converter$Factory;
    .registers 1

    .line 100
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->retrofitConverterFactory:Lretrofit2/Converter$Factory;

    return-object v0
.end method

.method public static getUserAgent()Ljava/lang/String;
    .registers 1

    const-string v0, "LeanCloud-Java-SDK/8.2.19"

    return-object v0
.end method

.method public static isAsynchronized()Z
    .registers 1

    .line 140
    sget-boolean v0, Lcn/leancloud/core/AppConfiguration;->asynchronized:Z

    return v0
.end method

.method public static isAutoMergeOperationDataWhenSave()Z
    .registers 1

    .line 127
    sget-boolean v0, Lcn/leancloud/core/AppConfiguration;->autoMergeOperationDataWhenSave:Z

    return v0
.end method

.method public static isEnableLocalCache()Z
    .registers 1

    .line 113
    sget-boolean v0, Lcn/leancloud/core/AppConfiguration;->enableLocalCache:Z

    return v0
.end method

.method public static isIncognitoMode()Z
    .registers 1

    .line 87
    sget-boolean v0, Lcn/leancloud/core/AppConfiguration;->incognitoMode:Z

    return v0
.end method

.method public static isLastModifyEnabled()Z
    .registers 1

    .line 62
    invoke-static {}, Lcn/leancloud/cache/LastModifyCache;->getInstance()Lcn/leancloud/cache/LastModifyCache;

    move-result-object v0

    invoke-virtual {v0}, Lcn/leancloud/cache/LastModifyCache;->isLastModifyEnabled()Z

    move-result v0

    return v0
.end method

.method public static makeSureCacheDirWorkable()V
    .registers 1

    .line 148
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->importantFileDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 149
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->documentDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 150
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->fileCacheDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 151
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->queryResultCacheDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 152
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->commandCacheDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    .line 153
    sget-object v0, Lcn/leancloud/core/AppConfiguration;->analyticsCacheDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/core/AppConfiguration;->makeSureDirExist(Ljava/lang/String;)V

    return-void
.end method

.method private static makeSureDirExist(Ljava/lang/String;)V
    .registers 2

    .line 157
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 158
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_e

    .line 159
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_e
    return-void
.end method

.method public static setApplicationPackageName(Ljava/lang/String;)V
    .registers 1

    .line 262
    sput-object p0, Lcn/leancloud/core/AppConfiguration;->applicationPackageName:Ljava/lang/String;

    return-void
.end method

.method public static setAutoMergeOperationDataWhenSave(Z)V
    .registers 1

    .line 136
    sput-boolean p0, Lcn/leancloud/core/AppConfiguration;->autoMergeOperationDataWhenSave:Z

    return-void
.end method

.method public static setConverterFactory(Lcn/leancloud/json/ConverterFactory;)V
    .registers 1

    if-nez p0, :cond_3

    return-void

    .line 94
    :cond_3
    sput-object p0, Lcn/leancloud/core/AppConfiguration;->converterFactory:Lcn/leancloud/json/ConverterFactory;

    .line 95
    invoke-interface {p0}, Lcn/leancloud/json/ConverterFactory;->generateRetrofitConverterFactory()Lretrofit2/Converter$Factory;

    move-result-object p0

    sput-object p0, Lcn/leancloud/core/AppConfiguration;->retrofitConverterFactory:Lretrofit2/Converter$Factory;

    .line 96
    sget-object p0, Lcn/leancloud/core/AppConfiguration;->converterFactory:Lcn/leancloud/json/ConverterFactory;

    invoke-interface {p0}, Lcn/leancloud/json/ConverterFactory;->createJSONParser()Lcn/leancloud/json/JSONParser;

    move-result-object p0

    sput-object p0, Lcn/leancloud/core/AppConfiguration;->jsonParser:Lcn/leancloud/json/JSONParser;

    return-void
.end method

.method public static setDefaultACL(Lcn/leancloud/LCACL;)V
    .registers 1

    .line 69
    sput-object p0, Lcn/leancloud/core/AppConfiguration;->defaultACL:Lcn/leancloud/LCACL;

    return-void
.end method

.method public static setEnableLocalCache(Z)V
    .registers 1

    .line 121
    sput-boolean p0, Lcn/leancloud/core/AppConfiguration;->enableLocalCache:Z

    return-void
.end method

.method public static setGlobalNetworkingDetector(Lcn/leancloud/network/NetworkingDetector;)V
    .registers 1

    .line 274
    sput-object p0, Lcn/leancloud/core/AppConfiguration;->globalNetworkingDetector:Lcn/leancloud/network/NetworkingDetector;

    return-void
.end method

.method public static setIncognitoMode(Z)V
    .registers 1

    .line 83
    sput-boolean p0, Lcn/leancloud/core/AppConfiguration;->incognitoMode:Z

    return-void
.end method

.method public static setLastModifyEnabled(Z)V
    .registers 2

    .line 59
    invoke-static {}, Lcn/leancloud/cache/LastModifyCache;->getInstance()Lcn/leancloud/cache/LastModifyCache;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcn/leancloud/cache/LastModifyCache;->setLastModifyEnabled(Z)V

    return-void
.end method

.method public static setLogAdapter(Lcn/leancloud/logging/InternalLoggerAdapter;)V
    .registers 1

    .line 73
    sput-object p0, Lcn/leancloud/core/AppConfiguration;->logAdapter:Lcn/leancloud/logging/InternalLoggerAdapter;

    return-void
.end method

.method public static setMimeTypeDetector(Lcn/leancloud/utils/FileUtil$MimeTypeDetector;)V
    .registers 1

    if-eqz p0, :cond_5

    .line 279
    invoke-static {p0}, Lcn/leancloud/utils/FileUtil;->config(Lcn/leancloud/utils/FileUtil$MimeTypeDetector;)V

    :cond_5
    return-void
.end method

.method public static setNetworkTimeout(I)V
    .registers 1

    .line 52
    sput p0, Lcn/leancloud/core/AppConfiguration;->networkTimeout:I

    return-void
.end method

###### Class cn.leancloud.core.AppConfiguration.SchedulerCreator (cn.leancloud.core.AppConfiguration$SchedulerCreator)
.class public interface abstract Lcn/leancloud/core/AppConfiguration$SchedulerCreator;
.super Ljava/lang/Object;
.source "AppConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/core/AppConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SchedulerCreator"
.end annotation


# virtual methods
.method public abstract create()Lio/reactivex/Scheduler;
.end method
