###### Class cn.leancloud.upload.QiniuAccessor (cn.leancloud.upload.QiniuAccessor)
.class Lcn/leancloud/upload/QiniuAccessor;
.super Ljava/lang/Object;
.source "QiniuAccessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;,
        Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;
    }
.end annotation


# static fields
.field static final BLOCK_SIZE:I = 0x400000

.field static final DEFAULT_CONTENT_TYPE:Ljava/lang/String; = "application/octet-stream"

.field static final HEAD_AUTHORIZATION:Ljava/lang/String; = "Authorization"

.field static final HEAD_CONTENT_LENGTH:Ljava/lang/String; = "Content-Length"

.field static final HEAD_CONTENT_TYPE:Ljava/lang/String; = "Content-Type"

.field private static LOGGER:Lcn/leancloud/LCLogger; = null

.field static final NONWIFI_CHUNK_SIZE:I = 0x10000

.field static final QINIU_BRICK_UPLOAD_EP:Ljava/lang/String; = "%s/bput/%s/%d"

.field static final QINIU_CREATE_BLOCK_EP:Ljava/lang/String; = "%s/mkblk/%d"

.field static final QINIU_HOST:Ljava/lang/String; = "http://upload.qiniu.com"

.field static final QINIU_MKFILE_EP:Ljava/lang/String; = "%s/mkfile/%d/key/%s"

.field static final TEXT_CONTENT_TYPE:Ljava/lang/String; = "text/plain"

.field static final WIFI_CHUNK_SIZE:I = 0x40000


# instance fields
.field private client:Lokhttp3/OkHttpClient;

.field private fileKey:Ljava/lang/String;

.field private uploadToken:Ljava/lang/String;

.field private uploadUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 50
    const-class v0, Lcn/leancloud/upload/QiniuAccessor;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/upload/QiniuAccessor;->LOGGER:Lcn/leancloud/LCLogger;

    return-void
.end method

