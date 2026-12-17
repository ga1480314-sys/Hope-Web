###### Class org.eclipse.jgit.storage.file.FileBasedConfig (org.eclipse.jgit.storage.file.FileBasedConfig)
.class public Lorg/eclipse/jgit/storage/file/FileBasedConfig;
.super Lorg/eclipse/jgit/lib/StoredConfig;
.source "FileBasedConfig.java"


# static fields
.field private static final LOG:Lorg/slf4j/Logger;


# instance fields
.field private final configFile:Ljava/io/File;

.field private final fs:Lorg/eclipse/jgit/util/FS;

.field private volatile hash:Lorg/eclipse/jgit/lib/ObjectId;

.field private volatile snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

.field private utf8Bom:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 48
    const-class v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 47
    sput-object v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V
    .registers 4

    const/4 v0, 0x0

    .line 70
    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V
    .registers 4

    .line 85
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/StoredConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    .line 86
    iput-object p2, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->configFile:Ljava/io/File;

    .line 87
    iput-object p3, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->fs:Lorg/eclipse/jgit/util/FS;

    .line 88
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->DIRTY:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    iput-object p1, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 89
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->hash:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method private static hash([B)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 244
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 239
    invoke-static {v0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->hash([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->hash:Lorg/eclipse/jgit/lib/ObjectId;

    .line 240
    invoke-super {p0}, Lorg/eclipse/jgit/lib/StoredConfig;->clear()V

    return-void
.end method

.method public final getFile()Ljava/io/File;
    .registers 2

    .line 105
    iget-object v0, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->configFile:Ljava/io/File;

    return-object v0
.end method

.method public isOutdated()Z
    .registers 3

    .line 261
    iget-object v0, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v0

    return v0
.end method

.method public load()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    const/16 v0, 0x14

    const/4 v1, 0x0

    move v2, v1

    .line 122
    :goto_4
    iget-object v3, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 125
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getFile()Ljava/io/File;

    move-result-object v4

    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->saveNoConfig(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v4

    const/4 v5, 0x5

    const/4 v6, 0x1

    .line 127
    :try_start_10
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getFile()Ljava/io/File;

    move-result-object v7

    invoke-static {v7}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object v7

    .line 128
    invoke-static {v7}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->hash([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    .line 129
    iget-object v9, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->hash:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v9, v8}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v9

    if-eqz v9, :cond_31

    .line 130
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->equals(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)Z

    move-result v7

    if-eqz v7, :cond_2e

    .line 131
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->setClean(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)V

    goto :goto_4d

    .line 133
    :cond_2e
    iput-object v4, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    goto :goto_4d

    .line 137
    :cond_31
    invoke-virtual {p0, v7}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->isUtf8([B)Z

    move-result v3

    if-eqz v3, :cond_42

    .line 138
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 139
    array-length v9, v7

    const/4 v10, 0x3

    .line 138
    invoke-static {v3, v7, v10, v9}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v3

    .line 140
    iput-boolean v6, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->utf8Bom:Z

    goto :goto_46

    .line 142
    :cond_42
    invoke-static {v7}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object v3

    .line 144
    :goto_46
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->fromText(Ljava/lang/String;)V

    .line 145
    iput-object v4, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 146
    iput-object v8, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->hash:Lorg/eclipse/jgit/lib/ObjectId;
    :try_end_4d
    .catch Ljava/io/FileNotFoundException; {:try_start_10 .. :try_end_4d} :catch_a9
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_4d} :catch_67
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_10 .. :try_end_4d} :catch_4e

    :goto_4d
    return-void

    :catch_4e
    move-exception v0

    .line 186
    new-instance v2, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    .line 187
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotReadFile:Ljava/lang/String;

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getFile()Ljava/io/File;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 186
    invoke-direct {v2, v1, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_67
    move-exception v3

    .line 173
    invoke-static {v3}, Lorg/eclipse/jgit/util/FileUtils;->isStaleFileHandle(Ljava/io/IOException;)Z

    move-result v4

    if-eqz v4, :cond_91

    if-ge v2, v5, :cond_91

    .line 175
    sget-object v4, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v4}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v5

    if-eqz v5, :cond_8d

    .line 177
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->configHandleIsStale:Ljava/lang/String;

    new-array v6, v6, [Ljava/lang/Object;

    .line 178
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v1

    .line 176
    invoke-static {v5, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_8d
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_4

    .line 183
    :cond_91
    new-instance v0, Ljava/io/IOException;

    .line 184
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotReadFile:Ljava/lang/String;

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getFile()Ljava/io/File;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 183
    invoke-direct {v0, v1, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_a9
    move-exception v3

    if-ge v2, v5, :cond_e3

    .line 151
    iget-object v5, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->configFile:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_e3

    .line 152
    sget-object v4, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v4}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v5

    if-eqz v5, :cond_d1

    .line 154
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->configHandleMayBeLocked:Ljava/lang/String;

    new-array v6, v6, [Ljava/lang/Object;

    .line 155
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v1

    .line 153
    invoke-static {v5, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_d1
    int-to-long v3, v0

    .line 158
    :try_start_d2
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_d5
    .catch Ljava/lang/InterruptedException; {:try_start_d2 .. :try_end_d5} :catch_d6

    goto :goto_dd

    .line 160
    :catch_d6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V

    :goto_dd
    add-int/lit8 v2, v2, 0x1

    mul-int/lit8 v0, v0, 0x2

    goto/16 :goto_4

    .line 166
    :cond_e3
    iget-object v0, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->configFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_f1

    .line 169
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->clear()V

    .line 170
    iput-object v4, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-void

    .line 167
    :cond_f1
    throw v3
.end method

.method protected notifyUponTransientChanges()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected readIncludedConfig(Ljava/lang/String;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    const-string v0, "~/"

    .line 273
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 274
    iget-object v0, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->fs:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS;->userHome()Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    goto :goto_24

    .line 276
    :cond_18
    iget-object v0, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->fs:Lorg/eclipse/jgit/util/FS;

    iget-object v1, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->configFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 279
    :goto_24
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2c

    const/4 p1, 0x0

    return-object p1

    .line 284
    :cond_2c
    :try_start_2c
    invoke-static {v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object p1
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_30} :catch_31

    return-object p1

    :catch_31
    move-exception v0

    .line 286
    new-instance v1, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    .line 287
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotReadFile:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 286
    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public save()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->toText()Ljava/lang/String;

    move-result-object v0

    .line 207
    iget-boolean v1, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->utf8Bom:Z

    if-eqz v1, :cond_2a

    .line 208
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0xef

    .line 209
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 v2, 0xbb

    .line 210
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 v2, 0xbf

    .line 211
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 212
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 213
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    goto :goto_2e

    .line 215
    :cond_2a
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    .line 218
    :goto_2e
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 220
    :try_start_37
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v2

    if-eqz v2, :cond_76

    const/4 v2, 0x1

    .line 223
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->setNeedSnapshotNoConfig(Z)V

    .line 224
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write([B)V

    .line 225
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z

    move-result v3
    :try_end_48
    .catchall {:try_start_37 .. :try_end_48} :catchall_80

    if-eqz v3, :cond_5d

    .line 228
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 230
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getCommitSnapshot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 231
    invoke-static {v0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->hash([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->hash:Lorg/eclipse/jgit/lib/ObjectId;

    .line 233
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->fireConfigChangedEvent()V

    return-void

    .line 226
    :cond_5d
    :try_start_5d
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotCommitWriteTo:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getFile()Ljava/io/File;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v2, v5

    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 221
    :cond_76
    new-instance v0, Lorg/eclipse/jgit/errors/LockFailedException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/errors/LockFailedException;-><init>(Ljava/io/File;)V

    throw v0
    :try_end_80
    .catchall {:try_start_5d .. :try_end_80} :catchall_80

    :catchall_80
    move-exception v0

    .line 228
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 229
    throw v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
