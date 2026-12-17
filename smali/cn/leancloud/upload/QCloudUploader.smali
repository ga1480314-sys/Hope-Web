###### Class cn.leancloud.upload.QCloudUploader (cn.leancloud.upload.QCloudUploader)
.class public Lcn/leancloud/upload/QCloudUploader;
.super Lcn/leancloud/upload/HttpClientUploader;
.source "QCloudUploader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;
    }
.end annotation


# static fields
.field private static final APPLICATION_OCTET_STREAM:Ljava/lang/String; = "application/octet-stream"

.field private static final DEFAULT_SLICE_LEN:I = 0x80000

.field private static final FILE_CONTENT:Ljava/lang/String; = "filecontent"

.field private static final HEADER_AUTHORIZATION:Ljava/lang/String; = "Authorization"

.field private static final HEADER_CONTENT_TYPE:Ljava/lang/String; = "Content-Type"

.field private static final MULTIPART_FORM_DATA:Ljava/lang/String; = "multipart/form-data"

.field private static final OP_UPLOAD:Ljava/lang/String; = "upload"

.field private static final OP_UPLOAD_SLICE:Ljava/lang/String; = "upload_slice"

.field private static final PARAM_ACCESS_URL:Ljava/lang/String; = "access_url"

.field private static final PARAM_FILE_SIZE:Ljava/lang/String; = "filesize"

.field private static final PARAM_OFFSET:Ljava/lang/String; = "offset"

.field private static final PARAM_OP:Ljava/lang/String; = "op"

.field private static final PARAM_SESSION:Ljava/lang/String; = "session"

.field private static final PARAM_SHA:Ljava/lang/String; = "sha"

.field private static final PARAM_SLICE_SIZE:Ljava/lang/String; = "slice_size"

.field private static final RETRY_TIMES:I = 0x5


# instance fields
.field private fileKey:Ljava/lang/String;

.field private fileSha:Ljava/lang/String;

.field private tasks:Ljava/util/concurrent/atomic/AtomicReferenceArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceArray<",
            "Ljava/util/concurrent/Future;",
            ">;"
        }
    .end annotation
.end field

.field private token:Ljava/lang/String;

.field private uploadUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/LCFile;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/callback/ProgressCallback;)V
    .registers 5

    .line 41
    invoke-direct {p0, p1, p4}, Lcn/leancloud/upload/HttpClientUploader;-><init>(Lcn/leancloud/LCFile;Lcn/leancloud/callback/ProgressCallback;)V

    .line 43
    invoke-virtual {p1}, Lcn/leancloud/LCFile;->getKey()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/upload/QCloudUploader;->fileKey:Ljava/lang/String;

    .line 44
    iput-object p3, p0, Lcn/leancloud/upload/QCloudUploader;->uploadUrl:Ljava/lang/String;

    .line 45
    iput-object p2, p0, Lcn/leancloud/upload/QCloudUploader;->token:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(II)I
    .registers 2

    .line 17
    invoke-static {p0, p1}, Lcn/leancloud/upload/QCloudUploader;->getCurrentSliceLength(II)I

    move-result p0

    return p0
.end method

.method private static getCurrentSliceLength(II)I
    .registers 3

    const/high16 v0, 0x80000

    mul-int/2addr p0, v0

    sub-int/2addr p1, p0

    if-lt p1, v0, :cond_7

    goto :goto_8

    :cond_7
    move v0, p1

    :goto_8
    return v0
.end method

.method private static parseSliceUploadResponse(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;
    .registers 2

    .line 134
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 136
    :try_start_6
    invoke-static {p0}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;

    move-result-object p0

    const-string v0, "data"

    .line 137
    invoke-virtual {p0, v0}, Lcn/leancloud/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;

    move-result-object p0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_10} :catch_11

    return-object p0

    :catch_11
    :cond_11
    const/4 p0, 0x0

    return-object p0
.end method