.method constructor <init>(Lokhttp3/OkHttpClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "http://upload.qiniu.com"

    .line 142
    iput-object v0, p0, Lcn/leancloud/upload/QiniuAccessor;->uploadUrl:Ljava/lang/String;

    .line 145
    iput-object p1, p0, Lcn/leancloud/upload/QiniuAccessor;->client:Lokhttp3/OkHttpClient;

    .line 146
    iput-object p2, p0, Lcn/leancloud/upload/QiniuAccessor;->uploadToken:Ljava/lang/String;

    .line 147
    iput-object p3, p0, Lcn/leancloud/upload/QiniuAccessor;->fileKey:Ljava/lang/String;

    .line 148
    invoke-static {p4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_15

    .line 149
    iput-object p4, p0, Lcn/leancloud/upload/QiniuAccessor;->uploadUrl:Ljava/lang/String;

    :cond_15
    return-void
.end method

.method private static parseQiniuResponse(Lokhttp3/Response;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lokhttp3/Response;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 155
    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result v0

    .line 156
    invoke-virtual {p0}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object v1

    const-string v2, "X-Log"

    .line 158
    invoke-virtual {p0, v2}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x191

    if-eq v0, v3, :cond_71

    .line 162
    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v3

    if-eqz v3, :cond_69

    .line 165
    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object p0

    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->stringFromBytes([B)Ljava/lang/String;

    move-result-object p0

    .line 167
    :try_start_24
    div-int/lit8 v3, v0, 0x64

    const/4 v4, 0x2

    if-ne v3, v4, :cond_34

    .line 168
    invoke-static {p0, p1}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_2d} :catch_2e

    return-object p0

    :catch_2e
    move-exception p1

    .line 172
    sget-object v3, Lcn/leancloud/upload/QiniuAccessor;->LOGGER:Lcn/leancloud/LCLogger;

    invoke-virtual {v3, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V

    .line 175
    :cond_34
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-gtz p1, :cond_4c

    .line 178
    invoke-static {v2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_46

    .line 179
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 181
    :cond_46
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 176
    :cond_4c
    new-instance p1, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 163
    :cond_69
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "invalid response"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 161
    :cond_71
    new-instance p0, Ljava/lang/Exception;

    const-string/jumbo p1, "unauthorized to create Qiniu Block"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private validateCrc32Value(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;[BII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    .line 298
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 299
    invoke-virtual {v0, p2, p3, p4}, Ljava/util/zip/CRC32;->update([BII)V

    .line 300
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p2

    if-eqz p1, :cond_20

    .line 301
    invoke-static {p1}, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->access$200(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;)J

    move-result-wide v0

    cmp-long p1, v0, p2

    if-nez p1, :cond_17

    goto :goto_20

    .line 302
    :cond_17
    new-instance p1, Lcn/leancloud/LCException;

    const/4 p2, -0x1

    const-string p3, "CRC32 validation failure for chunk upload"

    invoke-direct {p1, p2, p3}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    throw p1

    :cond_20
    :goto_20
    return-void
.end method


# virtual methods
.method public createBlockInQiniu(II[BI)Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;
    .registers 13

    const-string v0, "application/octet-stream"

    const-string v1, "createBlockInQiniu with uploadUrl: "

    const-string v2, "UpToken "

    :try_start_6
    const-string v3, "%s/mkblk/%d"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 211
    iget-object v5, p0, Lcn/leancloud/upload/QiniuAccessor;->uploadUrl:Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v4, v7

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 212
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    .line 213
    invoke-virtual {v4, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v5, "Content-Type"

    .line 214
    invoke-virtual {v4, v5, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v5, "Content-Length"

    .line 215
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v5, "Authorization"

    .line 216
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/leancloud/upload/QiniuAccessor;->uploadToken:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 218
    sget-object v2, Lcn/leancloud/upload/QiniuAccessor;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 219
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    invoke-static {v0, p3, v6, p2}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[BII)Lokhttp3/RequestBody;

    move-result-object v0

    .line 220
    invoke-virtual {v4, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 222
    iget-object v1, p0, Lcn/leancloud/upload/QiniuAccessor;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 223
    const-class v1, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;

    invoke-static {v0, v1}, Lcn/leancloud/upload/QiniuAccessor;->parseQiniuResponse(Lokhttp3/Response;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_79} :catch_7a

    return-object v0

    :catch_7a
    move-exception v0

    add-int/lit8 v1, p4, -0x1

    if-lez p4, :cond_84

    .line 226
    invoke-virtual {p0, p1, p2, p3, v1}, Lcn/leancloud/upload/QiniuAccessor;->createBlockInQiniu(II[BI)Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;

    move-result-object p1

    return-object p1

    .line 228
    :cond_84
    sget-object p1, Lcn/leancloud/upload/QiniuAccessor;->LOGGER:Lcn/leancloud/LCLogger;

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public makeFile(ILjava/util/List;I)Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string/jumbo v0, "text/plain"

    const-string v1, "makeFile to qiniu with uploadUrl: "

    const-string v2, "UpToken "

    :try_start_7
    const-string v3, "%s/mkfile/%d/key/%s"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    .line 336
    iget-object v5, p0, Lcn/leancloud/upload/QiniuAccessor;->uploadUrl:Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v4, v6

    iget-object v5, p0, Lcn/leancloud/upload/QiniuAccessor;->fileKey:Ljava/lang/String;

    .line 337
    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    const/16 v6, 0xa

    invoke-static {v5, v6}, Lcn/leancloud/codec/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    aput-object v5, v4, v6

    .line 336
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ","

    .line 338
    invoke-static {v4, p2}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v4

    .line 339
    new-instance v5, Lokhttp3/Request$Builder;

    invoke-direct {v5}, Lokhttp3/Request$Builder;-><init>()V

    .line 340
    invoke-virtual {v5, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v6, "Content-Type"

    .line 341
    invoke-virtual {v5, v6, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v6, "Content-Length"

    .line 342
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v6, "Authorization"

    .line 343
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/leancloud/upload/QiniuAccessor;->uploadToken:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v6, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 345
    sget-object v2, Lcn/leancloud/upload/QiniuAccessor;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 346
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    invoke-static {v0, v4}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object v0

    invoke-virtual {v5, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 347
    iget-object v1, p0, Lcn/leancloud/upload/QiniuAccessor;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 348
    const-class v1, Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;

    invoke-static {v0, v1}, Lcn/leancloud/upload/QiniuAccessor;->parseQiniuResponse(Lokhttp3/Response;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_93} :catch_94

    return-object v0

    :catch_94
    move-exception v0

    add-int/lit8 v1, p3, -0x1

    if-lez p3, :cond_9e

    .line 351
    invoke-virtual {p0, p1, p2, v1}, Lcn/leancloud/upload/QiniuAccessor;->makeFile(ILjava/util/List;I)Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;

    move-result-object p1

    return-object p1

    .line 353
    :cond_9e
    sget-object p1, Lcn/leancloud/upload/QiniuAccessor;->LOGGER:Lcn/leancloud/LCLogger;

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public putFileBlocksToQiniu(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;I[BII)Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;
    .registers 14

    const-string v0, "application/octet-stream"

    const-string v1, "putFileBlocksToQiniu with uploadUrl: "

    const-string v2, "UpToken "

    :try_start_6
    const-string v3, "%s/bput/%s/%d"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    .line 270
    iget-object v5, p0, Lcn/leancloud/upload/QiniuAccessor;->uploadUrl:Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {p1}, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->access$000(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v4, v7

    invoke-static {p1}, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->access$100(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x2

    aput-object v5, v4, v7

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 271
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    .line 272
    invoke-virtual {v4, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v5, "Content-Type"

    .line 273
    invoke-virtual {v4, v5, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v5, "Content-Length"

    .line 274
    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v5, "Authorization"

    .line 275
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/leancloud/upload/QiniuAccessor;->uploadToken:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 277
    sget-object v2, Lcn/leancloud/upload/QiniuAccessor;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 279
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    invoke-static {v0, p3, v6, p4}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[BII)Lokhttp3/RequestBody;

    move-result-object v0

    .line 281
    invoke-virtual {v4, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 282
    iget-object v1, p0, Lcn/leancloud/upload/QiniuAccessor;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 283
    const-class v1, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;

    invoke-static {v0, v1}, Lcn/leancloud/upload/QiniuAccessor;->parseQiniuResponse(Lokhttp3/Response;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;

    .line 284
    invoke-direct {p0, v0, p3, v6, p4}, Lcn/leancloud/upload/QiniuAccessor;->validateCrc32Value(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;[BII)V
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_87} :catch_88

    return-object v0

    :catch_88
    move-exception v0

    add-int/lit8 v6, p5, -0x1

    if-lez p5, :cond_97

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    .line 288
    invoke-virtual/range {v1 .. v6}, Lcn/leancloud/upload/QiniuAccessor;->putFileBlocksToQiniu(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;I[BII)Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;

    move-result-object p1

    return-object p1

    .line 290
    :cond_97
    sget-object p1, Lcn/leancloud/upload/QiniuAccessor;->LOGGER:Lcn/leancloud/LCLogger;

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

###### Class cn.leancloud.upload.QiniuAccessor.QiniuBlockResponseData (cn.leancloud.upload.QiniuAccessor$QiniuBlockResponseData)
.class Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;
.super Ljava/lang/Object;
.source "QiniuAccessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/upload/QiniuAccessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "QiniuBlockResponseData"
.end annotation


# instance fields
.field private checksum:Ljava/lang/String;

.field private crc32:J

.field private ctx:Ljava/lang/String;

.field private host:Ljava/lang/String;

.field private offset:I


# direct methods
.method constructor <init>()V
    .registers 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;)Ljava/lang/String;
    .registers 1

    .line 67
    iget-object p0, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->ctx:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;)I
    .registers 1

    .line 67
    iget p0, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->offset:I

    return p0
.end method

.method static synthetic access$200(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;)J
    .registers 3

    .line 67
    iget-wide v0, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->crc32:J

    return-wide v0
.end method


# virtual methods
.method public getChecksum()Ljava/lang/String;
    .registers 2

    .line 107
    iget-object v0, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->checksum:Ljava/lang/String;

    return-object v0
.end method

.method public getCrc32()J
    .registers 3

    .line 83
    iget-wide v0, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->crc32:J

    return-wide v0
.end method

.method public getCtx()Ljava/lang/String;
    .registers 2

    .line 75
    iget-object v0, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->ctx:Ljava/lang/String;

    return-object v0
.end method

.method public getHost()Ljava/lang/String;
    .registers 2

    .line 99
    iget-object v0, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getOffset()I
    .registers 2

    .line 91
    iget v0, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->offset:I

    return v0
.end method

.method public setChecksum(Ljava/lang/String;)V
    .registers 2

    .line 111
    iput-object p1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->checksum:Ljava/lang/String;

    return-void
.end method

.method public setCrc32(J)V
    .registers 3

    .line 87
    iput-wide p1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->crc32:J

    return-void
.end method

.method public setCtx(Ljava/lang/String;)V
    .registers 2

    .line 79
    iput-object p1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->ctx:Ljava/lang/String;

    return-void
.end method

.method public setHost(Ljava/lang/String;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->host:Ljava/lang/String;

    return-void
.end method

.method public setOffset(I)V
    .registers 2

    .line 95
    iput p1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->offset:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "QiniuBlockResponseData{ctx=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->ctx:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', crc32="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->crc32:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->offset:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", host=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', checksum=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->checksum:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class cn.leancloud.upload.QiniuAccessor.QiniuMKFileResponseData (cn.leancloud.upload.QiniuAccessor$QiniuMKFileResponseData)
.class Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;
.super Ljava/lang/Object;
.source "QiniuAccessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/upload/QiniuAccessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "QiniuMKFileResponseData"
.end annotation


# instance fields
.field public hash:Ljava/lang/String;

.field public key:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "QiniuMKFileResponseData{key=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', hash=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;->hash:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
