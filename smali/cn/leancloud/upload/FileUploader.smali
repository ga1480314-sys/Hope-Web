###### Class cn.leancloud.upload.FileUploader (cn.leancloud.upload.FileUploader)
.class public Lcn/leancloud/upload/FileUploader;
.super Lcn/leancloud/upload/HttpClientUploader;
.source "FileUploader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/upload/FileUploader$FileUploadProgressCallback;,
        Lcn/leancloud/upload/FileUploader$ProgressCalculator;
    }
.end annotation


# static fields
.field static UPLOAD_HEADERS:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final gProgressComplete:I = 0x64

.field static final gProgressGotToken:I = 0xa

.field static final gProgressUploadedFile:I = 0x5a

.field static final gProviderQCloud:Ljava/lang/String; = "qcloud"

.field static final gProviderS3:Ljava/lang/String; = "s3"

.field private static logger:Lcn/leancloud/LCLogger;


# instance fields
.field private bucket:Ljava/lang/String;

.field private provider:Ljava/lang/String;

.field private token:Ljava/lang/String;

.field private uploadUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    const-class v0, Lcn/leancloud/upload/FileUploader;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/upload/FileUploader;->logger:Lcn/leancloud/LCLogger;

    .line 111
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/leancloud/upload/FileUploader;->UPLOAD_HEADERS:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCFile;Lcn/leancloud/upload/FileUploadToken;Lcn/leancloud/callback/ProgressCallback;)V
    .registers 4

    .line 28
    invoke-direct {p0, p1, p3}, Lcn/leancloud/upload/HttpClientUploader;-><init>(Lcn/leancloud/LCFile;Lcn/leancloud/callback/ProgressCallback;)V

    .line 29
    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getToken()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/upload/FileUploader;->token:Ljava/lang/String;

    .line 30
    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getBucket()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/upload/FileUploader;->bucket:Ljava/lang/String;

    .line 31
    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getUploadUrl()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/upload/FileUploader;->uploadUrl:Ljava/lang/String;

    .line 32
    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getProvider()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/upload/FileUploader;->provider:Ljava/lang/String;

    return-void
.end method

