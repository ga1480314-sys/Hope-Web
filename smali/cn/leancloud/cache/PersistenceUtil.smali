###### Class cn.leancloud.cache.PersistenceUtil (cn.leancloud.cache.PersistenceUtil)
.class public Lcn/leancloud/cache/PersistenceUtil;
.super Ljava/lang/Object;
.source "PersistenceUtil.java"


# static fields
.field private static INSTANCE:Lcn/leancloud/cache/PersistenceUtil; = null

.field public static final MAX_FILE_BUF_SIZE:I = 0x200000

.field private static final gLogger:Lcn/leancloud/LCLogger;


# instance fields
.field private fileLocks:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/locks/ReentrantReadWriteLock;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    const-class v0, Lcn/leancloud/cache/PersistenceUtil;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    .line 18
    new-instance v0, Lcn/leancloud/cache/PersistenceUtil;

    invoke-direct {v0}, Lcn/leancloud/cache/PersistenceUtil;-><init>()V

    sput-object v0, Lcn/leancloud/cache/PersistenceUtil;->INSTANCE:Lcn/leancloud/cache/PersistenceUtil;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/cache/PersistenceUtil;->fileLocks:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method

.method static closeQuietly(Ljava/io/Closeable;)V
    .registers 5

    if-eqz p0, :cond_29

    .line 49
    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_6

    goto :goto_29

    :catch_6
    move-exception v0

    .line 52
    sget-object v1, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "failed to close "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ", cause: "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    :cond_29
    :goto_29
    return-void
.end method

