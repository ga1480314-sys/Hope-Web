###### Class cn.leancloud.LCFile (cn.leancloud.LCFile)
.class public final Lcn/leancloud/LCFile;
.super Lcn/leancloud/LCObject;
.source "LCFile.java"


# annotations
.annotation runtime Lcn/leancloud/annotation/LCClassName;
    value = "_File"
.end annotation


# static fields
.field public static final CLASS_NAME:Ljava/lang/String; = "_File"

.field private static final FILE_LENGTH_KEY:Ljava/lang/String; = "size"

.field private static final FILE_NAME_KEY:Ljava/lang/String; = "_name"

.field private static final FILE_PATH_PREFIX_KEY:Ljava/lang/String; = "prefix"

.field private static final FILE_SOURCE_EXTERNAL:Ljava/lang/String; = "external"

.field private static final FILE_SOURCE_KEY:Ljava/lang/String; = "__source"

.field private static final FILE_SUM_KEY:Ljava/lang/String; = "_checksum"

.field private static final KEY_BUCKET:Ljava/lang/String; = "bucket"

.field private static final KEY_FILE_KEY:Ljava/lang/String; = "key"

.field private static final KEY_FILE_NAME:Ljava/lang/String; = "name"

.field private static final KEY_METADATA:Ljava/lang/String; = "metaData"

.field private static final KEY_MIME_TYPE:Ljava/lang/String; = "mime_type"

.field private static final KEY_PROVIDER:Ljava/lang/String; = "provider"

.field private static final KEY_URL:Ljava/lang/String; = "url"

.field private static final THUMBNAIL_FMT:Ljava/lang/String; = "?imageView/%d/w/%d/h/%d/q/%d/format/%s"


# instance fields
.field private transient cachePath:Ljava/lang/String;

