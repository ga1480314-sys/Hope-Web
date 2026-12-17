###### Class cn.leancloud.cache.FileCache (cn.leancloud.cache.FileCache)
.class public Lcn/leancloud/cache/FileCache;
.super Lcn/leancloud/cache/LocalStorage;
.source "FileCache.java"


# static fields
.field private static INSTANCE:Lcn/leancloud/cache/FileCache; = null

.field private static final MAX_FILE_BUF_SIZE:I = 0x400000


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 20
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getFileCacheDir()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/leancloud/cache/LocalStorage;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static declared-synchronized getIntance()Lcn/leancloud/cache/FileCache;
    .registers 2

    const-class v0, Lcn/leancloud/cache/FileCache;

    monitor-enter v0

    .line 13
    :try_start_3
    sget-object v1, Lcn/leancloud/cache/FileCache;->INSTANCE:Lcn/leancloud/cache/FileCache;

    if-nez v1, :cond_e

    .line 14
    new-instance v1, Lcn/leancloud/cache/FileCache;

    invoke-direct {v1}, Lcn/leancloud/cache/FileCache;-><init>()V

    sput-object v1, Lcn/leancloud/cache/FileCache;->INSTANCE:Lcn/leancloud/cache/FileCache;

    .line 16
    :cond_e
    sget-object v1, Lcn/leancloud/cache/FileCache;->INSTANCE:Lcn/leancloud/cache/FileCache;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public getCacheFile(Ljava/lang/String;)Ljava/io/File;
    .registers 3

    .line 29
    invoke-virtual {p0}, Lcn/leancloud/cache/FileCache;->isDisableLocalCache()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 32
    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcn/leancloud/codec/MDFive;->computeMD5([B)Ljava/lang/String;

    move-result-object p1

    .line 33
    invoke-super {p0, p1}, Lcn/leancloud/cache/LocalStorage;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public saveLocalFile(Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;
    .registers 3

    .line 24
    invoke-super {p0, p1, p2}, Lcn/leancloud/cache/LocalStorage;->saveFile(Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