.method public static getInputStreamFromFile(Ljava/io/File;)Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 213
    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_11

    goto :goto_1d

    .line 216
    :cond_11
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 p0, 0x2000

    invoke-direct {v0, v1, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    :cond_1d
    :goto_1d
    return-object v0
.end method

.method public static getOutputStreamForFile(Ljava/io/File;Z)Ljava/io/FileOutputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 206
    :cond_4
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    return-object v0
.end method

.method public static listFiles(Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 220
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 221
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 222
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_30

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_17

    goto :goto_30

    .line 225
    :cond_17
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_30

    .line 227
    array-length v1, p0

    const/4 v2, 0x0

    :goto_1f
    if-ge v2, v1, :cond_30

    aget-object v3, p0, v2

    .line 228
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_2a

    goto :goto_2d

    .line 231
    :cond_2a
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_30
    :goto_30
    return-object v0
.end method

.method public static sharedInstance()Lcn/leancloud/cache/PersistenceUtil;
    .registers 1

    .line 28
    sget-object v0, Lcn/leancloud/cache/PersistenceUtil;->INSTANCE:Lcn/leancloud/cache/PersistenceUtil;

    return-object v0
.end method


# virtual methods
.method public clearDir(Ljava/lang/String;J)V
    .registers 10

    .line 238
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 239
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_8f

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_13

    goto/16 :goto_8f

    .line 242
    :cond_13
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_8f

    .line 244
    array-length v0, p1

    const/4 v1, 0x0

    :goto_1b
    if-ge v1, v0, :cond_8f

    aget-object v2, p1, v1

    .line 245
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_7f

    .line 246
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    cmp-long v3, v3, p2

    if-gez v3, :cond_66

    .line 247
    invoke-virtual {p0, v2}, Lcn/leancloud/cache/PersistenceUtil;->deleteFile(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_4d

    .line 248
    sget-object v3, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "succeed to delete file: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    goto :goto_8c

    .line 250
    :cond_4d
    sget-object v3, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "failed to delete file: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    goto :goto_8c

    .line 253
    :cond_66
    sget-object v3, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "skip cache file: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    goto :goto_8c

    .line 255
    :cond_7f
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_8c

    .line 256
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, p2, p3}, Lcn/leancloud/cache/PersistenceUtil;->clearDir(Ljava/lang/String;J)V

    :cond_8c
    :goto_8c
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    :cond_8f
    :goto_8f
    return-void
.end method

.method public deleteFile(Ljava/io/File;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_5f

    .line 150
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_5f

    .line 154
    :cond_a
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcn/leancloud/cache/PersistenceUtil;->getLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    .line 155
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result v2

    if-eqz v2, :cond_47

    .line 156
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    .line 157
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 158
    sget-object v1, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "succeed to obtain writeLock, and delete file: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ", ret: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    goto :goto_5f

    .line 160
    :cond_47
    sget-object v1, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "failed to lock writeLocker, skip to delete file:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    :cond_5f
    :goto_5f
    return v0
.end method

.method public deleteFile(Ljava/lang/String;)Z
    .registers 3

    .line 139
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcn/leancloud/cache/PersistenceUtil;->deleteFile(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public forceDeleteFile(Ljava/io/File;)Z
    .registers 3

    if-eqz p1, :cond_e

    .line 143
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_e

    .line 146
    :cond_9
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    return p1

    :cond_e
    :goto_e
    const/4 p1, 0x0

    return p1
.end method

.method public getLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;
    .registers 4

    .line 32
    iget-object v0, p0, Lcn/leancloud/cache/PersistenceUtil;->fileLocks:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    if-nez v0, :cond_1a

    .line 34
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    .line 35
    iget-object v1, p0, Lcn/leancloud/cache/PersistenceUtil;->fileLocks:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, p1, v0}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    if-eqz p1, :cond_1a

    move-object v0, p1

    :cond_1a
    return-object v0
.end method

.method public readContentBytesFromFile(Ljava/io/File;)[B
    .registers 11

    const-string v0, "release read lock for file: "

    const/4 v1, 0x0

    if-nez p1, :cond_6

    return-object v1

    .line 105
    :cond_6
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_cd

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_14

    goto/16 :goto_cd

    .line 109
    :cond_14
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcn/leancloud/cache/PersistenceUtil;->getLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v2

    .line 110
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_c3

    .line 111
    sget-object v3, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "obtained read lock for file: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 114
    :try_start_3f
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v5

    long-to-int v3, v5

    new-array v5, v3, [B

    .line 116
    new-instance v6, Ljava/io/BufferedInputStream;

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 v8, 0x2000

    invoke-direct {v6, v7, v8}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_52} :catch_82
    .catchall {:try_start_3f .. :try_end_52} :catchall_7e

    move v1, v4

    :cond_53
    :goto_53
    if-ge v1, v3, :cond_61

    sub-int v7, v3, v1

    .line 119
    :try_start_57
    invoke-virtual {v6, v5, v1, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v7
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_57 .. :try_end_5b} :catch_5f
    .catchall {:try_start_57 .. :try_end_5b} :catchall_a5

    if-lez v7, :cond_53

    add-int/2addr v1, v7

    goto :goto_53

    :catch_5f
    move-exception v1

    goto :goto_85

    .line 128
    :cond_61
    invoke-static {v6}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 129
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 130
    sget-object v1, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return-object v5

    :catchall_7e
    move-exception v3

    move-object v6, v1

    move-object v1, v3

    goto :goto_a6

    :catch_82
    move-exception v3

    move-object v6, v1

    move-object v1, v3

    .line 126
    :goto_85
    :try_start_85
    sget-object v3, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    invoke-virtual {v3, v1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V
    :try_end_8a
    .catchall {:try_start_85 .. :try_end_8a} :catchall_a5

    .line 128
    invoke-static {v6}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 129
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 130
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    goto :goto_ca

    :catchall_a5
    move-exception v1

    .line 128
    :goto_a6
    invoke-static {v6}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 129
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 130
    sget-object v2, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 131
    throw v1

    .line 133
    :cond_c3
    sget-object p1, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    const-string v0, "failed to lock readLocker, return empty result."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    :goto_ca
    new-array p1, v4, [B

    return-object p1

    :cond_cd
    :goto_cd
    return-object v1
.end method

.method public readContentFromFile(Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 93
    invoke-virtual {p0, p1}, Lcn/leancloud/cache/PersistenceUtil;->readContentBytesFromFile(Ljava/io/File;)[B

    move-result-object p1

    if-eqz p1, :cond_10

    .line 94
    array-length v0, p1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_b

    goto :goto_10

    .line 97
    :cond_b
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->stringFromBytes([B)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_10
    :goto_10
    const-string p1, ""

    return-object p1
.end method

.method public removeLock(Ljava/lang/String;)V
    .registers 3

    .line 44
    iget-object v0, p0, Lcn/leancloud/cache/PersistenceUtil;->fileLocks:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public saveContentToFile(Ljava/lang/String;Ljava/io/File;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    :cond_4
    :try_start_4
    const-string/jumbo v1, "utf-8"

    .line 60
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/cache/PersistenceUtil;->saveContentToFile([BLjava/io/File;)Z

    move-result p1
    :try_end_f
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_4 .. :try_end_f} :catch_10

    return p1

    :catch_10
    return v0
.end method

.method public saveContentToFile([BLjava/io/File;)Z
    .registers 10

    const-string v0, "release writeLock for file: "

    .line 69
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcn/leancloud/cache/PersistenceUtil;->getLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    .line 70
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_9a

    .line 71
    sget-object v2, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "obtained writeLock for file: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 73
    :try_start_2f
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, p2, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_34} :catch_7a
    .catchall {:try_start_2f .. :try_end_34} :catchall_5a

    .line 74
    :try_start_34
    invoke-virtual {v6, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 75
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->flush()V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_3a} :catch_58
    .catchall {:try_start_34 .. :try_end_3a} :catchall_55

    .line 80
    invoke-static {v6}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 82
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 83
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    goto :goto_b2

    :catchall_55
    move-exception p1

    move-object v5, v6

    goto :goto_5b

    :catch_58
    move-object v5, v6

    goto :goto_7a

    :catchall_5a
    move-exception p1

    :goto_5b
    if-eqz v5, :cond_60

    .line 80
    invoke-static {v5}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 82
    :cond_60
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 83
    sget-object v1, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 84
    throw p1

    :catch_7a
    :goto_7a
    if-eqz v5, :cond_7f

    .line 80
    invoke-static {v5}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 82
    :cond_7f
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 83
    sget-object p1, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    move v3, v4

    goto :goto_b2

    .line 86
    :cond_9a
    sget-object p1, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "failed to lock writeLocker, skip save content to file:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    :goto_b2
    return v3
.end method

.method public saveFileToLocal(Ljava/lang/String;Ljava/io/File;)Z
    .registers 9

    .line 171
    invoke-virtual {p0, p1}, Lcn/leancloud/cache/PersistenceUtil;->getLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    .line 172
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_60

    const/4 v1, 0x0

    .line 174
    :try_start_10
    invoke-static {p2}, Lcn/leancloud/cache/PersistenceUtil;->getInputStreamFromFile(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_14} :catch_51
    .catchall {:try_start_10 .. :try_end_14} :catchall_44

    .line 175
    :try_start_14
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v2}, Lcn/leancloud/cache/PersistenceUtil;->getOutputStreamForFile(Ljava/io/File;Z)Ljava/io/FileOutputStream;

    move-result-object v1

    const/high16 p1, 0x200000

    new-array p1, p1, [B

    if-eqz p2, :cond_31

    if-eqz v1, :cond_31

    .line 179
    :goto_25
    invoke-virtual {p2, p1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_30

    .line 180
    invoke-virtual {v1, p1, v2, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_2f} :catch_41
    .catchall {:try_start_14 .. :try_end_2f} :catchall_3c

    goto :goto_25

    :cond_30
    const/4 v2, 0x1

    :cond_31
    if-eqz p2, :cond_36

    .line 188
    invoke-static {p2}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    :cond_36
    if-eqz v1, :cond_5c

    .line 191
    invoke-static {v1}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_5c

    :catchall_3c
    move-exception p1

    move-object v5, v1

    move-object v1, p2

    move-object p2, v5

    goto :goto_46

    :catch_41
    move-object p1, v1

    move-object v1, p2

    goto :goto_52

    :catchall_44
    move-exception p1

    move-object p2, v1

    :goto_46
    if-eqz v1, :cond_4b

    .line 188
    invoke-static {v1}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    :cond_4b
    if-eqz p2, :cond_50

    .line 191
    invoke-static {p2}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 193
    :cond_50
    throw p1

    :catch_51
    move-object p1, v1

    :goto_52
    if-eqz v1, :cond_57

    .line 188
    invoke-static {v1}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    :cond_57
    if-eqz p1, :cond_5c

    .line 191
    invoke-static {p1}, Lcn/leancloud/cache/PersistenceUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 194
    :cond_5c
    :goto_5c
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_74

    .line 196
    :cond_60
    sget-object p2, Lcn/leancloud/cache/PersistenceUtil;->gLogger:Lcn/leancloud/LCLogger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "failed to lock writeLocker, skip save content to file:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    :goto_74
    return v2
.end method
