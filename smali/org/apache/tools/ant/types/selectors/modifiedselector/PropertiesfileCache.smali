###### Class org.apache.tools.ant.types.selectors.modifiedselector.PropertiesfileCache (org.apache.tools.ant.types.selectors.modifiedselector.PropertiesfileCache)
.class public Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;
.super Ljava/lang/Object;
.source "PropertiesfileCache.java"

# interfaces
.implements Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;


# instance fields
.field private cache:Ljava/util/Properties;

.field private cacheDirty:Z

.field private cacheLoaded:Z

.field private cachefile:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    .line 66
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cache:Ljava/util/Properties;

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheLoaded:Z

    const/4 v0, 0x1

    .line 76
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheDirty:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .registers 3

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    .line 66
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cache:Ljava/util/Properties;

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheLoaded:Z

    const/4 v0, 0x1

    .line 76
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheDirty:Z

    .line 91
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public delete()V
    .registers 2

    .line 173
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cache:Ljava/util/Properties;

    .line 174
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const/4 v0, 0x1

    .line 175
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheLoaded:Z

    const/4 v0, 0x0

    .line 176
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheDirty:Z

    return-void
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 186
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheLoaded:Z

    if-nez v0, :cond_7

    .line 187
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->load()V

    .line 190
    :cond_7
    :try_start_7
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cache:Ljava/util/Properties;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_11
    .catch Ljava/lang/ClassCastException; {:try_start_7 .. :try_end_11} :catch_12

    return-object p1

    :catch_12
    const/4 p1, 0x0

    return-object p1
.end method

.method public getCachefile()Ljava/io/File;
    .registers 2

    .line 112
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    return-object v0
.end method

.method public isValid()Z
    .registers 2

    .line 121
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cache:Ljava/util/Properties;

    invoke-virtual {v0}, Ljava/util/Properties;->stringPropertyNames()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public load()V
    .registers 5

    .line 133
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    const/4 v1, 0x0

    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 134
    :try_start_13
    new-instance v0, Ljava/io/BufferedInputStream;

    iget-object v2, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    .line 135
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v3, v1, [Ljava/nio/file/OpenOption;

    invoke-static {v2, v3}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_24} :catch_37

    .line 136
    :try_start_24
    iget-object v2, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cache:Ljava/util/Properties;

    invoke-virtual {v2, v0}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_29
    .catchall {:try_start_24 .. :try_end_29} :catchall_2d

    .line 137
    :try_start_29
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_2c} :catch_37

    goto :goto_3b

    :catchall_2d
    move-exception v2

    .line 134
    :try_start_2e
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_36

    :catchall_32
    move-exception v0

    :try_start_33
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_36
    throw v2
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_37} :catch_37

    :catch_37
    move-exception v0

    .line 138
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3b
    :goto_3b
    const/4 v0, 0x1

    .line 142
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheLoaded:Z

    .line 143
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheDirty:Z

    return-void
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 203
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cache:Ljava/util/Properties;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 204
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheDirty:Z

    return-void
.end method

.method public save()V
    .registers 5

    .line 155
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheDirty:Z

    if-nez v0, :cond_5

    return-void

    .line 158
    :cond_5
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    const/4 v1, 0x0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cache:Ljava/util/Properties;

    invoke-virtual {v0}, Ljava/util/Properties;->propertyNames()Ljava/util/Enumeration;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_42

    .line 159
    :try_start_16
    new-instance v0, Ljava/io/BufferedOutputStream;

    iget-object v2, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    .line 160
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v3, v1, [Ljava/nio/file/OpenOption;

    invoke-static {v2, v3}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_27} :catch_3e

    .line 161
    :try_start_27
    iget-object v2, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cache:Ljava/util/Properties;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 162
    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_30
    .catchall {:try_start_27 .. :try_end_30} :catchall_34

    .line 163
    :try_start_30
    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_33} :catch_3e

    goto :goto_42

    :catchall_34
    move-exception v2

    .line 159
    :try_start_35
    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_39

    goto :goto_3d

    :catchall_39
    move-exception v0

    :try_start_3a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3d
    throw v2
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3e} :catch_3e

    :catch_3e
    move-exception v0

    .line 164
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 167
    :cond_42
    :goto_42
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cacheDirty:Z

    return-void
.end method

.method public setCachefile(Ljava/io/File;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 226
    iget-object v2, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cachefile:Ljava/io/File;

    aput-object v2, v0, v1

    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;->cache:Ljava/util/Properties;

    .line 227
    invoke-virtual {v1}, Ljava/util/Properties;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "<PropertiesfileCache:cachefile=%s;noOfEntries=%d>"

    .line 226
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
