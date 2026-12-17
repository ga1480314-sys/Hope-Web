###### Class cn.leancloud.upload.S3Uploader (cn.leancloud.upload.S3Uploader)
.class Lcn/leancloud/upload/S3Uploader;
.super Lcn/leancloud/upload/HttpClientUploader;
.source "S3Uploader.java"


# static fields
.field private static DEFAULT_HEADER_CACHE_CONTROL:Ljava/lang/String; = "Cache-Control"

.field private static DEFAULT_HEADER_CACHE_CONTROL_VALUE:Ljava/lang/String; = "public, max-age=31536000"

.field private static final DEFAULT_MAX_WRITE_TIMEOUT:I = 0xf0

.field private static final DEFAULT_MIN_UPLOAD_RATE:I = 0xc800

.field private static final DEFAULT_MIN_WRITE_TIMEOUT:I = 0x1e

.field private static writeTimeout:I


# instance fields
.field private call:Lokhttp3/Call;

.field private retryTimes:I

.field private uploadUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method constructor <init>(Lcn/leancloud/LCFile;Ljava/lang/String;Lcn/leancloud/callback/ProgressCallback;)V
    .registers 4

    .line 42
    invoke-direct {p0, p1, p3}, Lcn/leancloud/upload/HttpClientUploader;-><init>(Lcn/leancloud/LCFile;Lcn/leancloud/callback/ProgressCallback;)V

    const/4 p1, 0x6

    .line 19
    iput p1, p0, Lcn/leancloud/upload/S3Uploader;->retryTimes:I

    .line 43
    iput-object p2, p0, Lcn/leancloud/upload/S3Uploader;->uploadUrl:Ljava/lang/String;

    return-void
.end method

.method private executeWithRetry([B)Lcn/leancloud/LCException;
    .registers 7

    if-eqz p1, :cond_d2

    .line 57
    array-length v0, p1

    if-lez v0, :cond_d2

    .line 58
    invoke-virtual {p0}, Lcn/leancloud/upload/S3Uploader;->getOKHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 60
    sget v1, Lcn/leancloud/upload/S3Uploader;->writeTimeout:I

    if-lez v1, :cond_12

    goto :goto_17

    :cond_12
    array-length v1, p1

    invoke-direct {p0, v1}, Lcn/leancloud/upload/S3Uploader;->getWriteTimeoutByLength(I)I

    move-result v1

    :goto_17
    int-to-long v1, v1

    .line 61
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    .line 63
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    .line 69
    :try_start_21
    iget-object v1, p0, Lcn/leancloud/upload/S3Uploader;->avFile:Lcn/leancloud/LCFile;

    invoke-static {v1}, Lcn/leancloud/utils/FileUtil;->getFileMimeType(Lcn/leancloud/LCFile;)Ljava/lang/String;

    move-result-object v1

    .line 72
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 73
    iget-object v3, p0, Lcn/leancloud/upload/S3Uploader;->uploadUrl:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 80
    invoke-static {v1}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v3

    invoke-static {v3, p1}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[B)Lokhttp3/RequestBody;

    move-result-object v3

    .line 82
    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->put(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    const-string v3, "Content-Type"

    .line 83
    invoke-virtual {v2, v3, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 84
    sget-object v1, Lcn/leancloud/upload/FileUploader;->UPLOAD_HEADERS:Ljava/util/HashMap;

    sget-object v3, Lcn/leancloud/upload/S3Uploader;->DEFAULT_HEADER_CACHE_CONTROL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_52

    .line 85
    sget-object v1, Lcn/leancloud/upload/S3Uploader;->DEFAULT_HEADER_CACHE_CONTROL:Ljava/lang/String;

    sget-object v3, Lcn/leancloud/upload/S3Uploader;->DEFAULT_HEADER_CACHE_CONTROL_VALUE:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 87
    :cond_52
    sget-object v1, Lcn/leancloud/upload/FileUploader;->UPLOAD_HEADERS:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_78

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 88
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_5c

    .line 92
    :cond_78
    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/upload/S3Uploader;->call:Lokhttp3/Call;

    .line 94
    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 96
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v1

    div-int/lit8 v1, v1, 0x64

    const/4 v2, 0x2

    if-eq v2, v1, :cond_d2

    .line 97
    iget v1, p0, Lcn/leancloud/upload/S3Uploader;->retryTimes:I

    if-lez v1, :cond_9b

    add-int/lit8 v1, v1, -0x1

    .line 98
    iput v1, p0, Lcn/leancloud/upload/S3Uploader;->retryTimes:I

    .line 99
    invoke-direct {p0, p1}, Lcn/leancloud/upload/S3Uploader;->executeWithRetry([B)Lcn/leancloud/LCException;

    goto :goto_d2

    .line 101
    :cond_9b
    new-instance v1, Lcn/leancloud/LCException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "upload file failure:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, -0x1

    invoke-direct {v1, v2, v0}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V
    :try_end_b9
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_b9} :catch_ba

    return-object v1

    :catch_ba
    move-exception v0

    .line 105
    iget v1, p0, Lcn/leancloud/upload/S3Uploader;->retryTimes:I

    if-lez v1, :cond_c8

    add-int/lit8 v1, v1, -0x1

    .line 106
    iput v1, p0, Lcn/leancloud/upload/S3Uploader;->retryTimes:I

    .line 107
    invoke-direct {p0, p1}, Lcn/leancloud/upload/S3Uploader;->executeWithRetry([B)Lcn/leancloud/LCException;

    move-result-object p1

    return-object p1

    .line 109
    :cond_c8
    new-instance p1, Lcn/leancloud/LCException;

    invoke-virtual {v0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {p1, v0}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    return-object p1

    :cond_d2
    :goto_d2
    const/4 p1, 0x0

    return-object p1
.end method

.method private getWriteTimeoutByLength(I)I
    .registers 3

    const v0, 0xc800

    .line 123
    div-int/2addr p1, v0

    const/16 v0, 0x1e

    if-ge p1, v0, :cond_a

    :goto_8
    move p1, v0

    goto :goto_f

    :cond_a
    const/16 v0, 0xf0

    if-le p1, v0, :cond_f

    goto :goto_8

    :cond_f
    :goto_f
    return p1
.end method

.method public static setWriteTimeout(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    if-lez p0, :cond_16

    const/16 v0, 0xe10

    if-gt p0, v0, :cond_9

    .line 144
    sput p0, Lcn/leancloud/upload/S3Uploader;->writeTimeout:I

    return-void

    .line 142
    :cond_9
    new-instance p0, Lcn/leancloud/LCException;

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Timeout too large"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    .line 139
    :cond_16
    new-instance p0, Lcn/leancloud/LCException;

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Timeout too small"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method


# virtual methods
.method public execute()Lcn/leancloud/LCException;
    .registers 3

    .line 48
    :try_start_0
    iget-object v0, p0, Lcn/leancloud/upload/S3Uploader;->avFile:Lcn/leancloud/LCFile;

    invoke-virtual {v0}, Lcn/leancloud/LCFile;->getData()[B

    move-result-object v0

    .line 50
    invoke-direct {p0, v0}, Lcn/leancloud/upload/S3Uploader;->executeWithRetry([B)Lcn/leancloud/LCException;

    move-result-object v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 52
    new-instance v1, Lcn/leancloud/LCException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {v1, v0}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    return-object v1
.end method
