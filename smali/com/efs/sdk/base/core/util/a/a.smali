###### Class com.efs.sdk.base.core.util.a.a (com.efs.sdk.base.core.util.a.a)
.class public final Lcom/efs/sdk/base/core/util/a/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/efs/sdk/base/http/IHttpUtil;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/base/core/util/a/a$a;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 32
    invoke-direct {p0}, Lcom/efs/sdk/base/core/util/a/a;-><init>()V

    return-void
.end method

.method public static a()Lcom/efs/sdk/base/core/util/a/a;
    .registers 1

    .line 79
    invoke-static {}, Lcom/efs/sdk/base/core/util/a/a$a;->a()Lcom/efs/sdk/base/core/util/a/a;

    move-result-object v0

    return-object v0
.end method

.method private static a(Ljava/lang/String;Ljava/util/Map;Ljava/io/File;[B)Lcom/efs/sdk/base/http/HttpResponse;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            "[B)",
            "Lcom/efs/sdk/base/http/HttpResponse;"
        }
    .end annotation

    const-string v0, "\' error"

    const-string v1, "post file \'"

    const-string v2, "efs.util.http"

    .line 211
    new-instance v3, Lcom/efs/sdk/base/http/HttpResponse;

    invoke-direct {v3}, Lcom/efs/sdk/base/http/HttpResponse;-><init>()V

    const/4 v4, 0x0

    .line 214
    :try_start_c
    invoke-static {p0, p1}, Lcom/efs/sdk/base/core/util/a/a;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/net/HttpURLConnection;

    move-result-object p1
    :try_end_10
    .catch Ljava/net/UnknownHostException; {:try_start_c .. :try_end_10} :catch_118
    .catch Ljava/net/SocketTimeoutException; {:try_start_c .. :try_end_10} :catch_fb
    .catchall {:try_start_c .. :try_end_10} :catchall_d6

    :try_start_10
    const-string v5, "POST"

    .line 215
    invoke-virtual {p1, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v5, "Connection"

    const-string v6, "close"

    .line 217
    invoke-virtual {p1, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Content-Type"

    const-string v6, "multipart/form-data;boundary=----WebKitFormBoundaryP0Rfzlf32iRoMhmb"

    .line 218
    invoke-virtual {p1, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5
    :try_end_27
    .catch Ljava/net/UnknownHostException; {:try_start_10 .. :try_end_27} :catch_d0
    .catch Ljava/net/SocketTimeoutException; {:try_start_10 .. :try_end_27} :catch_ca
    .catchall {:try_start_10 .. :try_end_27} :catchall_c4

    .line 220
    :try_start_27
    new-instance v6, Ljava/io/DataOutputStream;

    invoke-direct {v6, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2c
    .catch Ljava/net/UnknownHostException; {:try_start_27 .. :try_end_2c} :catch_c0
    .catch Ljava/net/SocketTimeoutException; {:try_start_27 .. :try_end_2c} :catch_bc
    .catchall {:try_start_27 .. :try_end_2c} :catchall_b8

    :try_start_2c
    const-string v7, "------WebKitFormBoundaryP0Rfzlf32iRoMhmb\r\n"

    .line 223
    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V
    :try_end_31
    .catch Ljava/net/UnknownHostException; {:try_start_2c .. :try_end_31} :catch_b5
    .catch Ljava/net/SocketTimeoutException; {:try_start_2c .. :try_end_31} :catch_b2
    .catchall {:try_start_2c .. :try_end_31} :catchall_af

    const/4 v7, 0x0

    const-string v8, "\r\n"

    if-nez p3, :cond_89

    if-eqz p2, :cond_7c

    .line 227
    :try_start_38
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p3

    if-nez p3, :cond_3f

    goto :goto_7c

    .line 230
    :cond_3f
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v9, "Content-Disposition: form-data;name=\"file\";filename=\""

    invoke-direct {p3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v9, "\"\r\n"

    invoke-virtual {p3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v6, p3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 231
    invoke-virtual {v6, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 232
    new-instance p3, Ljava/io/FileInputStream;

    invoke-direct {p3, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_63
    .catch Ljava/net/UnknownHostException; {:try_start_38 .. :try_end_63} :catch_b5
    .catch Ljava/net/SocketTimeoutException; {:try_start_38 .. :try_end_63} :catch_b2
    .catchall {:try_start_38 .. :try_end_63} :catchall_af

    const/16 p2, 0x1000

    :try_start_65
    new-array p2, p2, [B

    .line 235
    :goto_67
    invoke-virtual {p3, p2}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    const/4 v9, -0x1

    if-eq v4, v9, :cond_72

    .line 236
    invoke-virtual {v6, p2, v7, v4}, Ljava/io/DataOutputStream;->write([BII)V
    :try_end_71
    .catch Ljava/net/UnknownHostException; {:try_start_65 .. :try_end_71} :catch_79
    .catch Ljava/net/SocketTimeoutException; {:try_start_65 .. :try_end_71} :catch_76
    .catchall {:try_start_65 .. :try_end_71} :catchall_74

    goto :goto_67

    :cond_72
    move-object v4, p3

    goto :goto_95

    :catchall_74
    move-exception p2

    goto :goto_c8

    :catch_76
    move-exception p2

    goto/16 :goto_ce

    :catch_79
    move-exception p2

    goto/16 :goto_d4

    .line 260
    :cond_7c
    :goto_7c
    invoke-static {p1}, Lcom/efs/sdk/base/core/util/a/a;->b(Ljava/net/HttpURLConnection;)V

    .line 261
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 262
    invoke-static {v6}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 263
    invoke-static {v4}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    return-object v3

    :cond_89
    :try_start_89
    const-string p2, "Content-Disposition: form-data;name=\"file\";filename=\"f\"\r\n"

    .line 239
    invoke-virtual {v6, p2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 240
    invoke-virtual {v6, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 241
    array-length p2, p3

    invoke-virtual {v6, p3, v7, p2}, Ljava/io/DataOutputStream;->write([BII)V

    .line 243
    :goto_95
    invoke-virtual {v6, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    const-string p2, "------WebKitFormBoundaryP0Rfzlf32iRoMhmb--\r\n"

    .line 244
    invoke-virtual {v6, p2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 245
    invoke-static {p1}, Lcom/efs/sdk/base/core/util/a/a;->a(Ljava/net/HttpURLConnection;)Lcom/efs/sdk/base/http/HttpResponse;

    move-result-object v3
    :try_end_a1
    .catch Ljava/net/UnknownHostException; {:try_start_89 .. :try_end_a1} :catch_b5
    .catch Ljava/net/SocketTimeoutException; {:try_start_89 .. :try_end_a1} :catch_b2
    .catchall {:try_start_89 .. :try_end_a1} :catchall_af

    .line 260
    invoke-static {p1}, Lcom/efs/sdk/base/core/util/a/a;->b(Ljava/net/HttpURLConnection;)V

    .line 261
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 262
    invoke-static {v6}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 263
    invoke-static {v4}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    goto/16 :goto_137

    :catchall_af
    move-exception p2

    move-object p3, v4

    goto :goto_c8

    :catch_b2
    move-exception p2

    move-object p3, v4

    goto :goto_ce

    :catch_b5
    move-exception p2

    move-object p3, v4

    goto :goto_d4

    :catchall_b8
    move-exception p2

    move-object p3, v4

    move-object v6, p3

    goto :goto_c8

    :catch_bc
    move-exception p2

    move-object p3, v4

    move-object v6, p3

    goto :goto_ce

    :catch_c0
    move-exception p2

    move-object p3, v4

    move-object v6, p3

    goto :goto_d4

    :catchall_c4
    move-exception p2

    move-object p3, v4

    move-object v5, p3

    move-object v6, v5

    :goto_c8
    move-object v4, p1

    goto :goto_da

    :catch_ca
    move-exception p2

    move-object p3, v4

    move-object v5, p3

    move-object v6, v5

    :goto_ce
    move-object v4, p1

    goto :goto_ff

    :catch_d0
    move-exception p2

    move-object p3, v4

    move-object v5, p3

    move-object v6, v5

    :goto_d4
    move-object v4, p1

    goto :goto_11c

    :catchall_d6
    move-exception p2

    move-object p3, v4

    move-object v5, p3

    move-object v6, v5

    .line 258
    :goto_da
    :try_start_da
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p2}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_ee
    .catchall {:try_start_da .. :try_end_ee} :catchall_13b

    .line 260
    :goto_ee
    invoke-static {v4}, Lcom/efs/sdk/base/core/util/a/a;->b(Ljava/net/HttpURLConnection;)V

    .line 261
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 262
    invoke-static {v6}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 263
    invoke-static {p3}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    goto :goto_137

    :catch_fb
    move-exception p2

    move-object p3, v4

    move-object v5, p3

    move-object v6, v5

    :goto_ff
    const/4 p1, -0x3

    .line 254
    :try_start_100
    invoke-virtual {v3, p1}, Lcom/efs/sdk/base/http/HttpResponse;->setHttpCode(I)V

    .line 255
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p2}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_ee

    :catch_118
    move-exception p2

    move-object p3, v4

    move-object v5, p3

    move-object v6, v5

    :goto_11c
    const/4 p1, -0x2

    .line 250
    invoke-virtual {v3, p1}, Lcom/efs/sdk/base/http/HttpResponse;->setHttpCode(I)V

    .line 251
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\' error\uff0c maybe network is disconnect"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p2}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_136
    .catchall {:try_start_100 .. :try_end_136} :catchall_13b

    goto :goto_ee

    .line 265
    :goto_137
    invoke-virtual {v3, p0}, Lcom/efs/sdk/base/http/HttpResponse;->setReqUrl(Ljava/lang/String;)V

    return-object v3

    :catchall_13b
    move-exception p0

    .line 260
    invoke-static {v4}, Lcom/efs/sdk/base/core/util/a/a;->b(Ljava/net/HttpURLConnection;)V

    .line 261
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 262
    invoke-static {v6}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 263
    invoke-static {p3}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 264
    throw p0
.end method

.method private static a(Ljava/net/HttpURLConnection;)Lcom/efs/sdk/base/http/HttpResponse;
    .registers 6

    .line 118
    new-instance v0, Lcom/efs/sdk/base/http/HttpResponse;

    invoke-direct {v0}, Lcom/efs/sdk/base/http/HttpResponse;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    const/4 v1, 0x0

    .line 129
    :try_start_9
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 130
    invoke-virtual {v0, v2}, Lcom/efs/sdk/base/http/HttpResponse;->setHttpCode(I)V

    .line 133
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_3a

    const/16 v2, 0x400

    :try_start_16
    new-array v2, v2, [B

    .line 136
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_21
    .catchall {:try_start_16 .. :try_end_21} :catchall_36

    .line 138
    :goto_21
    :try_start_21
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v4, -0x1

    if-eq v1, v4, :cond_2d

    const/4 v4, 0x0

    .line 139
    invoke-virtual {v3, v2, v4, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_21

    .line 141
    :cond_2d
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/efs/sdk/base/http/HttpResponse;->data:Ljava/lang/String;
    :try_end_33
    .catchall {:try_start_21 .. :try_end_33} :catchall_34

    goto :goto_45

    :catchall_34
    move-exception v1

    goto :goto_3e

    :catchall_36
    move-exception v2

    move-object v3, v1

    move-object v1, v2

    goto :goto_3e

    :catchall_3a
    move-exception p0

    move-object v3, v1

    move-object v1, p0

    move-object p0, v3

    :goto_3e
    :try_start_3e
    const-string v2, "efs.util.http"

    const-string v4, "get response error"

    .line 144
    invoke-static {v2, v4, v1}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_45
    .catchall {:try_start_3e .. :try_end_45} :catchall_4c

    .line 146
    :goto_45
    invoke-static {p0}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 147
    invoke-static {v3}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    return-object v0

    :catchall_4c
    move-exception v0

    .line 146
    invoke-static {p0}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 147
    invoke-static {v3}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 148
    throw v0
.end method

.method private static a(Ljava/lang/String;Ljava/util/Map;)Ljava/net/HttpURLConnection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/net/HttpURLConnection;"
        }
    .end annotation

    .line 92
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 93
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/16 v0, 0x3a98

    .line 94
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x2710

    .line 95
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x1

    .line 96
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 97
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const/4 v0, 0x0

    .line 98
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    if-nez p1, :cond_26

    .line 102
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    .line 105
    :cond_26
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 106
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2e

    :cond_4a
    return-object p0
.end method

.method private static b(Ljava/net/HttpURLConnection;)V
    .registers 1

    if-eqz p0, :cond_c

    .line 309
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 313
    :try_start_5
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_c

    :catchall_c
    :cond_c
    return-void
.end method


# virtual methods
.method public final get(Ljava/lang/String;Ljava/util/Map;)Lcom/efs/sdk/base/http/HttpResponse;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/efs/sdk/base/http/HttpResponse;"
        }
    .end annotation

    const-string v0, "\' error"

    const-string v1, "get request \'"

    const-string v2, "efs.util.http"

    .line 157
    new-instance v3, Lcom/efs/sdk/base/http/HttpResponse;

    invoke-direct {v3}, Lcom/efs/sdk/base/http/HttpResponse;-><init>()V

    const/4 v4, 0x0

    :goto_c
    const/4 v5, 0x3

    if-ge v4, v5, :cond_87

    const/4 v5, 0x0

    .line 162
    :try_start_10
    invoke-static {p1, p2}, Lcom/efs/sdk/base/core/util/a/a;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/net/HttpURLConnection;

    move-result-object v5

    const-string v6, "GET"

    .line 163
    invoke-virtual {v5, v6}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v6, 0x1

    .line 164
    invoke-virtual {v5, v6}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v6, "Connection"

    const-string v7, "close"

    .line 165
    invoke-virtual {v5, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->connect()V

    .line 167
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/a/a;->a(Ljava/net/HttpURLConnection;)Lcom/efs/sdk/base/http/HttpResponse;

    move-result-object v3
    :try_end_2b
    .catch Ljava/net/UnknownHostException; {:try_start_10 .. :try_end_2b} :catch_66
    .catch Ljava/net/SocketTimeoutException; {:try_start_10 .. :try_end_2b} :catch_4a
    .catchall {:try_start_10 .. :try_end_2b} :catchall_2f

    .line 186
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/a/a;->b(Ljava/net/HttpURLConnection;)V

    goto :goto_87

    :catchall_2f
    move-exception v6

    .line 183
    :try_start_30
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7, v6}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_44
    .catchall {:try_start_30 .. :try_end_44} :catchall_82

    :goto_44
    add-int/lit8 v4, v4, 0x1

    .line 186
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/a/a;->b(Ljava/net/HttpURLConnection;)V

    goto :goto_c

    :catch_4a
    move-exception v6

    const/4 v7, -0x3

    .line 178
    :try_start_4c
    invoke-virtual {v3, v7}, Lcom/efs/sdk/base/http/HttpResponse;->setHttpCode(I)V

    .line 179
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "post file \'"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7, v6}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_44

    :catch_66
    move-exception v6

    const/4 v7, -0x2

    .line 173
    invoke-virtual {v3, v7}, Lcom/efs/sdk/base/http/HttpResponse;->setHttpCode(I)V

    .line 174
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\' error\uff0c maybe network is disconnect"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7, v6}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_81
    .catchall {:try_start_4c .. :try_end_81} :catchall_82

    goto :goto_44

    :catchall_82
    move-exception p1

    .line 186
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/a/a;->b(Ljava/net/HttpURLConnection;)V

    .line 187
    throw p1

    .line 189
    :cond_87
    :goto_87
    invoke-virtual {v3, p1}, Lcom/efs/sdk/base/http/HttpResponse;->setReqUrl(Ljava/lang/String;)V

    return-object v3
.end method

.method public final post(Ljava/lang/String;Ljava/util/Map;Ljava/io/File;)Lcom/efs/sdk/base/http/HttpResponse;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            ")",
            "Lcom/efs/sdk/base/http/HttpResponse;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 202
    invoke-static {p1, p2, p3, v0}, Lcom/efs/sdk/base/core/util/a/a;->a(Ljava/lang/String;Ljava/util/Map;Ljava/io/File;[B)Lcom/efs/sdk/base/http/HttpResponse;

    move-result-object p1

    return-object p1
.end method

.method public final post(Ljava/lang/String;Ljava/util/Map;[B)Lcom/efs/sdk/base/http/HttpResponse;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B)",
            "Lcom/efs/sdk/base/http/HttpResponse;"
        }
    .end annotation

    const-string v0, "\' error"

    const-string v1, "efs.util.http"

    .line 276
    new-instance v2, Lcom/efs/sdk/base/http/HttpResponse;

    invoke-direct {v2}, Lcom/efs/sdk/base/http/HttpResponse;-><init>()V

    const/4 v3, 0x0

    .line 279
    :try_start_a
    invoke-static {p1, p2}, Lcom/efs/sdk/base/core/util/a/a;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/net/HttpURLConnection;

    move-result-object p2
    :try_end_e
    .catch Ljava/net/UnknownHostException; {:try_start_a .. :try_end_e} :catch_68
    .catch Ljava/net/SocketTimeoutException; {:try_start_a .. :try_end_e} :catch_4b
    .catchall {:try_start_a .. :try_end_e} :catchall_32

    :try_start_e
    const-string v4, "POST"

    .line 281
    invoke-virtual {p2, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v4, "Connection"

    const-string v5, "close"

    .line 282
    invoke-virtual {p2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    .line 284
    invoke-virtual {v3, p3}, Ljava/io/OutputStream;->write([B)V

    .line 285
    invoke-static {p2}, Lcom/efs/sdk/base/core/util/a/a;->a(Ljava/net/HttpURLConnection;)Lcom/efs/sdk/base/http/HttpResponse;

    move-result-object v2
    :try_end_25
    .catch Ljava/net/UnknownHostException; {:try_start_e .. :try_end_25} :catch_30
    .catch Ljava/net/SocketTimeoutException; {:try_start_e .. :try_end_25} :catch_2e
    .catchall {:try_start_e .. :try_end_25} :catchall_2c

    .line 300
    :goto_25
    invoke-static {v3}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 301
    invoke-static {p2}, Lcom/efs/sdk/base/core/util/a/a;->b(Ljava/net/HttpURLConnection;)V

    goto :goto_87

    :catchall_2c
    move-exception p3

    goto :goto_34

    :catch_2e
    move-exception p3

    goto :goto_4d

    :catch_30
    move-exception p3

    goto :goto_6a

    :catchall_32
    move-exception p3

    move-object p2, v3

    .line 298
    :goto_34
    :try_start_34
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "post data \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p3}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_25

    :catch_4b
    move-exception p3

    move-object p2, v3

    :goto_4d
    const/4 v4, -0x3

    .line 294
    invoke-virtual {v2, v4}, Lcom/efs/sdk/base/http/HttpResponse;->setHttpCode(I)V

    .line 295
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "post file \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p3}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_25

    :catch_68
    move-exception p3

    move-object p2, v3

    :goto_6a
    const/4 v0, -0x2

    .line 290
    invoke-virtual {v2, v0}, Lcom/efs/sdk/base/http/HttpResponse;->setHttpCode(I)V

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "post data to \'"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\' error\uff0c maybe network is disconnect"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p3}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_86
    .catchall {:try_start_34 .. :try_end_86} :catchall_8b

    goto :goto_25

    .line 303
    :goto_87
    invoke-virtual {v2, p1}, Lcom/efs/sdk/base/http/HttpResponse;->setReqUrl(Ljava/lang/String;)V

    return-object v2

    :catchall_8b
    move-exception p1

    .line 300
    invoke-static {v3}, Lcom/efs/sdk/base/core/util/b;->a(Ljava/io/Closeable;)V

    .line 301
    invoke-static {p2}, Lcom/efs/sdk/base/core/util/a/a;->b(Ljava/net/HttpURLConnection;)V

    .line 302
    throw p1
.end method

.method public final postAsFile(Ljava/lang/String;Ljava/util/Map;[B)Lcom/efs/sdk/base/http/HttpResponse;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B)",
            "Lcom/efs/sdk/base/http/HttpResponse;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 196
    invoke-static {p1, p2, v0, p3}, Lcom/efs/sdk/base/core/util/a/a;->a(Ljava/lang/String;Ljava/util/Map;Ljava/io/File;[B)Lcom/efs/sdk/base/http/HttpResponse;

    move-result-object p1

    return-object p1
.end method

###### Class com.efs.sdk.base.core.util.a.a.C0012a (com.efs.sdk.base.core.util.a.a$a)
.class final Lcom/efs/sdk/base/core/util/a/a$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/base/core/util/a/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/efs/sdk/base/core/util/a/a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 72
    new-instance v0, Lcom/efs/sdk/base/core/util/a/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/efs/sdk/base/core/util/a/a;-><init>(B)V

    sput-object v0, Lcom/efs/sdk/base/core/util/a/a$a;->a:Lcom/efs/sdk/base/core/util/a/a;

    return-void
.end method

.method static synthetic a()Lcom/efs/sdk/base/core/util/a/a;
    .registers 1

    .line 71
    sget-object v0, Lcom/efs/sdk/base/core/util/a/a$a;->a:Lcom/efs/sdk/base/core/util/a/a;

    return-object v0
.end method