.method private uploadControlSlice(Ljava/lang/String;Ljava/lang/String;[B)Lcn/leancloud/json/JSONObject;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    const-string v0, "multipart/form-data"

    .line 153
    new-instance v1, Lokhttp3/MultipartBody$Builder;

    invoke-direct {v1}, Lokhttp3/MultipartBody$Builder;-><init>()V

    .line 155
    :try_start_7
    invoke-static {p3}, Lcn/leancloud/codec/SHA1;->compute([B)Ljava/lang/String;

    move-result-object v2

    const-string v3, "sha"

    .line 156
    invoke-virtual {v1, v3, v2}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    const-string v2, "op"

    const-string/jumbo v3, "upload_slice"

    .line 157
    invoke-virtual {v1, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    const-string v2, "filesize"

    .line 158
    array-length p3, p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, v2, p3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    const-string/jumbo p3, "slice_size"

    const/high16 v2, 0x80000

    .line 159
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p3, v2}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    .line 161
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object p3

    if-eqz p3, :cond_37

    .line 163
    invoke-virtual {v1, p3}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    .line 166
    :cond_37
    new-instance p3, Lokhttp3/Request$Builder;

    invoke-direct {p3}, Lokhttp3/Request$Builder;-><init>()V

    .line 167
    invoke-virtual {p3, p2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string p2, "Authorization"

    .line 168
    invoke-virtual {p3, p2, p1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string p1, "Content-Type"

    .line 169
    invoke-virtual {p3, p1, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 170
    invoke-virtual {v1}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object p1

    invoke-virtual {p3, p1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    .line 172
    invoke-virtual {p3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    const/4 p2, 0x5

    .line 173
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/upload/QCloudUploader;->executeWithRetry(Lokhttp3/Request;I)Lokhttp3/Response;

    move-result-object p1

    if-eqz p1, :cond_6c

    .line 175
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object p1

    .line 176
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->stringFromBytes([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/leancloud/upload/QCloudUploader;->parseSliceUploadResponse(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;

    move-result-object p1
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_6b} :catch_6e

    return-object p1

    :cond_6c
    const/4 p1, 0x0

    return-object p1

    .line 179
    :catch_6e
    new-instance p1, Lcn/leancloud/LCException;

    const/4 p2, -0x1

    const-string p3, "Upload file failure"

    invoke-direct {p1, p2, p3}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method private uploadFile([B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    const-string v0, "multipart/form-data"

    .line 96
    :try_start_2
    invoke-static {p1}, Lcn/leancloud/codec/SHA1;->compute([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcn/leancloud/upload/QCloudUploader;->fileSha:Ljava/lang/String;

    .line 97
    new-instance v1, Lokhttp3/MultipartBody$Builder;

    invoke-direct {v1}, Lokhttp3/MultipartBody$Builder;-><init>()V

    const-string v2, "application/octet-stream"

    .line 99
    invoke-static {v2}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v2

    array-length v3, p1

    const/4 v4, 0x0

    .line 100
    invoke-static {v4, v3}, Lcn/leancloud/upload/QCloudUploader;->getCurrentSliceLength(II)I

    move-result v3

    .line 99
    invoke-static {v2, p1, v4, v3}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[BII)Lokhttp3/RequestBody;

    move-result-object p1

    const-string v2, "filecontent"

    .line 101
    iget-object v3, p0, Lcn/leancloud/upload/QCloudUploader;->fileKey:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, p1}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    const-string p1, "op"

    const-string/jumbo v2, "upload"

    .line 102
    invoke-virtual {v1, p1, v2}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    const-string p1, "sha"

    .line 103
    iget-object v2, p0, Lcn/leancloud/upload/QCloudUploader;->fileSha:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    .line 105
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object p1

    if-eqz p1, :cond_3c

    .line 107
    invoke-virtual {v1, p1}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    .line 110
    :cond_3c
    new-instance p1, Lokhttp3/Request$Builder;

    invoke-direct {p1}, Lokhttp3/Request$Builder;-><init>()V

    .line 111
    iget-object v2, p0, Lcn/leancloud/upload/QCloudUploader;->uploadUrl:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v2, "Authorization"

    .line 112
    iget-object v3, p0, Lcn/leancloud/upload/QCloudUploader;->token:Ljava/lang/String;

    invoke-virtual {p1, v2, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v2, "Content-Type"

    .line 113
    invoke-virtual {p1, v2, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 115
    sget-object v0, Lcn/leancloud/upload/FileUploader;->UPLOAD_HEADERS:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_78

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 116
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v3, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_5c

    .line 119
    :cond_78
    invoke-virtual {v1}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v0

    invoke-virtual {p1, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    .line 121
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    const/4 v0, 0x5

    .line 122
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/upload/QCloudUploader;->executeWithRetry(Lokhttp3/Request;I)Lokhttp3/Response;

    move-result-object p1

    .line 123
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_91

    return-void

    .line 124
    :cond_91
    new-instance v0, Lcn/leancloud/LCException;

    .line 125
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object p1

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->stringFromBytes([B)Ljava/lang/String;

    move-result-object p1

    const/4 v1, -0x1

    invoke-direct {v0, v1, p1}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_a4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_a4} :catch_a4

    :catch_a4
    move-exception p1

    .line 129
    new-instance v0, Lcn/leancloud/LCException;

    const-string v1, "Exception during file upload"

    invoke-direct {v0, v1, p1}, Lcn/leancloud/LCException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public execute()Lcn/leancloud/LCException;
    .registers 19

    move-object/from16 v11, p0

    .line 52
    :try_start_2
    iget-object v0, v11, Lcn/leancloud/upload/QCloudUploader;->avFile:Lcn/leancloud/LCFile;

    invoke-virtual {v0}, Lcn/leancloud/LCFile;->getData()[B

    move-result-object v0

    .line 53
    array-length v1, v0

    const/high16 v2, 0x80000

    div-int/2addr v1, v2

    array-length v3, v0

    rem-int/2addr v3, v2

    const/4 v2, 0x0

    const/4 v4, 0x1

    if-nez v3, :cond_14

    move v3, v2

    goto :goto_15

    :cond_14
    move v3, v4

    :goto_15
    add-int v12, v1, v3

    const/4 v13, 0x0

    if-le v12, v4, :cond_7d

    .line 58
    iget-object v1, v11, Lcn/leancloud/upload/QCloudUploader;->token:Ljava/lang/String;

    iget-object v3, v11, Lcn/leancloud/upload/QCloudUploader;->uploadUrl:Ljava/lang/String;

    invoke-direct {v11, v1, v3, v0}, Lcn/leancloud/upload/QCloudUploader;->uploadControlSlice(Ljava/lang/String;Ljava/lang/String;[B)Lcn/leancloud/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_31

    .line 60
    new-instance v0, Lcn/leancloud/LCException;

    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Exception during file upload"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    return-object v0

    :cond_31
    const-string v3, "access_url"

    .line 62
    invoke-virtual {v1, v3}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    return-object v13

    :cond_3a
    const-string v3, "session"

    .line 65
    invoke-virtual {v1, v3}, Lcn/leancloud/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 67
    new-instance v15, Lcn/leancloud/upload/FileUploader$ProgressCalculator;

    new-instance v1, Lcn/leancloud/upload/QCloudUploader$1;

    invoke-direct {v1, v11}, Lcn/leancloud/upload/QCloudUploader$1;-><init>(Lcn/leancloud/upload/QCloudUploader;)V

    invoke-direct {v15, v12, v1}, Lcn/leancloud/upload/FileUploader$ProgressCalculator;-><init>(ILcn/leancloud/upload/FileUploader$FileUploadProgressCallback;)V

    const-string v1, ""

    move v10, v2

    :goto_4d
    if-ge v10, v12, :cond_71

    if-eqz v1, :cond_71

    .line 77
    new-instance v16, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;

    iget-object v3, v11, Lcn/leancloud/upload/QCloudUploader;->fileKey:Ljava/lang/String;

    iget-object v4, v11, Lcn/leancloud/upload/QCloudUploader;->token:Ljava/lang/String;

    iget-object v5, v11, Lcn/leancloud/upload/QCloudUploader;->uploadUrl:Ljava/lang/String;

    const/16 v17, 0x0

    move-object/from16 v1, v16

    move-object/from16 v2, p0

    move-object v6, v0

    move v7, v10

    move-object v8, v14

    move-object v9, v15

    move v13, v10

    move-object/from16 v10, v17

    invoke-direct/range {v1 .. v10}, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;-><init>(Lcn/leancloud/upload/QCloudUploader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILjava/lang/String;Lcn/leancloud/upload/FileUploader$ProgressCalculator;Ljava/util/concurrent/CountDownLatch;)V

    .line 78
    invoke-virtual/range {v16 .. v16}, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->upload()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v10, v13, 0x1

    const/4 v13, 0x0

    goto :goto_4d

    :cond_71
    move v13, v10

    if-ge v13, v12, :cond_80

    .line 81
    new-instance v0, Lcn/leancloud/LCException;

    const-string v1, "failed to upload slice."

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 84
    :cond_7d
    invoke-direct {v11, v0}, Lcn/leancloud/upload/QCloudUploader;->uploadFile([B)V
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_80} :catch_82

    :cond_80
    const/4 v0, 0x0

    return-object v0

    :catch_82
    move-exception v0

    .line 87
    new-instance v1, Lcn/leancloud/LCException;

    invoke-direct {v1, v0}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    return-object v1
.end method

.method public interruptImmediately()V
    .registers 5

    .line 260
    invoke-super {p0}, Lcn/leancloud/upload/HttpClientUploader;->interruptImmediately()V

    .line 262
    iget-object v0, p0, Lcn/leancloud/upload/QCloudUploader;->tasks:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->length()I

    move-result v0

    if-lez v0, :cond_3b

    .line 263
    iget-object v0, p0, Lcn/leancloud/upload/QCloudUploader;->tasks:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    monitor-enter v0

    const/4 v1, 0x0

    .line 264
    :goto_11
    :try_start_11
    iget-object v2, p0, Lcn/leancloud/upload/QCloudUploader;->tasks:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_36

    .line 265
    iget-object v2, p0, Lcn/leancloud/upload/QCloudUploader;->tasks:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Future;

    if-eqz v2, :cond_33

    .line 266
    invoke-interface {v2}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v3

    if-nez v3, :cond_33

    invoke-interface {v2}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v3

    if-nez v3, :cond_33

    const/4 v3, 0x1

    .line 267
    invoke-interface {v2, v3}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 270
    :cond_36
    monitor-exit v0

    goto :goto_3b

    :catchall_38
    move-exception v1

    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_11 .. :try_end_3a} :catchall_38

    throw v1

    :cond_3b
    :goto_3b
    return-void
.end method

###### Class cn.leancloud.upload.QCloudUploader.AnonymousClass1 (cn.leancloud.upload.QCloudUploader$1)
.class Lcn/leancloud/upload/QCloudUploader$1;
.super Ljava/lang/Object;
.source "QCloudUploader.java"

# interfaces
.implements Lcn/leancloud/upload/FileUploader$FileUploadProgressCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/upload/QCloudUploader;->execute()Lcn/leancloud/LCException;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/upload/QCloudUploader;


# direct methods
.method constructor <init>(Lcn/leancloud/upload/QCloudUploader;)V
    .registers 2

    .line 68
    iput-object p1, p0, Lcn/leancloud/upload/QCloudUploader$1;->this$0:Lcn/leancloud/upload/QCloudUploader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(I)V
    .registers 3

    .line 71
    iget-object v0, p0, Lcn/leancloud/upload/QCloudUploader$1;->this$0:Lcn/leancloud/upload/QCloudUploader;

    invoke-virtual {v0, p1}, Lcn/leancloud/upload/QCloudUploader;->publishProgress(I)V

    return-void
.end method

###### Class cn.leancloud.upload.QCloudUploader.SliceUploadTask (cn.leancloud.upload.QCloudUploader$SliceUploadTask)
.class public Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;
.super Ljava/lang/Object;
.source "QCloudUploader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/upload/QCloudUploader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SliceUploadTask"
.end annotation


# instance fields
.field data:[B

.field key:Ljava/lang/String;

.field latch:Ljava/util/concurrent/CountDownLatch;

.field parent:Lcn/leancloud/upload/QCloudUploader;

.field progress:Lcn/leancloud/upload/FileUploader$ProgressCalculator;

.field session:Ljava/lang/String;

.field sliceOffset:I

.field token:Ljava/lang/String;

.field url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcn/leancloud/upload/QCloudUploader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILjava/lang/String;Lcn/leancloud/upload/FileUploader$ProgressCalculator;Ljava/util/concurrent/CountDownLatch;)V
    .registers 10

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    iput-object p5, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->data:[B

    .line 198
    iput p6, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->sliceOffset:I

    .line 199
    iput-object p8, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->progress:Lcn/leancloud/upload/FileUploader$ProgressCalculator;

    .line 200
    iput-object p7, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->session:Ljava/lang/String;

    .line 201
    iput-object p9, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->latch:Ljava/util/concurrent/CountDownLatch;

    .line 202
    iput-object p3, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->token:Ljava/lang/String;

    .line 203
    iput-object p4, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->url:Ljava/lang/String;

    .line 204
    iput-object p2, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->key:Ljava/lang/String;

    .line 205
    iput-object p1, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->parent:Lcn/leancloud/upload/QCloudUploader;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 209
    invoke-virtual {p0}, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->upload()Ljava/lang/String;

    return-void
.end method

.method public upload()Ljava/lang/String;
    .registers 9

    const-string v0, "multipart/form-data"

    .line 214
    :try_start_2
    new-instance v1, Lokhttp3/MultipartBody$Builder;

    invoke-direct {v1}, Lokhttp3/MultipartBody$Builder;-><init>()V

    const-string v2, "application/octet-stream"

    .line 216
    invoke-static {v2}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v2

    iget-object v3, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->data:[B

    iget v4, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->sliceOffset:I

    const/high16 v5, 0x80000

    mul-int v6, v4, v5

    array-length v7, v3

    .line 218
    invoke-static {v4, v7}, Lcn/leancloud/upload/QCloudUploader;->access$000(II)I

    move-result v4

    .line 216
    invoke-static {v2, v3, v6, v4}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[BII)Lokhttp3/RequestBody;

    move-result-object v2

    const-string v3, "filecontent"

    .line 219
    iget-object v4, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->key:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v2}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    const-string v2, "op"

    const-string/jumbo v3, "upload_slice"

    .line 220
    invoke-virtual {v1, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    const-string v2, "offset"

    .line 221
    iget v3, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->sliceOffset:I

    mul-int/2addr v3, v5

    .line 222
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 221
    invoke-virtual {v1, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    const-string v2, "session"

    .line 223
    iget-object v3, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->session:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    .line 225
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v2

    if-eqz v2, :cond_49

    .line 227
    invoke-virtual {v1, v2}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    .line 230
    :cond_49
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 231
    iget-object v3, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v3, "Authorization"

    .line 232
    iget-object v4, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->token:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    const-string v3, "Content-Type"

    .line 233
    invoke-virtual {v2, v3, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 234
    invoke-virtual {v1}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v0

    invoke-virtual {v2, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    .line 235
    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 236
    iget-object v1, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->parent:Lcn/leancloud/upload/QCloudUploader;

    const/4 v2, 0x5

    invoke-virtual {v1, v0, v2}, Lcn/leancloud/upload/QCloudUploader;->executeWithRetry(Lokhttp3/Request;I)Lokhttp3/Response;

    move-result-object v0

    if-eqz v0, :cond_aa

    .line 237
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    if-eqz v1, :cond_aa

    .line 238
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v0

    .line 239
    iget-object v1, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->progress:Lcn/leancloud/upload/FileUploader$ProgressCalculator;

    if-eqz v1, :cond_8c

    .line 240
    iget v2, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->sliceOffset:I

    const/16 v3, 0x64

    invoke-virtual {v1, v2, v3}, Lcn/leancloud/upload/FileUploader$ProgressCalculator;->publishProgress(II)V

    :cond_8c
    if-eqz v0, :cond_aa

    .line 243
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->stringFromBytes([B)Ljava/lang/String;

    move-result-object v0
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_92} :catch_93

    return-object v0

    .line 247
    :catch_93
    iget-object v0, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->latch:Ljava/util/concurrent/CountDownLatch;

    if-eqz v0, :cond_aa

    .line 248
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    :goto_9b
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_aa

    .line 250
    iget-object v2, p0, Lcn/leancloud/upload/QCloudUploader$SliceUploadTask;->latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    goto :goto_9b

    :cond_aa
    const/4 v0, 0x0

    return-object v0
.end method
