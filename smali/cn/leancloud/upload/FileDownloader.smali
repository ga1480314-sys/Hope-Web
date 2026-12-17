###### Class cn.leancloud.upload.FileDownloader (cn.leancloud.upload.FileDownloader)
.class public Lcn/leancloud/upload/FileDownloader;
.super Ljava/lang/Object;
.source "FileDownloader.java"


# static fields
.field private static final READ_BUF_SIZE:I = 0x2000

.field private static final gLogger:Lcn/leancloud/LCLogger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 18
    const-class v0, Lcn/leancloud/upload/FileDownloader;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/upload/FileDownloader;->gLogger:Lcn/leancloud/LCLogger;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private createHttpClient()Lokhttp3/OkHttpClient;
    .registers 5

    .line 33
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    const-wide/16 v1, 0xf

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 34
    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xa

    .line 35
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 36
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 37
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method private downloadFileFromNetwork(Ljava/lang/String;Ljava/io/File;)Lcn/leancloud/LCException;
    .registers 9

    .line 43
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    .line 44
    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 46
    invoke-direct {p0}, Lcn/leancloud/upload/FileDownloader;->createHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p1

    const/4 v1, 0x0

    .line 49
    :try_start_d
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {p1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_19} :catch_c8
    .catchall {:try_start_d .. :try_end_19} :catchall_c6

    .line 50
    :try_start_19
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result v0

    .line 51
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    if-nez v2, :cond_31

    .line 52
    new-instance p2, Lcn/leancloud/LCException;

    const-string v1, "response body is invalid"

    invoke-direct {p2, v0, v1}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    .line 53
    sget-object v0, Lcn/leancloud/upload/FileDownloader;->gLogger:Lcn/leancloud/LCLogger;

    invoke-virtual {v0, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V

    goto/16 :goto_ba

    .line 55
    :cond_31
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v2

    .line 56
    div-int/lit8 v3, v0, 0x64

    const/4 v4, 0x2

    if-ne v3, v4, :cond_ad

    if-eqz v2, :cond_ad

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 60
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v3

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcn/leancloud/cache/PersistenceUtil;->getLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v3

    .line 61
    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result v4
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_58} :catch_c3
    .catchall {:try_start_19 .. :try_end_58} :catchall_c0

    if-eqz v4, :cond_a4

    .line 64
    :try_start_5a
    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v5, 0x0

    invoke-direct {v4, p2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_60} :catch_80
    .catchall {:try_start_5a .. :try_end_60} :catchall_7e

    .line 65
    :try_start_60
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result p2

    :goto_64
    if-lez p2, :cond_6e

    .line 67
    invoke-virtual {v4, v0, v5, p2}, Ljava/io/FileOutputStream;->write([BII)V

    .line 68
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result p2
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_6d} :catch_7b
    .catchall {:try_start_60 .. :try_end_6d} :catchall_78

    goto :goto_64

    .line 75
    :cond_6e
    :try_start_6e
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_71
    .catch Ljava/io/IOException; {:try_start_6e .. :try_end_71} :catch_71
    .catchall {:try_start_6e .. :try_end_71} :catchall_c0

    .line 80
    :catch_71
    :try_start_71
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_74
    .catch Ljava/io/IOException; {:try_start_71 .. :try_end_74} :catch_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_c0

    .line 84
    :catch_74
    :try_start_74
    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_74 .. :try_end_77} :catch_c3
    .catchall {:try_start_74 .. :try_end_77} :catchall_c0

    goto :goto_ab

    :catchall_78
    move-exception p2

    move-object v1, v4

    goto :goto_98

    :catch_7b
    move-exception p2

    move-object v1, v4

    goto :goto_81

    :catchall_7e
    move-exception p2

    goto :goto_98

    :catch_80
    move-exception p2

    .line 71
    :goto_81
    :try_start_81
    sget-object v0, Lcn/leancloud/upload/FileDownloader;->gLogger:Lcn/leancloud/LCLogger;

    invoke-virtual {v0, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V

    .line 72
    new-instance v0, Lcn/leancloud/LCException;

    invoke-direct {v0, p2}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V
    :try_end_8b
    .catchall {:try_start_81 .. :try_end_8b} :catchall_7e

    .line 75
    :try_start_8b
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_8e
    .catch Ljava/io/IOException; {:try_start_8b .. :try_end_8e} :catch_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_c0

    :catch_8e
    if-eqz v1, :cond_93

    .line 80
    :try_start_90
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_93
    .catch Ljava/io/IOException; {:try_start_90 .. :try_end_93} :catch_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_c0

    .line 84
    :catch_93
    :cond_93
    :try_start_93
    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_96
    .catch Ljava/io/IOException; {:try_start_93 .. :try_end_96} :catch_c3
    .catchall {:try_start_93 .. :try_end_96} :catchall_c0

    move-object v1, v0

    goto :goto_ab

    .line 75
    :goto_98
    :try_start_98
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_9b
    .catch Ljava/io/IOException; {:try_start_98 .. :try_end_9b} :catch_9b
    .catchall {:try_start_98 .. :try_end_9b} :catchall_c0

    :catch_9b
    if-eqz v1, :cond_a0

    .line 80
    :try_start_9d
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_a0
    .catch Ljava/io/IOException; {:try_start_9d .. :try_end_a0} :catch_a0
    .catchall {:try_start_9d .. :try_end_a0} :catchall_c0

    .line 84
    :catch_a0
    :cond_a0
    :try_start_a0
    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 85
    throw p2

    .line 87
    :cond_a4
    sget-object p2, Lcn/leancloud/upload/FileDownloader;->gLogger:Lcn/leancloud/LCLogger;

    const-string v0, "failed to lock writeLocker, skip to save network streaming to local cache."

    invoke-virtual {p2, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    :goto_ab
    move-object p2, v1

    goto :goto_ba

    .line 90
    :cond_ad
    new-instance p2, Lcn/leancloud/LCException;

    const-string/jumbo v1, "status code is invalid"

    invoke-direct {p2, v0, v1}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    .line 91
    sget-object v0, Lcn/leancloud/upload/FileDownloader;->gLogger:Lcn/leancloud/LCLogger;

    invoke-virtual {v0, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V
    :try_end_ba
    .catch Ljava/io/IOException; {:try_start_a0 .. :try_end_ba} :catch_c3
    .catchall {:try_start_a0 .. :try_end_ba} :catchall_c0

    :goto_ba
    if-eqz p1, :cond_d4

    .line 98
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    goto :goto_d4

    :catchall_c0
    move-exception p2

    move-object v1, p1

    goto :goto_d5

    :catch_c3
    move-exception p2

    move-object v1, p1

    goto :goto_c9

    :catchall_c6
    move-exception p2

    goto :goto_d5

    :catch_c8
    move-exception p2

    .line 95
    :goto_c9
    :try_start_c9
    new-instance p1, Lcn/leancloud/LCException;

    invoke-direct {p1, p2}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V
    :try_end_ce
    .catchall {:try_start_c9 .. :try_end_ce} :catchall_c6

    if-eqz v1, :cond_d3

    .line 98
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    :cond_d3
    move-object p2, p1

    :cond_d4
    :goto_d4
    return-object p2

    :goto_d5
    if-eqz v1, :cond_da

    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    .line 100
    :cond_da
    throw p2
.end method


# virtual methods
.method public execute(Ljava/lang/String;Ljava/io/File;)Lcn/leancloud/LCException;
    .registers 4

    .line 23
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 24
    new-instance p1, Lcn/leancloud/LCException;

    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v0, "url is null"

    invoke-direct {p2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    return-object p1

    .line 26
    :cond_14
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 27
    new-instance p1, Lcn/leancloud/LCException;

    new-instance p2, Ljava/nio/file/FileAlreadyExistsException;

    const-string v0, "local file already existed."

    invoke-direct {p2, v0}, Ljava/nio/file/FileAlreadyExistsException;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    return-object p1

    .line 29
    :cond_27
    invoke-direct {p0, p1, p2}, Lcn/leancloud/upload/FileDownloader;->downloadFileFromNetwork(Ljava/lang/String;Ljava/io/File;)Lcn/leancloud/LCException;

    move-result-object p1

    return-object p1
.end method