.method private completeFileUpload(Z)V
    .registers 5

    .line 69
    iget-object v0, p0, Lcn/leancloud/upload/FileUploader;->token:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_25

    const/4 v0, 0x0

    .line 71
    :try_start_9
    invoke-static {v0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object v1

    const-string v2, "result"

    .line 72
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lcn/leancloud/json/JSONObject;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "token"

    .line 73
    iget-object v2, p0, Lcn/leancloud/upload/FileUploader;->token:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lcn/leancloud/json/JSONObject;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcn/leancloud/core/StorageClient;->fileCallback(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_25} :catch_25

    :catch_25
    :cond_25
    return-void
.end method

.method private getUploaderImplementation()Lcn/leancloud/upload/Uploader;
    .registers 6

    .line 54
    iget-object v0, p0, Lcn/leancloud/upload/FileUploader;->provider:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_44

    const-string v0, "qcloud"

    .line 55
    iget-object v1, p0, Lcn/leancloud/upload/FileUploader;->provider:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 56
    new-instance v0, Lcn/leancloud/upload/QCloudUploader;

    iget-object v1, p0, Lcn/leancloud/upload/FileUploader;->avFile:Lcn/leancloud/LCFile;

    iget-object v2, p0, Lcn/leancloud/upload/FileUploader;->token:Ljava/lang/String;

    iget-object v3, p0, Lcn/leancloud/upload/FileUploader;->uploadUrl:Ljava/lang/String;

    iget-object v4, p0, Lcn/leancloud/upload/FileUploader;->progressCallback:Lcn/leancloud/callback/ProgressCallback;

    invoke-direct {v0, v1, v2, v3, v4}, Lcn/leancloud/upload/QCloudUploader;-><init>(Lcn/leancloud/LCFile;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/callback/ProgressCallback;)V

    return-object v0

    :cond_20
    const-string v0, "s3"

    .line 57
    iget-object v1, p0, Lcn/leancloud/upload/FileUploader;->provider:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 58
    new-instance v0, Lcn/leancloud/upload/S3Uploader;

    iget-object v1, p0, Lcn/leancloud/upload/FileUploader;->avFile:Lcn/leancloud/LCFile;

    iget-object v2, p0, Lcn/leancloud/upload/FileUploader;->uploadUrl:Ljava/lang/String;

    iget-object v3, p0, Lcn/leancloud/upload/FileUploader;->progressCallback:Lcn/leancloud/callback/ProgressCallback;

    invoke-direct {v0, v1, v2, v3}, Lcn/leancloud/upload/S3Uploader;-><init>(Lcn/leancloud/LCFile;Ljava/lang/String;Lcn/leancloud/callback/ProgressCallback;)V

    return-object v0

    .line 60
    :cond_36
    new-instance v0, Lcn/leancloud/upload/QiniuSlicingUploader;

    iget-object v1, p0, Lcn/leancloud/upload/FileUploader;->avFile:Lcn/leancloud/LCFile;

    iget-object v2, p0, Lcn/leancloud/upload/FileUploader;->token:Ljava/lang/String;

    iget-object v3, p0, Lcn/leancloud/upload/FileUploader;->uploadUrl:Ljava/lang/String;

    iget-object v4, p0, Lcn/leancloud/upload/FileUploader;->progressCallback:Lcn/leancloud/callback/ProgressCallback;

    invoke-direct {v0, v1, v2, v3, v4}, Lcn/leancloud/upload/QiniuSlicingUploader;-><init>(Lcn/leancloud/LCFile;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/callback/ProgressCallback;)V

    return-object v0

    .line 63
    :cond_44
    sget-object v0, Lcn/leancloud/upload/FileUploader;->logger:Lcn/leancloud/LCLogger;

    const-string v1, "provider doesnot exist, cannot upload any file."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static setUploadHeader(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 105
    sget-object v0, Lcn/leancloud/upload/FileUploader;->UPLOAD_HEADERS:Ljava/util/HashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public execute()Lcn/leancloud/LCException;
    .registers 4

    const/16 v0, 0xa

    .line 36
    invoke-virtual {p0, v0}, Lcn/leancloud/upload/FileUploader;->publishProgress(I)V

    .line 37
    invoke-direct {p0}, Lcn/leancloud/upload/FileUploader;->getUploaderImplementation()Lcn/leancloud/upload/Uploader;

    move-result-object v0

    if-nez v0, :cond_18

    .line 39
    new-instance v0, Lcn/leancloud/LCException;

    new-instance v1, Ljava/lang/Throwable;

    const-string v2, "Uploader can not be instantiated."

    invoke-direct {v1, v2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    return-object v0

    .line 42
    :cond_18
    invoke-interface {v0}, Lcn/leancloud/upload/Uploader;->execute()Lcn/leancloud/LCException;

    move-result-object v0

    if-nez v0, :cond_29

    const/16 v0, 0x64

    .line 44
    invoke-virtual {p0, v0}, Lcn/leancloud/upload/FileUploader;->publishProgress(I)V

    const/4 v0, 0x1

    .line 45
    invoke-direct {p0, v0}, Lcn/leancloud/upload/FileUploader;->completeFileUpload(Z)V

    const/4 v0, 0x0

    return-object v0

    :cond_29
    const/4 v1, 0x0

    .line 48
    invoke-direct {p0, v1}, Lcn/leancloud/upload/FileUploader;->completeFileUpload(Z)V

    return-object v0
.end method

###### Class cn.leancloud.upload.FileUploader.FileUploadProgressCallback (cn.leancloud.upload.FileUploader$FileUploadProgressCallback)
.class public interface abstract Lcn/leancloud/upload/FileUploader$FileUploadProgressCallback;
.super Ljava/lang/Object;
.source "FileUploader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/upload/FileUploader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "FileUploadProgressCallback"
.end annotation


# virtual methods
.method public abstract onProgress(I)V
.end method

###### Class cn.leancloud.upload.FileUploader.ProgressCalculator (cn.leancloud.upload.FileUploader$ProgressCalculator)
.class public Lcn/leancloud/upload/FileUploader$ProgressCalculator;
.super Ljava/lang/Object;
.source "FileUploader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/upload/FileUploader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ProgressCalculator"
.end annotation


# instance fields
.field blockProgress:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field callback:Lcn/leancloud/upload/FileUploader$FileUploadProgressCallback;

.field fileBlockCount:I


# direct methods
.method public constructor <init>(ILcn/leancloud/upload/FileUploader$FileUploadProgressCallback;)V
    .registers 4

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/upload/FileUploader$ProgressCalculator;->blockProgress:Ljava/util/Map;

    .line 87
    iput-object p2, p0, Lcn/leancloud/upload/FileUploader$ProgressCalculator;->callback:Lcn/leancloud/upload/FileUploader$FileUploadProgressCallback;

    .line 88
    iput p1, p0, Lcn/leancloud/upload/FileUploader$ProgressCalculator;->fileBlockCount:I

    return-void
.end method


# virtual methods
.method public declared-synchronized publishProgress(II)V
    .registers 4

    monitor-enter p0

    .line 92
    :try_start_1
    iget-object v0, p0, Lcn/leancloud/upload/FileUploader$ProgressCalculator;->blockProgress:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    iget-object p1, p0, Lcn/leancloud/upload/FileUploader$ProgressCalculator;->callback:Lcn/leancloud/upload/FileUploader$FileUploadProgressCallback;

    if-eqz p1, :cond_43

    .line 95
    iget-object p1, p0, Lcn/leancloud/upload/FileUploader$ProgressCalculator;->blockProgress:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 96
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/2addr p2, v0

    goto :goto_1d

    .line 98
    :cond_35
    iget-object p1, p0, Lcn/leancloud/upload/FileUploader$ProgressCalculator;->callback:Lcn/leancloud/upload/FileUploader$FileUploadProgressCallback;

    mul-int/lit8 p2, p2, 0x50

    iget v0, p0, Lcn/leancloud/upload/FileUploader$ProgressCalculator;->fileBlockCount:I

    mul-int/lit8 v0, v0, 0x64

    div-int/2addr p2, v0

    add-int/lit8 p2, p2, 0xa

    invoke-interface {p1, p2}, Lcn/leancloud/upload/FileUploader$FileUploadProgressCallback;->onProgress(I)V
    :try_end_43
    .catchall {:try_start_1 .. :try_end_43} :catchall_45

    .line 101
    :cond_43
    monitor-exit p0

    return-void

    :catchall_45
    move-exception p1

    monitor-exit p0

    throw p1
.end method