.field private transient localPath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    const-string v0, "_File"

    .line 66
    invoke-direct {p0, v0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    const-string v0, ""

    .line 58
    iput-object v0, p0, Lcn/leancloud/LCFile;->localPath:Ljava/lang/String;

    .line 60
    iput-object v0, p0, Lcn/leancloud/LCFile;->cachePath:Ljava/lang/String;

    .line 67
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultACL()Lcn/leancloud/LCACL;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 68
    new-instance v0, Lcn/leancloud/LCACL;

    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultACL()Lcn/leancloud/LCACL;

    move-result-object v1

    invoke-direct {v0, v1}, Lcn/leancloud/LCACL;-><init>(Lcn/leancloud/LCACL;)V

    iput-object v0, p0, Lcn/leancloud/LCFile;->acl:Lcn/leancloud/LCACL;

    :cond_1c
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/io/File;)V
    .registers 4

    .line 98
    invoke-direct {p0}, Lcn/leancloud/LCFile;-><init>()V

    if-eqz p2, :cond_43

    .line 99
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_43

    const-string v0, "name"

    .line 103
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "_name"

    .line 104
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->addMetaData(Ljava/lang/String;Ljava/lang/Object;)V

    .line 105
    invoke-static {p2}, Lcn/leancloud/codec/MDFive;->computeFileMD5(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 106
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCFile;->localPath:Ljava/lang/String;

    const-string v0, "_checksum"

    .line 107
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->addMetaData(Ljava/lang/String;Ljava/lang/Object;)V

    .line 108
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "size"

    invoke-virtual {p0, p2, p1}, Lcn/leancloud/LCFile;->addMetaData(Ljava/lang/String;Ljava/lang/Object;)V

    .line 109
    iget-object p1, p0, Lcn/leancloud/LCFile;->localPath:Ljava/lang/String;

    invoke-static {p1}, Lcn/leancloud/utils/FileUtil;->getMimeTypeFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "mime_type"

    invoke-virtual {p0, p2, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 100
    :cond_43
    sget-object p1, Lcn/leancloud/LCFile;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "local file is illegal"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 101
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "local file is illegal."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 118
    invoke-direct {p0, p1, p2, v0}, Lcn/leancloud/LCFile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 128
    invoke-direct {p0, p1, p2, p3, v0}, Lcn/leancloud/LCFile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 132
    invoke-direct {p0}, Lcn/leancloud/LCFile;-><init>()V

    const-string v0, "name"

    .line 133
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "_name"

    .line 134
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->addMetaData(Ljava/lang/String;Ljava/lang/Object;)V

    const-string/jumbo p1, "url"

    .line 135
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    .line 136
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    if-eqz p3, :cond_1d

    .line 138
    invoke-static {p1, p3}, Lcn/leancloud/utils/LCUtils;->putAllWithNullFilter(Ljava/util/Map;Ljava/util/Map;)V

    :cond_1d
    if-eqz p4, :cond_26

    const-string p3, "__source"

    const-string p4, "external"

    .line 141
    invoke-interface {p1, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_26
    const-string p3, "metaData"

    .line 143
    invoke-virtual {p0, p3, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "mime_type"

    .line 144
    invoke-static {p2}, Lcn/leancloud/utils/FileUtil;->getMimeTypeFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[B)V
    .registers 5

    .line 78
    invoke-direct {p0}, Lcn/leancloud/LCFile;-><init>()V

    if-eqz p2, :cond_36

    const-string v0, "name"

    .line 83
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "_name"

    .line 84
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->addMetaData(Ljava/lang/String;Ljava/lang/Object;)V

    .line 85
    invoke-static {p2}, Lcn/leancloud/codec/MDFive;->computeMD5([B)Ljava/lang/String;

    move-result-object v0

    .line 86
    invoke-static {}, Lcn/leancloud/cache/FileCache;->getIntance()Lcn/leancloud/cache/FileCache;

    move-result-object v1

    invoke-virtual {v1, v0, p2}, Lcn/leancloud/cache/FileCache;->saveData(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcn/leancloud/LCFile;->localPath:Ljava/lang/String;

    const-string v1, "_checksum"

    .line 87
    invoke-virtual {p0, v1, v0}, Lcn/leancloud/LCFile;->addMetaData(Ljava/lang/String;Ljava/lang/Object;)V

    .line 88
    array-length p2, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "size"

    invoke-virtual {p0, v0, p2}, Lcn/leancloud/LCFile;->addMetaData(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p2, "mime_type"

    .line 89
    invoke-static {p1}, Lcn/leancloud/utils/FileUtil;->getMimeTypeFromFilename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 80
    :cond_36
    sget-object p1, Lcn/leancloud/LCFile;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "data is illegal(null)"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 81
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcn/leancloud/LCFile;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    .line 34
    invoke-direct {p0, p1, p2}, Lcn/leancloud/LCFile;->internalPutDirectly(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private directlyCreate(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFile;",
            ">;"
        }
    .end annotation

    .line 521
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    iget-object v2, p0, Lcn/leancloud/LCFile;->className:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/core/StorageClient;->createObject(Lcn/leancloud/LCUser;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/LCFile$2;

    invoke-direct {v0, p0, p2}, Lcn/leancloud/LCFile$2;-><init>(Lcn/leancloud/LCFile;Lcn/leancloud/json/JSONObject;)V

    .line 523
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method private internalPutDirectly(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 160
    iget-object v0, p0, Lcn/leancloud/LCFile;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private isSavingExternalFile()Z
    .registers 2

    .line 534
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method private saveWithProgressCallback(Lcn/leancloud/LCUser;ZLcn/leancloud/callback/ProgressCallback;)Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Z",
            "Lcn/leancloud/callback/ProgressCallback;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFile;",
            ">;"
        }
    .end annotation

    .line 539
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->generateChangedParam()Lcn/leancloud/json/JSONObject;

    move-result-object p2

    .line 543
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 544
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 545
    invoke-direct {p0, p1, p2}, Lcn/leancloud/LCFile;->directlyCreate(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 547
    :cond_1d
    sget-object v0, Lcn/leancloud/LCFile;->logger:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createToken params: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcn/leancloud/json/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 548
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    .line 549
    invoke-virtual {v0, p1, p2}, Lcn/leancloud/core/StorageClient;->newUploadToken(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p2

    new-instance v1, Lcn/leancloud/LCFile$3;

    invoke-direct {v1, p0, p3, p1}, Lcn/leancloud/LCFile$3;-><init>(Lcn/leancloud/LCFile;Lcn/leancloud/callback/ProgressCallback;Lcn/leancloud/LCUser;)V

    .line 550
    invoke-virtual {p2, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 582
    invoke-virtual {v0, p1}, Lcn/leancloud/core/StorageClient;->wrapObservable(Lio/reactivex/Observable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 585
    :cond_55
    sget-object p1, Lcn/leancloud/LCFile;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "file has been upload to cloud, ignore update request."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 586
    invoke-static {p0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public static setUploadHeader(Ljava/lang/String;Ljava/lang/String;)V
    .registers 2

    .line 55
    invoke-static {p0, p1}, Lcn/leancloud/upload/FileUploader;->setUploadHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static withAbsoluteLocalPath(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCFile;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 771
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcn/leancloud/LCFile;->withFile(Ljava/lang/String;Ljava/io/File;)Lcn/leancloud/LCFile;

    move-result-object p0

    return-object p0
.end method

.method public static withFile(Ljava/lang/String;Ljava/io/File;)Lcn/leancloud/LCFile;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    if-eqz p1, :cond_33

    .line 785
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 788
    new-instance v0, Lcn/leancloud/LCFile;

    invoke-direct {v0, p0, p1}, Lcn/leancloud/LCFile;-><init>(Ljava/lang/String;Ljava/io/File;)V

    .line 789
    invoke-static {}, Lcn/leancloud/LCUser;->getCurrentUser()Lcn/leancloud/LCUser;

    move-result-object p0

    if-eqz p0, :cond_2c

    .line 790
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2c

    const-string p1, "owner"

    .line 791
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcn/leancloud/LCFile;->addMetaData(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2c
    return-object v0

    .line 786
    :cond_2d
    new-instance p0, Ljava/io/FileNotFoundException;

    invoke-direct {p0}, Ljava/io/FileNotFoundException;-><init>()V

    throw p0

    .line 783
    :cond_33
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "null file object."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static withObjectIdInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFile;",
            ">;"
        }
    .end annotation

    .line 169
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Lcn/leancloud/core/StorageClient;->fetchFile(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addMetaData(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 243
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getMetaData()Ljava/util/Map;

    move-result-object v0

    .line 244
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public clearMetaData()V
    .registers 2

    .line 269
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getMetaData()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearPathPrefix()V
    .registers 3

    const-string v0, "__source"

    .line 209
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->getMetaData(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "external"

    .line 210
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    :cond_f
    const-string v0, "prefix"

    .line 213
    invoke-super {p0, v0}, Lcn/leancloud/LCObject;->remove(Ljava/lang/String;)V

    .line 214
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getMetaData()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    .line 150
    invoke-super {p0, p1}, Lcn/leancloud/LCObject;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 368
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "cannot invoke get method in AVFile"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getBucket()Ljava/lang/String;
    .registers 2

    const-string v0, "bucket"

    .line 330
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->internalGet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getData()[B
    .registers 4

    .line 671
    iget-object v0, p0, Lcn/leancloud/LCFile;->localPath:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 672
    iget-object v0, p0, Lcn/leancloud/LCFile;->localPath:Ljava/lang/String;

    goto :goto_49

    .line 673
    :cond_b
    iget-object v0, p0, Lcn/leancloud/LCFile;->cachePath:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 674
    iget-object v0, p0, Lcn/leancloud/LCFile;->cachePath:Ljava/lang/String;

    goto :goto_49

    .line 675
    :cond_16
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_47

    .line 676
    invoke-static {}, Lcn/leancloud/cache/FileCache;->getIntance()Lcn/leancloud/cache/FileCache;

    move-result-object v0

    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/cache/FileCache;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 677
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_40

    .line 678
    :cond_34
    new-instance v1, Lcn/leancloud/upload/FileDownloader;

    invoke-direct {v1}, Lcn/leancloud/upload/FileDownloader;-><init>()V

    .line 679
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcn/leancloud/upload/FileDownloader;->execute(Ljava/lang/String;Ljava/io/File;)Lcn/leancloud/LCException;

    :cond_40
    if-eqz v0, :cond_47

    .line 682
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_49

    :cond_47
    const-string v0, ""

    .line 685
    :goto_49
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5d

    .line 686
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcn/leancloud/cache/PersistenceUtil;->readContentBytesFromFile(Ljava/io/File;)[B

    move-result-object v0

    return-object v0

    :cond_5d
    const/4 v0, 0x0

    new-array v0, v0, [B

    return-object v0
.end method

.method public getDataInBackground()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "[B>;"
        }
    .end annotation

    .line 696
    new-instance v0, Lcn/leancloud/LCFile$4;

    invoke-direct {v0, p0}, Lcn/leancloud/LCFile$4;-><init>(Lcn/leancloud/LCFile;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 702
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isAsynchronized()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 703
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 705
    :cond_17
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultScheduler()Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    move-result-object v1

    if-eqz v1, :cond_25

    .line 707
    invoke-interface {v1}, Lcn/leancloud/core/AppConfiguration$SchedulerCreator;->create()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    :cond_25
    return-object v0
.end method

.method public getDataStream()Ljava/io/InputStream;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 719
    iget-object v0, p0, Lcn/leancloud/LCFile;->localPath:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 720
    iget-object v0, p0, Lcn/leancloud/LCFile;->localPath:Ljava/lang/String;

    goto :goto_53

    .line 721
    :cond_b
    iget-object v0, p0, Lcn/leancloud/LCFile;->cachePath:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 722
    iget-object v0, p0, Lcn/leancloud/LCFile;->cachePath:Ljava/lang/String;

    goto :goto_53

    .line 723
    :cond_16
    invoke-static {}, Lcn/leancloud/cache/FileCache;->getIntance()Lcn/leancloud/cache/FileCache;

    move-result-object v0

    invoke-virtual {v0}, Lcn/leancloud/cache/FileCache;->isDisableLocalCache()Z

    move-result v0

    if-nez v0, :cond_51

    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_51

    .line 724
    invoke-static {}, Lcn/leancloud/cache/FileCache;->getIntance()Lcn/leancloud/cache/FileCache;

    move-result-object v0

    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/cache/FileCache;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3e

    .line 725
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_4a

    .line 726
    :cond_3e
    new-instance v1, Lcn/leancloud/upload/FileDownloader;

    invoke-direct {v1}, Lcn/leancloud/upload/FileDownloader;-><init>()V

    .line 727
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcn/leancloud/upload/FileDownloader;->execute(Ljava/lang/String;Ljava/io/File;)Lcn/leancloud/LCException;

    :cond_4a
    if-eqz v0, :cond_51

    .line 730
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_53

    :cond_51
    const-string v0, ""

    .line 733
    :goto_53
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7b

    .line 734
    sget-object v1, Lcn/leancloud/LCFile;->logger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dest file path="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 735
    invoke-static {}, Lcn/leancloud/cache/FileCache;->getIntance()Lcn/leancloud/cache/FileCache;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcn/leancloud/cache/FileCache;->getInputStreamFromFile(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    .line 737
    :cond_7b
    sget-object v0, Lcn/leancloud/LCFile;->logger:Lcn/leancloud/LCLogger;

    const-string v1, "failed to get dataStream."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getDataStreamInBackground()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 746
    new-instance v0, Lcn/leancloud/LCFile$5;

    invoke-direct {v0, p0}, Lcn/leancloud/LCFile$5;-><init>(Lcn/leancloud/LCFile;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 752
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isAsynchronized()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 753
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 755
    :cond_17
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultScheduler()Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    move-result-object v1

    if-eqz v1, :cond_25

    .line 757
    invoke-interface {v1}, Lcn/leancloud/core/AppConfiguration$SchedulerCreator;->create()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    :cond_25
    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 2

    const-string v0, "key"

    .line 305
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->internalGet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getMetaData(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 253
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getMetaData()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getMetaData()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const-string v0, "metaData"

    .line 221
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->internalGet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-nez v1, :cond_12

    .line 223
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 224
    invoke-virtual {p0, v0, v1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_12
    return-object v1
.end method

.method public getMimeType()Ljava/lang/String;
    .registers 2

    const-string v0, "mime_type"

    .line 289
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->internalGet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "name"

    .line 177
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->internalGet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getProvider()Ljava/lang/String;
    .registers 2

    const-string v0, "provider"

    .line 346
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->internalGet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getSize()I
    .registers 2

    const-string v0, "size"

    .line 277
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->getMetaData(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    if-eqz v0, :cond_f

    .line 279
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0

    :cond_f
    const/4 v0, -0x1

    return v0
.end method

.method public getThumbnailUrl(ZII)Ljava/lang/String;
    .registers 10

    const/16 v4, 0x64

    const-string v5, "png"

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    .line 412
    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/LCFile;->getThumbnailUrl(ZIIILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getThumbnailUrl(ZIIILjava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 425
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getRegion()Lcn/leancloud/core/LeanCloud$REGION;

    move-result-object v0

    sget-object v1, Lcn/leancloud/core/LeanCloud$REGION;->NorthAmerica:Lcn/leancloud/core/LeanCloud$REGION;

    if-eq v0, v1, :cond_7d

    if-ltz p2, :cond_70

    if-ltz p3, :cond_70

    const/4 v0, 0x1

    if-lt p4, v0, :cond_63

    const/16 v1, 0x64

    if-gt p4, v1, :cond_63

    if-eqz p5, :cond_1f

    .line 437
    invoke-virtual {p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    :cond_1f
    const-string p5, "png"

    :cond_21
    const/4 v1, 0x2

    if-eqz p1, :cond_26

    move p1, v1

    goto :goto_27

    :cond_26
    move p1, v0

    .line 441
    :goto_27
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v1

    const/4 p1, 0x3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v3, p1

    const/4 p1, 0x4

    aput-object p5, v3, p1

    const-string p1, "?imageView/%d/w/%d/h/%d/q/%d/format/%s"

    invoke-static {p1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 434
    :cond_63
    sget-object p1, Lcn/leancloud/LCFile;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "Invalid quality,valid range is 0-100."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 435
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 430
    :cond_70
    sget-object p1, Lcn/leancloud/LCFile;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "Invalid width or height."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 431
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 426
    :cond_7d
    sget-object p1, Lcn/leancloud/LCFile;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "We only support this method for qiniu storage."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 427
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getUrl()Ljava/lang/String;
    .registers 2

    const-string/jumbo v0, "url"

    .line 338
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->internalGet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 156
    invoke-super {p0}, Lcn/leancloud/LCObject;->hashCode()I

    move-result v0

    return v0
.end method

.method public increment(Ljava/lang/String;)V
    .registers 3

    .line 388
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "cannot invoke increment method in AVFile"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public increment(Ljava/lang/String;Ljava/lang/Number;)V
    .registers 3

    .line 399
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "cannot invoke increment(Number) method in AVFile"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    .line 357
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "cannot invoke put method in AVFile"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public remove(Ljava/lang/String;)V
    .registers 3

    .line 378
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "cannot invoke remove method in AVFile"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public removeMetaData(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 262
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getMetaData()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public save()V
    .registers 2

    .line 604
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->saveInBackground()Lio/reactivex/Observable;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-void
.end method

.method public save(Lcn/leancloud/LCUser;)V
    .registers 3

    const/4 v0, 0x0

    .line 613
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/LCFile;->saveInBackground(Lcn/leancloud/LCUser;Z)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-void
.end method

.method public saveEventually()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 633
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->saveEventually(Lcn/leancloud/LCUser;)V

    return-void
.end method

.method public saveEventually(Lcn/leancloud/LCUser;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    .line 645
    invoke-direct {p0}, Lcn/leancloud/LCFile;->isSavingExternalFile()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 646
    invoke-super {p0, p1}, Lcn/leancloud/LCObject;->saveEventually(Lcn/leancloud/LCUser;)V

    return-void

    .line 648
    :cond_a
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "AVFile#saveEventually is not allowed, please save the binary data to temp store and try to save in future."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public saveInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFile;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 596
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->saveInBackground(Z)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public saveInBackground(Lcn/leancloud/LCUser;Z)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Z)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFile;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 661
    invoke-direct {p0, p1, p2, v0}, Lcn/leancloud/LCFile;->saveWithProgressCallback(Lcn/leancloud/LCUser;ZLcn/leancloud/callback/ProgressCallback;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public saveInBackground(Z)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFile;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 622
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->saveInBackground(Lcn/leancloud/LCUser;Z)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized saveInBackground(Lcn/leancloud/LCUser;ZLcn/leancloud/callback/ProgressCallback;)V
    .registers 4

    monitor-enter p0

    .line 485
    :try_start_1
    invoke-direct {p0, p1, p2, p3}, Lcn/leancloud/LCFile;->saveWithProgressCallback(Lcn/leancloud/LCUser;ZLcn/leancloud/callback/ProgressCallback;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCFile$1;

    invoke-direct {p2, p0, p3}, Lcn/leancloud/LCFile$1;-><init>(Lcn/leancloud/LCFile;Lcn/leancloud/callback/ProgressCallback;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    .line 510
    monitor-exit p0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public saveInBackground(Lcn/leancloud/callback/ProgressCallback;)V
    .registers 3

    const/4 v0, 0x0

    .line 517
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->saveInBackground(ZLcn/leancloud/callback/ProgressCallback;)V

    return-void
.end method

.method public declared-synchronized saveInBackground(ZLcn/leancloud/callback/ProgressCallback;)V
    .registers 4

    monitor-enter p0

    const/4 v0, 0x0

    .line 472
    :try_start_2
    invoke-virtual {p0, v0, p1, p2}, Lcn/leancloud/LCFile;->saveInBackground(Lcn/leancloud/LCUser;ZLcn/leancloud/callback/ProgressCallback;)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_7

    .line 473
    monitor-exit p0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method setKey(Ljava/lang/String;)V
    .registers 3

    const-string v0, "key"

    .line 322
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setMetaData(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "metaData"

    .line 234
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setMimeType(Ljava/lang/String;)V
    .registers 3

    const-string v0, "mime_type"

    .line 297
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 3

    const-string v0, "name"

    .line 185
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setPathPrefix(Ljava/lang/String;)V
    .registers 4

    const-string v0, "__source"

    .line 193
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFile;->getMetaData(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "external"

    .line 194
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    .line 197
    :cond_f
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 198
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->clearPathPrefix()V

    goto :goto_21

    :cond_19
    const-string v0, "prefix"

    .line 200
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    .line 201
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFile;->addMetaData(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_21
    return-void
.end method

.method public toMap()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 449
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__type"

    const-string v2, "_File"

    .line 450
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "metaData"

    .line 451
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getMetaData()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_29

    const-string/jumbo v1, "url"

    .line 454
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    :cond_29
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3c

    const-string v1, "objectId"

    .line 458
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3c
    const-string v1, "id"

    .line 461
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

###### Class cn.leancloud.LCFile.AnonymousClass1 (cn.leancloud.LCFile$1)
.class Lcn/leancloud/LCFile$1;
.super Ljava/lang/Object;
.source "LCFile.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCFile;->saveInBackground(Lcn/leancloud/LCUser;ZLcn/leancloud/callback/ProgressCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Lcn/leancloud/LCFile;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCFile;

.field final synthetic val$progressCallback:Lcn/leancloud/callback/ProgressCallback;


# direct methods
.method constructor <init>(Lcn/leancloud/LCFile;Lcn/leancloud/callback/ProgressCallback;)V
    .registers 3

    .line 485
    iput-object p1, p0, Lcn/leancloud/LCFile$1;->this$0:Lcn/leancloud/LCFile;

    iput-object p2, p0, Lcn/leancloud/LCFile$1;->val$progressCallback:Lcn/leancloud/callback/ProgressCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 1

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 5

    .line 500
    iget-object v0, p0, Lcn/leancloud/LCFile$1;->val$progressCallback:Lcn/leancloud/callback/ProgressCallback;

    if-eqz v0, :cond_12

    const/16 v1, 0x5a

    .line 501
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcn/leancloud/LCException;

    invoke-direct {v2, p1}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1, v2}, Lcn/leancloud/callback/ProgressCallback;->internalDone(Ljava/lang/Object;Lcn/leancloud/LCException;)V

    :cond_12
    return-void
.end method

.method public onNext(Lcn/leancloud/LCFile;)V
    .registers 4

    .line 493
    iget-object p1, p0, Lcn/leancloud/LCFile$1;->val$progressCallback:Lcn/leancloud/callback/ProgressCallback;

    if-eqz p1, :cond_e

    const/16 v0, 0x64

    .line 494
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcn/leancloud/callback/ProgressCallback;->internalDone(Ljava/lang/Object;Lcn/leancloud/LCException;)V

    :cond_e
    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 485
    check-cast p1, Lcn/leancloud/LCFile;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCFile$1;->onNext(Lcn/leancloud/LCFile;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 2

    return-void
.end method

###### Class cn.leancloud.LCFile.AnonymousClass2 (cn.leancloud.LCFile$2)
.class Lcn/leancloud/LCFile$2;
.super Ljava/lang/Object;
.source "LCFile.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCFile;->directlyCreate(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "Lcn/leancloud/LCFile;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCFile;

.field final synthetic val$parameters:Lcn/leancloud/json/JSONObject;


# direct methods
.method constructor <init>(Lcn/leancloud/LCFile;Lcn/leancloud/json/JSONObject;)V
    .registers 3

    .line 523
    iput-object p1, p0, Lcn/leancloud/LCFile$2;->this$0:Lcn/leancloud/LCFile;

    iput-object p2, p0, Lcn/leancloud/LCFile$2;->val$parameters:Lcn/leancloud/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCFile;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 526
    iget-object v0, p0, Lcn/leancloud/LCFile$2;->this$0:Lcn/leancloud/LCFile;

    iget-object v0, v0, Lcn/leancloud/LCFile;->serverData:Ljava/util/concurrent/ConcurrentMap;

    iget-object v1, p0, Lcn/leancloud/LCFile$2;->val$parameters:Lcn/leancloud/json/JSONObject;

    invoke-static {v0, v1}, Lcn/leancloud/utils/LCUtils;->putAllWithNullFilter(Ljava/util/Map;Ljava/util/Map;)V

    .line 527
    iget-object v0, p0, Lcn/leancloud/LCFile$2;->this$0:Lcn/leancloud/LCFile;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/LCFile;->mergeRawData(Lcn/leancloud/LCObject;Z)V

    .line 528
    iget-object p1, p0, Lcn/leancloud/LCFile$2;->this$0:Lcn/leancloud/LCFile;

    invoke-virtual {p1}, Lcn/leancloud/LCFile;->onSaveSuccess()V

    .line 529
    iget-object p1, p0, Lcn/leancloud/LCFile$2;->this$0:Lcn/leancloud/LCFile;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 523
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCFile$2;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCFile;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCFile.AnonymousClass3 (cn.leancloud.LCFile$3)
.class Lcn/leancloud/LCFile$3;
.super Ljava/lang/Object;
.source "LCFile.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCFile;->saveWithProgressCallback(Lcn/leancloud/LCUser;ZLcn/leancloud/callback/ProgressCallback;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/upload/FileUploadToken;",
        "Lcn/leancloud/LCFile;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCFile;

.field final synthetic val$asAuthenticatedUser:Lcn/leancloud/LCUser;

.field final synthetic val$callback:Lcn/leancloud/callback/ProgressCallback;


# direct methods
.method constructor <init>(Lcn/leancloud/LCFile;Lcn/leancloud/callback/ProgressCallback;Lcn/leancloud/LCUser;)V
    .registers 4

    .line 550
    iput-object p1, p0, Lcn/leancloud/LCFile$3;->this$0:Lcn/leancloud/LCFile;

    iput-object p2, p0, Lcn/leancloud/LCFile$3;->val$callback:Lcn/leancloud/callback/ProgressCallback;

    iput-object p3, p0, Lcn/leancloud/LCFile$3;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/upload/FileUploadToken;)Lcn/leancloud/LCFile;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "failed to upload file. cause: "

    .line 552
    sget-object v1, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[Thread:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcn/leancloud/upload/FileUploadToken;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcn/leancloud/LCFile$3;->this$0:Lcn/leancloud/LCFile;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 553
    iget-object v1, p0, Lcn/leancloud/LCFile$3;->this$0:Lcn/leancloud/LCFile;

    invoke-virtual {p1}, Lcn/leancloud/upload/FileUploadToken;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/leancloud/LCFile;->setObjectId(Ljava/lang/String;)V

    .line 554
    iget-object v1, p0, Lcn/leancloud/LCFile$3;->this$0:Lcn/leancloud/LCFile;

    const-string v2, "objectId"

    invoke-virtual {p1}, Lcn/leancloud/upload/FileUploadToken;->getObjectId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcn/leancloud/LCFile;->access$000(Lcn/leancloud/LCFile;Ljava/lang/String;Ljava/lang/Object;)V

    .line 555
    iget-object v1, p0, Lcn/leancloud/LCFile$3;->this$0:Lcn/leancloud/LCFile;

    const-string v2, "bucket"

    invoke-virtual {p1}, Lcn/leancloud/upload/FileUploadToken;->getBucket()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcn/leancloud/LCFile;->access$000(Lcn/leancloud/LCFile;Ljava/lang/String;Ljava/lang/Object;)V

    .line 556
    iget-object v1, p0, Lcn/leancloud/LCFile$3;->this$0:Lcn/leancloud/LCFile;

    const-string v2, "provider"

    invoke-virtual {p1}, Lcn/leancloud/upload/FileUploadToken;->getProvider()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcn/leancloud/LCFile;->access$000(Lcn/leancloud/LCFile;Ljava/lang/String;Ljava/lang/Object;)V

    .line 557
    iget-object v1, p0, Lcn/leancloud/LCFile$3;->this$0:Lcn/leancloud/LCFile;

    const-string v2, "key"

    invoke-virtual {p1}, Lcn/leancloud/upload/FileUploadToken;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcn/leancloud/LCFile;->access$000(Lcn/leancloud/LCFile;Ljava/lang/String;Ljava/lang/Object;)V

    .line 559
    new-instance v1, Lcn/leancloud/upload/FileUploader;

    iget-object v2, p0, Lcn/leancloud/LCFile$3;->this$0:Lcn/leancloud/LCFile;

    iget-object v3, p0, Lcn/leancloud/LCFile$3;->val$callback:Lcn/leancloud/callback/ProgressCallback;

    invoke-direct {v1, v2, p1, v3}, Lcn/leancloud/upload/FileUploader;-><init>(Lcn/leancloud/LCFile;Lcn/leancloud/upload/FileUploadToken;Lcn/leancloud/callback/ProgressCallback;)V

    .line 560
    iget-object v2, p0, Lcn/leancloud/LCFile$3;->this$0:Lcn/leancloud/LCFile;

    const-string/jumbo v3, "url"

    invoke-virtual {p1}, Lcn/leancloud/upload/FileUploadToken;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcn/leancloud/LCFile;->access$000(Lcn/leancloud/LCFile;Ljava/lang/String;Ljava/lang/Object;)V

    .line 562
    invoke-interface {v1}, Lcn/leancloud/upload/Uploader;->execute()Lcn/leancloud/LCException;

    move-result-object v1

    const/4 v2, 0x0

    .line 564
    invoke-static {v2}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object v2

    if-nez v1, :cond_8f

    const/4 v3, 0x1

    goto :goto_90

    :cond_8f
    const/4 v3, 0x0

    .line 565
    :goto_90
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "result"

    invoke-virtual {v2, v4, v3}, Lcn/leancloud/json/JSONObject;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v3, "token"

    .line 566
    invoke-virtual {p1}, Lcn/leancloud/upload/FileUploadToken;->getToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Lcn/leancloud/json/JSONObject;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 567
    sget-object p1, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "file upload result: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcn/leancloud/json/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 569
    :try_start_bb
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    iget-object v3, p0, Lcn/leancloud/LCFile$3;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    invoke-virtual {p1, v3, v2}, Lcn/leancloud/core/StorageClient;->fileCallback(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)V

    if-nez v1, :cond_c9

    .line 574
    iget-object p1, p0, Lcn/leancloud/LCFile$3;->this$0:Lcn/leancloud/LCFile;

    return-object p1

    .line 571
    :cond_c9
    sget-object p1, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcn/leancloud/LCException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 572
    throw v1
    :try_end_e0
    .catch Ljava/io/IOException; {:try_start_bb .. :try_end_e0} :catch_e0

    :catch_e0
    move-exception p1

    .line 577
    sget-object v0, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V

    .line 578
    throw p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 550
    check-cast p1, Lcn/leancloud/upload/FileUploadToken;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCFile$3;->apply(Lcn/leancloud/upload/FileUploadToken;)Lcn/leancloud/LCFile;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCFile.AnonymousClass4 (cn.leancloud.LCFile$4)
.class Lcn/leancloud/LCFile$4;
.super Ljava/lang/Object;
.source "LCFile.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCFile;->getDataInBackground()Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "[B>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCFile;


# direct methods
.method constructor <init>(Lcn/leancloud/LCFile;)V
    .registers 2

    .line 696
    iput-object p1, p0, Lcn/leancloud/LCFile$4;->this$0:Lcn/leancloud/LCFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 696
    invoke-virtual {p0}, Lcn/leancloud/LCFile$4;->call()[B

    move-result-object v0

    return-object v0
.end method

.method public call()[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 699
    iget-object v0, p0, Lcn/leancloud/LCFile$4;->this$0:Lcn/leancloud/LCFile;

    invoke-virtual {v0}, Lcn/leancloud/LCFile;->getData()[B

    move-result-object v0

    return-object v0
.end method

###### Class cn.leancloud.LCFile.AnonymousClass5 (cn.leancloud.LCFile$5)
.class Lcn/leancloud/LCFile$5;
.super Ljava/lang/Object;
.source "LCFile.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCFile;->getDataStreamInBackground()Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCFile;


# direct methods
.method constructor <init>(Lcn/leancloud/LCFile;)V
    .registers 2

    .line 746
    iput-object p1, p0, Lcn/leancloud/LCFile$5;->this$0:Lcn/leancloud/LCFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/io/InputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 749
    iget-object v0, p0, Lcn/leancloud/LCFile$5;->this$0:Lcn/leancloud/LCFile;

    invoke-virtual {v0}, Lcn/leancloud/LCFile;->getDataStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 746
    invoke-virtual {p0}, Lcn/leancloud/LCFile$5;->call()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method
