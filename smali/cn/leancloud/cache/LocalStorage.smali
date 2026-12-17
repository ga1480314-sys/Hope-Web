###### Class cn.leancloud.cache.LocalStorage (cn.leancloud.cache.LocalStorage)
.class public Lcn/leancloud/cache/LocalStorage;
.super Ljava/lang/Object;
.source "LocalStorage.java"


# instance fields
.field private baseDir:Ljava/lang/String;

.field private disableLocalCache:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    .line 15
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 p1, 0x1

    .line 16
    iput-boolean p1, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    goto :goto_39

    :cond_10
    const-string v0, "/"

    .line 18
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_29

    .line 19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 21
    :cond_29
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 22
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_37

    .line 23
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 26
    :cond_37
    iput-object p1, p0, Lcn/leancloud/cache/LocalStorage;->baseDir:Ljava/lang/String;

    :goto_39
    return-void
.end method


# virtual methods
.method public clearAllCachedFiles()V
    .registers 2

    .line 108
    iget-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 111
    invoke-virtual {p0, v0}, Lcn/leancloud/cache/LocalStorage;->clearCacheMoreThanDays(I)V

    return-void
.end method

.method public clearCacheMoreThanDays(I)V
    .registers 8

    .line 115
    iget-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    if-eqz v0, :cond_5

    return-void

    .line 118
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    if-lez p1, :cond_11

    const-wide/32 v2, 0x5265c00

    int-to-long v4, p1

    mul-long/2addr v4, v2

    sub-long/2addr v0, v4

    .line 122
    :cond_11
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object p1

    iget-object v2, p0, Lcn/leancloud/cache/LocalStorage;->baseDir:Ljava/lang/String;

    invoke-virtual {p1, v2, v0, v1}, Lcn/leancloud/cache/PersistenceUtil;->clearDir(Ljava/lang/String;J)V

    return-void
.end method

.method public clearCachedFile(Ljava/lang/String;)V
    .registers 4

    .line 100
    iget-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    if-nez v0, :cond_25

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_25

    .line 103
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcn/leancloud/cache/LocalStorage;->baseDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 104
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcn/leancloud/cache/PersistenceUtil;->deleteFile(Ljava/lang/String;)Z

    :cond_25
    :goto_25
    return-void
.end method

.method public getCacheFile(Ljava/lang/String;)Ljava/io/File;
    .registers 5

    .line 80
    iget-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    .line 83
    :cond_6
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-object v1

    .line 86
    :cond_d
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/leancloud/cache/LocalStorage;->baseDir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getInputStreamFromFile(Ljava/io/File;)Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 93
    iget-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    .line 96
    :cond_6
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public isDisableLocalCache()Z
    .registers 2

    .line 90
    iget-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    return v0
.end method

.method public readData(Ljava/io/File;)[B
    .registers 3

    .line 73
    iget-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    .line 76
    :cond_6
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcn/leancloud/cache/PersistenceUtil;->readContentBytesFromFile(Ljava/io/File;)[B

    move-result-object p1

    return-object p1
.end method

.method public readData(Ljava/lang/String;)[B
    .registers 4

    .line 62
    iget-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    .line 65
    :cond_6
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-object v1

    .line 68
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcn/leancloud/cache/LocalStorage;->baseDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 69
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcn/leancloud/cache/LocalStorage;->readData(Ljava/io/File;)[B

    move-result-object p1

    return-object p1
.end method

.method public saveData(Ljava/lang/String;[B)Ljava/lang/String;
    .registers 5

    .line 31
    iget-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    .line 34
    :cond_6
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2f

    if-nez p2, :cond_f

    goto :goto_2f

    .line 37
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcn/leancloud/cache/LocalStorage;->baseDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 38
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, v1}, Lcn/leancloud/cache/PersistenceUtil;->saveContentToFile([BLjava/io/File;)Z

    return-object p1

    :cond_2f
    :goto_2f
    return-object v1
.end method

.method public saveFile(Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;
    .registers 6

    .line 43
    iget-boolean v0, p0, Lcn/leancloud/cache/LocalStorage;->disableLocalCache:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    .line 46
    :cond_6
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-object v1

    :cond_d
    if-eqz p2, :cond_3a

    .line 49
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_3a

    .line 52
    :cond_1c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/leancloud/cache/LocalStorage;->baseDir:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 53
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/cache/PersistenceUtil;->saveFileToLocal(Ljava/lang/String;Ljava/io/File;)Z

    move-result p2

    if-eqz p2, :cond_3a

    return-object p1

    :cond_3a
    :goto_3a
    return-object v1
.end method
