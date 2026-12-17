###### Class com.efs.sdk.net.OkHttpInterceptor (com.efs.sdk.net.OkHttpInterceptor)
.class public Lcom/efs/sdk/net/OkHttpInterceptor;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lokhttp3/Interceptor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/net/OkHttpInterceptor$a;,
        Lcom/efs/sdk/net/OkHttpInterceptor$c;,
        Lcom/efs/sdk/net/OkHttpInterceptor$b;
    }
.end annotation


# instance fields
.field private final a:Lcom/efs/sdk/net/a/a/f;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-static {}, Lcom/efs/sdk/net/a/a/g;->c()Lcom/efs/sdk/net/a/a/g;

    move-result-object v0

    iput-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor;->a:Lcom/efs/sdk/net/a/a/f;

    return-void
.end method


# virtual methods
.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .registers 11

    const-string v0, "NetTrace-Interceptor"

    .line 37
    invoke-interface {p1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_8
    const-string v4, "begin intercept"

    .line 44
    invoke-static {v0, v4}, Lcom/efs/sdk/base/core/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    invoke-static {}, Lcom/efs/sdk/net/NetManager;->getNetConfigManager()Lcom/efs/sdk/net/NetConfigManager;

    move-result-object v4

    if-eqz v4, :cond_1b

    .line 46
    invoke-static {}, Lcom/efs/sdk/net/NetManager;->getNetConfigManager()Lcom/efs/sdk/net/NetConfigManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/efs/sdk/net/NetConfigManager;->enableTracer()Z

    move-result v3

    :cond_1b
    if-nez v3, :cond_2d

    .line 49
    invoke-static {}, Lcom/efs/sdk/base/integrationtesting/IntegrationTestingUtil;->isIntegrationTestingInPeriod()Z

    move-result v4

    if-eqz v4, :cond_24

    goto :goto_2d

    :cond_24
    const-string v4, "net enable is false~"

    .line 68
    invoke-static {v0, v4}, Lcom/efs/sdk/base/core/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    move-object v4, v0

    goto/16 :goto_98

    :cond_2d
    :goto_2d
    if-eqz v1, :cond_46

    .line 51
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "intercept request is "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lokhttp3/Request;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/efs/sdk/base/core/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4b

    :cond_46
    const-string v4, "intercept request is null~"

    .line 53
    invoke-static {v0, v4}, Lcom/efs/sdk/base/core/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    :goto_4b
    iget-object v4, p0, Lcom/efs/sdk/net/OkHttpInterceptor;->a:Lcom/efs/sdk/net/a/a/f;

    invoke-interface {v4}, Lcom/efs/sdk/net/a/a/f;->b()Ljava/lang/String;

    move-result-object v4
    :try_end_51
    .catchall {:try_start_8 .. :try_end_51} :catchall_8e

    :try_start_51
    const-string v5, "intercept request id is "

    .line 56
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/efs/sdk/base/core/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-static {}, Lcom/efs/sdk/net/a/a;->a()Lcom/efs/sdk/net/a/a;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/efs/sdk/net/a/a;->a(Ljava/lang/String;)Lcom/efs/sdk/net/a/b;

    move-result-object v0

    .line 59
    invoke-virtual {v1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v5

    invoke-virtual {v5}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1160
    iput-object v5, v0, Lcom/efs/sdk/net/a/b;->c:Ljava/lang/String;

    .line 62
    new-instance v0, Lcom/efs/sdk/net/a/a/h;

    iget-object v5, p0, Lcom/efs/sdk/net/OkHttpInterceptor;->a:Lcom/efs/sdk/net/a/a/f;

    invoke-direct {v0, v5, v4}, Lcom/efs/sdk/net/a/a/h;-><init>(Lcom/efs/sdk/net/a/a/f;Ljava/lang/String;)V
    :try_end_77
    .catchall {:try_start_51 .. :try_end_77} :catchall_89

    .line 63
    :try_start_77
    new-instance v5, Lcom/efs/sdk/net/OkHttpInterceptor$b;

    invoke-direct {v5, v4, v1, v0}, Lcom/efs/sdk/net/OkHttpInterceptor$b;-><init>(Ljava/lang/String;Lokhttp3/Request;Lcom/efs/sdk/net/a/a/h;)V

    .line 65
    iget-object v6, p0, Lcom/efs/sdk/net/OkHttpInterceptor;->a:Lcom/efs/sdk/net/a/a/f;

    invoke-interface {v6, v5}, Lcom/efs/sdk/net/a/a/f;->a(Lcom/efs/sdk/net/a/a/f$a;)V
    :try_end_81
    .catchall {:try_start_77 .. :try_end_81} :catchall_82

    goto :goto_98

    :catchall_82
    move-exception v5

    move v8, v3

    move-object v3, v0

    move-object v0, v5

    move-object v5, v4

    move v4, v8

    goto :goto_92

    :catchall_89
    move-exception v0

    move-object v5, v4

    move v4, v3

    move-object v3, v2

    goto :goto_92

    :catchall_8e
    move-exception v0

    move-object v5, v2

    move v4, v3

    move-object v3, v5

    .line 71
    :goto_92
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    move-object v0, v3

    move v3, v4

    move-object v4, v5

    .line 75
    :goto_98
    invoke-interface {p1, v1}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v5

    if-nez v3, :cond_a7

    .line 87
    :try_start_9e
    invoke-static {}, Lcom/efs/sdk/base/integrationtesting/IntegrationTestingUtil;->isIntegrationTestingInPeriod()Z

    move-result v3

    if-eqz v3, :cond_116

    goto :goto_a7

    :catchall_a5
    move-exception p1

    goto :goto_113

    :cond_a7
    :goto_a7
    if-eqz v0, :cond_bc

    .line 89
    invoke-virtual {v0}, Lcom/efs/sdk/net/a/a/h;->a()Z

    move-result v3

    if-eqz v3, :cond_bc

    .line 2073
    invoke-virtual {v0}, Lcom/efs/sdk/net/a/a/h;->b()V

    .line 2074
    iget-object v3, v0, Lcom/efs/sdk/net/a/a/h;->a:Lcom/efs/sdk/net/a/a/f;

    iget-object v0, v0, Lcom/efs/sdk/net/a/a/h;->b:Ljava/io/ByteArrayOutputStream;

    .line 2076
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    .line 2074
    invoke-interface {v3}, Lcom/efs/sdk/net/a/a/f;->a()V

    .line 93
    :cond_bc
    invoke-interface {p1}, Lokhttp3/Interceptor$Chain;->connection()Lokhttp3/Connection;

    move-result-object p1

    if-eqz p1, :cond_10b

    .line 104
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor;->a:Lcom/efs/sdk/net/a/a/f;

    new-instance v3, Lcom/efs/sdk/net/OkHttpInterceptor$c;

    invoke-direct {v3, v4, v1, v5, p1}, Lcom/efs/sdk/net/OkHttpInterceptor$c;-><init>(Ljava/lang/String;Lokhttp3/Request;Lokhttp3/Response;Lokhttp3/Connection;)V

    invoke-interface {v0, v3}, Lcom/efs/sdk/net/a/a/f;->a(Lcom/efs/sdk/net/a/a/f$c;)V

    .line 108
    invoke-virtual {v5}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_db

    .line 112
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v0

    .line 113
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v1

    goto :goto_dd

    :cond_db
    move-object v0, v2

    move-object v1, v0

    .line 116
    :goto_dd
    iget-object v3, p0, Lcom/efs/sdk/net/OkHttpInterceptor;->a:Lcom/efs/sdk/net/a/a/f;

    if-eqz v0, :cond_e5

    .line 118
    invoke-virtual {v0}, Lokhttp3/MediaType;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_e5
    const-string v0, "Content-Encoding"

    .line 119
    invoke-virtual {v5, v0}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v6, Lcom/efs/sdk/net/a/a/c;

    iget-object v7, p0, Lcom/efs/sdk/net/OkHttpInterceptor;->a:Lcom/efs/sdk/net/a/a/f;

    invoke-direct {v6, v7, v4}, Lcom/efs/sdk/net/a/a/c;-><init>(Lcom/efs/sdk/net/a/a/f;Ljava/lang/String;)V

    .line 116
    invoke-interface {v3, v4, v2, v0, v1}, Lcom/efs/sdk/net/a/a/f;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_116

    .line 123
    invoke-virtual {v5}, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;

    move-result-object v1

    new-instance v2, Lcom/efs/sdk/net/OkHttpInterceptor$a;

    invoke-direct {v2, p1, v0}, Lcom/efs/sdk/net/OkHttpInterceptor$a;-><init>(Lokhttp3/ResponseBody;Ljava/io/InputStream;)V

    .line 124
    invoke-virtual {v1, v2}, Lokhttp3/Response$Builder;->body(Lokhttp3/ResponseBody;)Lokhttp3/Response$Builder;

    move-result-object p1

    .line 125
    invoke-virtual {p1}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object p1

    move-object v5, p1

    goto :goto_116

    .line 98
    :cond_10b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No connection associated with this request; did you use addInterceptor instead of addNetworkInterceptor?"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_113
    .catchall {:try_start_9e .. :try_end_113} :catchall_a5

    .line 135
    :goto_113
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_116
    :goto_116
    return-object v5
.end method

###### Class com.efs.sdk.net.OkHttpInterceptor.a (com.efs.sdk.net.OkHttpInterceptor$a)
.class final Lcom/efs/sdk/net/OkHttpInterceptor$a;
.super Lokhttp3/ResponseBody;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/net/OkHttpInterceptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private final a:Lokhttp3/ResponseBody;

.field private final b:Lokio/BufferedSource;


# direct methods
.method public constructor <init>(Lokhttp3/ResponseBody;Ljava/io/InputStream;)V
    .registers 3

    .line 307
    invoke-direct {p0}, Lokhttp3/ResponseBody;-><init>()V

    .line 308
    iput-object p1, p0, Lcom/efs/sdk/net/OkHttpInterceptor$a;->a:Lokhttp3/ResponseBody;

    .line 309
    invoke-static {p2}, Lokio/Okio;->source(Ljava/io/InputStream;)Lokio/Source;

    move-result-object p1

    invoke-static {p1}, Lokio/Okio;->buffer(Lokio/Source;)Lokio/BufferedSource;

    move-result-object p1

    iput-object p1, p0, Lcom/efs/sdk/net/OkHttpInterceptor$a;->b:Lokio/BufferedSource;

    return-void
.end method


# virtual methods
.method public final contentLength()J
    .registers 3

    .line 319
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor$a;->a:Lokhttp3/ResponseBody;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public final contentType()Lokhttp3/MediaType;
    .registers 2

    .line 314
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor$a;->a:Lokhttp3/ResponseBody;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v0

    return-object v0
.end method

.method public final source()Lokio/BufferedSource;
    .registers 2

    .line 327
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor$a;->b:Lokio/BufferedSource;

    return-object v0
.end method

###### Class com.efs.sdk.net.OkHttpInterceptor.b (com.efs.sdk.net.OkHttpInterceptor$b)
.class final Lcom/efs/sdk/net/OkHttpInterceptor$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/efs/sdk/net/a/a/f$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/net/OkHttpInterceptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:Lokhttp3/Request;

.field private c:Lcom/efs/sdk/net/a/a/h;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lokhttp3/Request;Lcom/efs/sdk/net/a/a/h;)V
    .registers 4

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    iput-object p1, p0, Lcom/efs/sdk/net/OkHttpInterceptor$b;->a:Ljava/lang/String;

    .line 156
    iput-object p2, p0, Lcom/efs/sdk/net/OkHttpInterceptor$b;->b:Lokhttp3/Request;

    .line 157
    iput-object p3, p0, Lcom/efs/sdk/net/OkHttpInterceptor$b;->c:Lcom/efs/sdk/net/a/a/h;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    .line 162
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor$b;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    .line 179
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor$b;->b:Lokhttp3/Request;

    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .registers 2

    .line 184
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor$b;->b:Lokhttp3/Request;

    invoke-virtual {v0}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final d()[B
    .registers 6

    .line 190
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor$b;->b:Lokhttp3/Request;

    invoke-virtual {v0}, Lokhttp3/Request;->body()Lokhttp3/RequestBody;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 194
    :cond_a
    iget-object v1, p0, Lcom/efs/sdk/net/OkHttpInterceptor$b;->c:Lcom/efs/sdk/net/a/a/h;

    const-string v2, "Content-Encoding"

    .line 1222
    iget-object v3, p0, Lcom/efs/sdk/net/OkHttpInterceptor$b;->b:Lokhttp3/Request;

    invoke-virtual {v3, v2}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2048
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const-string v4, "gzip"

    .line 2049
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26

    .line 2050
    invoke-static {v3}, Lcom/efs/sdk/net/a/a/e;->a(Ljava/io/OutputStream;)Lcom/efs/sdk/net/a/a/e;

    move-result-object v2

    goto :goto_35

    :cond_26
    const-string v4, "deflate"

    .line 2051
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 2052
    new-instance v2, Ljava/util/zip/InflaterOutputStream;

    invoke-direct {v2, v3}, Ljava/util/zip/InflaterOutputStream;-><init>(Ljava/io/OutputStream;)V

    goto :goto_35

    :cond_34
    move-object v2, v3

    .line 2057
    :goto_35
    new-instance v4, Lcom/efs/sdk/net/a/a/a;

    invoke-direct {v4, v2}, Lcom/efs/sdk/net/a/a/a;-><init>(Ljava/io/OutputStream;)V

    iput-object v4, v1, Lcom/efs/sdk/net/a/a/h;->c:Lcom/efs/sdk/net/a/a/a;

    .line 2058
    iput-object v3, v1, Lcom/efs/sdk/net/a/a/h;->b:Ljava/io/ByteArrayOutputStream;

    .line 2060
    iget-object v1, v1, Lcom/efs/sdk/net/a/a/h;->c:Lcom/efs/sdk/net/a/a/a;

    .line 195
    invoke-static {v1}, Lokio/Okio;->sink(Ljava/io/OutputStream;)Lokio/Sink;

    move-result-object v1

    invoke-static {v1}, Lokio/Okio;->buffer(Lokio/Sink;)Lokio/BufferedSink;

    move-result-object v1

    .line 197
    :try_start_48
    invoke-virtual {v0, v1}, Lokhttp3/RequestBody;->writeTo(Lokio/BufferedSink;)V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_5a

    .line 199
    invoke-interface {v1}, Lokio/BufferedSink;->close()V

    .line 201
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor$b;->c:Lcom/efs/sdk/net/a/a/h;

    .line 2064
    invoke-virtual {v0}, Lcom/efs/sdk/net/a/a/h;->b()V

    .line 2065
    iget-object v0, v0, Lcom/efs/sdk/net/a/a/h;->b:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    :catchall_5a
    move-exception v0

    .line 199
    invoke-interface {v1}, Lokio/BufferedSink;->close()V

    .line 200
    throw v0
.end method

###### Class com.efs.sdk.net.OkHttpInterceptor.c (com.efs.sdk.net.OkHttpInterceptor$c)
.class final Lcom/efs/sdk/net/OkHttpInterceptor$c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/efs/sdk/net/a/a/f$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/net/OkHttpInterceptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "c"
.end annotation


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:Lokhttp3/Request;

.field private final c:Lokhttp3/Response;

.field private final d:Lokhttp3/Connection;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lokhttp3/Request;Lokhttp3/Response;Lokhttp3/Connection;)V
    .registers 5

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    iput-object p1, p0, Lcom/efs/sdk/net/OkHttpInterceptor$c;->a:Ljava/lang/String;

    .line 239
    iput-object p2, p0, Lcom/efs/sdk/net/OkHttpInterceptor$c;->b:Lokhttp3/Request;

    .line 240
    iput-object p3, p0, Lcom/efs/sdk/net/OkHttpInterceptor$c;->c:Lokhttp3/Response;

    .line 241
    iput-object p4, p0, Lcom/efs/sdk/net/OkHttpInterceptor$c;->d:Lokhttp3/Connection;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    .line 246
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor$c;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final b()I
    .registers 2

    .line 256
    iget-object v0, p0, Lcom/efs/sdk/net/OkHttpInterceptor$c;->c:Lokhttp3/Response;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    return v0
.end method
