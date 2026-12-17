###### Class org.eclipse.jgit.internal.storage.file.LockFile (org.eclipse.jgit.internal.storage.file.LockFile)
.class public Lorg/eclipse/jgit/internal/storage/file/LockFile;
.super Ljava/lang/Object;
.source "LockFile.java"


# static fields
.field static final FILTER:Ljava/io/FilenameFilter;

.field private static final LOG:Lorg/slf4j/Logger;


# instance fields
.field private commitSnapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

.field private fsync:Z

.field private haveLck:Z

.field private isAppend:Z

.field private final lck:Ljava/io/File;

.field private needSnapshot:Z

.field private os:Ljava/io/FileOutputStream;

.field private final ref:Ljava/io/File;

.field private snapshotNoConfig:Z

.field private token:Lorg/eclipse/jgit/util/FS$LockToken;

.field private written:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 53
    const-class v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->LOG:Lorg/slf4j/Logger;

    .line 90
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/LockFile$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->FILTER:Ljava/io/FilenameFilter;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .registers 2

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    .line 123
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getLockFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Z
    .registers 1

    .line 107
    iget-boolean p0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->written:Z

    return p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Ljava/io/File;
    .registers 1

    .line 93
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Ljava/io/FileOutputStream;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getStream()Ljava/io/FileOutputStream;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/internal/storage/file/LockFile;Ljava/io/FileOutputStream;)V
    .registers 2

    .line 99
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->os:Ljava/io/FileOutputStream;

    return-void
.end method

.method static synthetic access$4(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Z
    .registers 1

    .line 103
    iget-boolean p0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->fsync:Z

    return p0
.end method

.method static synthetic access$5(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Ljava/io/FileOutputStream;
    .registers 1

    .line 99
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->os:Ljava/io/FileOutputStream;

    return-object p0
.end method

.method static synthetic access$6(Lorg/eclipse/jgit/internal/storage/file/LockFile;Z)V
    .registers 2

    .line 107
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->written:Z

    return-void
.end method

.method private closeToken()V
    .registers 2

    .line 493
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->token:Lorg/eclipse/jgit/util/FS$LockToken;

    if-eqz v0, :cond_a

    .line 494
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS$LockToken;->close()V

    const/4 v0, 0x0

    .line 495
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->token:Lorg/eclipse/jgit/util/FS$LockToken;

    :cond_a
    return-void
.end method

.method static getLockFile(Ljava/io/File;)Ljava/io/File;
    .registers 4

    .line 85
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 86
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, ".lock"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 85
    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private getStream()Ljava/io/FileOutputStream;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    iget-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->isAppend:Z

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    return-object v0
.end method

.method static synthetic lambda$0(Ljava/io/File;Ljava/lang/String;)Z
    .registers 2

    const-string p0, ".lock"

    .line 91
    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private saveStatInformation()V
    .registers 2

    .line 500
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->needSnapshot:Z

    if-eqz v0, :cond_17

    .line 501
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->snapshotNoConfig:Z

    if-eqz v0, :cond_f

    .line 503
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->saveNoConfig(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v0

    goto :goto_15

    .line 504
    :cond_f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v0

    .line 501
    :goto_15
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commitSnapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    :cond_17
    return-void
.end method

.method public static unlock(Ljava/io/File;)Z
    .registers 2

    .line 68
    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getLockFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x6

    .line 71
    :try_start_5
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_8

    .line 75
    :catch_8
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method


# virtual methods
.method public commit()Z
    .registers 7

    .line 473
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->os:Ljava/io/FileOutputStream;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_24

    .line 478
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->saveStatInformation()V

    .line 480
    :try_start_9
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    new-array v4, v1, [Ljava/nio/file/CopyOption;

    sget-object v5, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v5, v4, v2

    invoke-static {v0, v3, v4}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V

    .line 481
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->haveLck:Z

    .line 482
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->isAppend:Z

    .line 483
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->written:Z

    .line 484
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->closeToken()V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_1f} :catch_20

    return v1

    .line 487
    :catch_20
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v2

    .line 474
    :cond_24
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 475
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->lockOnNotClosed:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    aput-object v4, v1, v2

    invoke-static {v3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public copyCurrentContent()V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 206
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->requireLock()V

    const/4 v2, 0x0

    .line 207
    :try_start_6
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getStream()Ljava/io/FileOutputStream;

    move-result-object v3
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_74

    .line 208
    :try_start_a
    new-instance v4, Ljava/io/FileInputStream;

    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_4f

    .line 209
    :try_start_11
    iget-boolean v0, v1, Lorg/eclipse/jgit/internal/storage/file/LockFile;->fsync:Z

    if-eqz v0, :cond_34

    .line 210
    invoke-virtual {v4}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 212
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v5

    const-wide/16 v11, 0x0

    move-wide v13, v5

    move-wide v15, v11

    :goto_21
    cmp-long v5, v11, v13

    if-ltz v5, :cond_26

    goto :goto_3e

    .line 214
    :cond_26
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v5

    move-object v6, v0

    move-wide v7, v15

    move-wide v9, v13

    invoke-virtual/range {v5 .. v10}, Ljava/nio/channels/FileChannel;->transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J

    move-result-wide v5

    add-long/2addr v15, v5

    sub-long/2addr v13, v5

    goto :goto_21

    :cond_34
    const/16 v0, 0x800

    new-array v0, v0, [B

    .line 221
    :goto_38
    invoke-virtual {v4, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v5
    :try_end_3c
    .catchall {:try_start_11 .. :try_end_3c} :catchall_47

    if-gez v5, :cond_42

    .line 225
    :goto_3e
    :try_start_3e
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_4f

    goto :goto_67

    :cond_42
    const/4 v6, 0x0

    .line 222
    :try_start_43
    invoke-virtual {v3, v0, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_47

    goto :goto_38

    :catchall_47
    move-exception v0

    move-object v5, v0

    .line 225
    :try_start_49
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    throw v5
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_4d

    :catchall_4d
    move-exception v0

    goto :goto_51

    :catchall_4f
    move-exception v0

    move-object v5, v2

    :goto_51
    if-eqz v5, :cond_59

    if-eq v5, v0, :cond_5a

    :try_start_55
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_5a

    :cond_59
    move-object v5, v0

    :cond_5a
    :goto_5a
    throw v5
    :try_end_5b
    .catch Ljava/io/FileNotFoundException; {:try_start_55 .. :try_end_5b} :catch_5e
    .catchall {:try_start_55 .. :try_end_5b} :catchall_5b

    :catchall_5b
    move-exception v0

    move-object v2, v0

    goto :goto_6e

    :catch_5e
    move-exception v0

    .line 226
    :try_start_5f
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4
    :try_end_65
    .catchall {:try_start_5f .. :try_end_65} :catchall_5b

    if-nez v4, :cond_6d

    :goto_67
    if-eqz v3, :cond_6c

    .line 232
    :try_start_69
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_74

    :cond_6c
    return-void

    .line 227
    :cond_6d
    :try_start_6d
    throw v0
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_5b

    :goto_6e
    if-eqz v3, :cond_73

    .line 232
    :try_start_70
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    :cond_73
    throw v2
    :try_end_74
    .catchall {:try_start_70 .. :try_end_74} :catchall_74

    :catchall_74
    move-exception v0

    if-eqz v2, :cond_7d

    if-eq v2, v0, :cond_7e

    :try_start_79
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_7e

    :cond_7d
    move-object v2, v0

    :cond_7e
    :goto_7e
    throw v2
    :try_end_7f
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_7f} :catch_83
    .catch Ljava/lang/RuntimeException; {:try_start_79 .. :try_end_7f} :catch_81
    .catch Ljava/lang/Error; {:try_start_79 .. :try_end_7f} :catch_7f

    :catch_7f
    move-exception v0

    goto :goto_84

    :catch_81
    move-exception v0

    goto :goto_84

    :catch_83
    move-exception v0

    .line 233
    :goto_84
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 234
    throw v0
.end method

.method public createCommitSnapshot()V
    .registers 1

    .line 544
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->saveStatInformation()V

    return-void
.end method

.method public getCommitLastModified()J
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 516
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commitSnapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified()J

    move-result-wide v0

    return-wide v0
.end method

.method public getCommitLastModifiedInstant()Ljava/time/Instant;
    .registers 2

    .line 525
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commitSnapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModifiedInstant()Ljava/time/Instant;

    move-result-object v0

    return-object v0
.end method

.method public getCommitSnapshot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
    .registers 2

    .line 534
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commitSnapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .registers 6

    .line 306
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->requireLock()V

    .line 308
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->written:Z

    if-nez v0, :cond_11

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->os:Ljava/io/FileOutputStream;

    if-nez v0, :cond_11

    .line 313
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;-><init>(Lorg/eclipse/jgit/internal/storage/file/LockFile;)V

    return-object v0

    .line 309
    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 310
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->lockStreamMultiple:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 309
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method isLocked()Z
    .registers 2

    .line 179
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->haveLck:Z

    return v0
.end method

.method public lock()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->haveLck:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_39

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/FileUtils;->mkdirs(Ljava/io/File;Z)V

    .line 142
    :try_start_f
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/util/FS;->createNewFileAtomic(Ljava/io/File;)Lorg/eclipse/jgit/util/FS$LockToken;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->token:Lorg/eclipse/jgit/util/FS$LockToken;
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_19} :catch_2a

    .line 147
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS$LockToken;->isCreated()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 149
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->haveLck:Z

    .line 150
    iput-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->isAppend:Z

    .line 151
    iput-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->written:Z

    goto :goto_29

    .line 153
    :cond_26
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->closeToken()V

    :goto_29
    return v0

    :catch_2a
    move-exception v0

    .line 144
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/LockFile;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->failedCreateLockFile:Ljava/lang/String;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    invoke-interface {v1, v2, v3, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 145
    throw v0

    .line 137
    :cond_39
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 138
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->lockAlreadyHeld:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    aput-object v4, v2, v1

    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 137
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public lockForAppend()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 171
    :cond_8
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->copyCurrentContent()V

    const/4 v0, 0x1

    .line 172
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->isAppend:Z

    .line 173
    iput-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->written:Z

    return v0
.end method

.method requireLock()V
    .registers 6

    .line 378
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->haveLck:Z

    if-eqz v0, :cond_5

    return-void

    .line 379
    :cond_5
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 380
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->lockOnNotHeld:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setFSync(Z)V
    .registers 2

    .line 429
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->fsync:Z

    return-void
.end method

.method public setNeedSnapshot(Z)V
    .registers 2

    .line 404
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->needSnapshot:Z

    return-void
.end method

.method public setNeedSnapshotNoConfig(Z)V
    .registers 2

    .line 418
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->needSnapshot:Z

    .line 419
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->snapshotNoConfig:Z

    return-void
.end method

.method public setNeedStatInformation(Z)V
    .registers 2

    .line 393
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->setNeedSnapshot(Z)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LockFile["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", haveLck="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->haveLck:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public unlock()V
    .registers 8

    .line 553
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->os:Ljava/io/FileOutputStream;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_23

    .line 555
    :try_start_6
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_9} :catch_a

    goto :goto_20

    :catch_a
    move-exception v0

    .line 557
    sget-object v3, Lorg/eclipse/jgit/internal/storage/file/LockFile;->LOG:Lorg/slf4j/Logger;

    .line 558
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->unlockLockFileFailed:Ljava/lang/String;

    new-array v5, v1, [Ljava/lang/Object;

    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    aput-object v6, v5, v2

    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 557
    invoke-interface {v3, v4, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_20
    const/4 v0, 0x0

    .line 560
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->os:Ljava/io/FileOutputStream;

    .line 563
    :cond_23
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->haveLck:Z

    if-eqz v0, :cond_50

    .line 564
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->haveLck:Z

    .line 566
    :try_start_29
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    const/4 v3, 0x2

    invoke-static {v0, v3}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2f} :catch_35
    .catchall {:try_start_29 .. :try_end_2f} :catchall_33

    .line 571
    :goto_2f
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->closeToken()V

    goto :goto_50

    :catchall_33
    move-exception v0

    goto :goto_4c

    :catch_35
    move-exception v0

    .line 568
    :try_start_36
    sget-object v3, Lorg/eclipse/jgit/internal/storage/file/LockFile;->LOG:Lorg/slf4j/Logger;

    .line 569
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->unlockLockFileFailed:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    aput-object v5, v1, v2

    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 568
    invoke-interface {v3, v1, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4b
    .catchall {:try_start_36 .. :try_end_4b} :catchall_33

    goto :goto_2f

    .line 571
    :goto_4c
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->closeToken()V

    .line 572
    throw v0

    .line 574
    :cond_50
    :goto_50
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->isAppend:Z

    .line 575
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->written:Z

    return-void
.end method

.method public waitForStatChange()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 445
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v0

    .line 446
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v1

    .line 447
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/util/FS;->getFileStoreAttributes(Ljava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    move-result-object v2

    .line 448
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getFsTimestampResolution()Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Duration;->toNanos()J

    move-result-wide v2

    .line 449
    :goto_1e
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->equals(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)Z

    move-result v4

    if-nez v4, :cond_25

    return-void

    .line 450
    :cond_25
    sget-object v4, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v4, v2, v3}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    .line 452
    :try_start_2a
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    .line 453
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/attribute/FileTime;->from(Ljava/time/Instant;)Ljava/nio/file/attribute/FileTime;

    move-result-object v5

    .line 452
    invoke-static {v4, v5}, Ljava/nio/file/Files;->setLastModifiedTime(Ljava/nio/file/Path;Ljava/nio/file/attribute/FileTime;)Ljava/nio/file/Path;
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_3b} :catch_3c

    goto :goto_3f

    .line 455
    :catch_3c
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->waitUntilNotRacy()V

    .line 457
    :goto_3f
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lck:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v1

    goto :goto_1e
.end method

.method public write(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x29

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 253
    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo([BI)V

    const/16 p1, 0x28

    const/16 v1, 0xa

    aput-byte v1, v0, p1

    .line 255
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write([B)V

    return-void
.end method

.method public write([B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 273
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->requireLock()V

    const/4 v0, 0x0

    .line 274
    :try_start_4
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getStream()Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_51

    .line 275
    :try_start_8
    iget-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->written:Z

    const/4 v3, 0x1

    if-nez v2, :cond_32

    .line 279
    iget-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->fsync:Z

    if-eqz v2, :cond_27

    .line 280
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    .line 281
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 282
    :goto_19
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    if-gtz v4, :cond_23

    .line 285
    invoke-virtual {v2, v3}, Ljava/nio/channels/FileChannel;->force(Z)V

    goto :goto_2a

    .line 283
    :cond_23
    invoke-virtual {v2, p1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    goto :goto_19

    .line 287
    :cond_27
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 289
    :goto_2a
    iput-boolean v3, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->written:Z
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_49

    if-eqz v1, :cond_31

    .line 290
    :try_start_2e
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_51

    :cond_31
    return-void

    .line 276
    :cond_32
    :try_start_32
    new-instance p1, Ljava/io/IOException;

    .line 277
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->lockStreamClosed:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->ref:Ljava/io/File;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 276
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_49
    .catchall {:try_start_32 .. :try_end_49} :catchall_49

    :catchall_49
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_50

    .line 290
    :try_start_4d
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    :cond_50
    throw v0
    :try_end_51
    .catchall {:try_start_4d .. :try_end_51} :catchall_51

    :catchall_51
    move-exception p1

    if-eqz v0, :cond_5a

    if-eq v0, p1, :cond_59

    :try_start_56
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_59
    move-object p1, v0

    :cond_5a
    throw p1
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_5b} :catch_5f
    .catch Ljava/lang/RuntimeException; {:try_start_56 .. :try_end_5b} :catch_5d
    .catch Ljava/lang/Error; {:try_start_56 .. :try_end_5b} :catch_5b

    :catch_5b
    move-exception p1

    goto :goto_60

    :catch_5d
    move-exception p1

    goto :goto_60

    :catch_5f
    move-exception p1

    .line 291
    :goto_60
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 292
    throw p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.LockFile.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.LockFile$1)
.class Lorg/eclipse/jgit/internal/storage/file/LockFile$1;
.super Ljava/io/OutputStream;
.source "LockFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/LockFile;->getOutputStream()Ljava/io/OutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private closed:Z

.field private out:Ljava/io/OutputStream;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/LockFile;)V
    .registers 2

    .line 313
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method

.method private get()Ljava/io/OutputStream;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 320
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$0(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Z

    move-result v0

    if-nez v0, :cond_39

    .line 324
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->out:Ljava/io/OutputStream;

    if-nez v0, :cond_36

    .line 325
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$2(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Ljava/io/FileOutputStream;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$3(Lorg/eclipse/jgit/internal/storage/file/LockFile;Ljava/io/FileOutputStream;)V

    .line 326
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$4(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 327
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$5(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Ljava/io/FileOutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/channels/Channels;->newOutputStream(Ljava/nio/channels/WritableByteChannel;)Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->out:Ljava/io/OutputStream;

    goto :goto_36

    .line 329
    :cond_2e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$5(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Ljava/io/FileOutputStream;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->out:Ljava/io/OutputStream;

    .line 332
    :cond_36
    :goto_36
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->out:Ljava/io/OutputStream;

    return-object v0

    .line 321
    :cond_39
    new-instance v0, Ljava/io/IOException;

    .line 322
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->lockStreamMultiple:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$1(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Ljava/io/File;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 321
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 352
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->closed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 355
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->closed:Z

    .line 357
    :try_start_8
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$0(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Z

    move-result v1

    if-nez v1, :cond_3a

    .line 361
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->out:Ljava/io/OutputStream;

    if-eqz v1, :cond_34

    .line 362
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$4(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 363
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$5(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Ljava/io/FileOutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 365
    :cond_29
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 366
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$3(Lorg/eclipse/jgit/internal/storage/file/LockFile;Ljava/io/FileOutputStream;)V

    .line 368
    :cond_34
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$6(Lorg/eclipse/jgit/internal/storage/file/LockFile;Z)V

    return-void

    .line 358
    :cond_3a
    new-instance v1, Ljava/io/IOException;

    .line 359
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->lockStreamClosed:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->access$1(Lorg/eclipse/jgit/internal/storage/file/LockFile;)Ljava/io/File;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v0, v4

    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 358
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_55} :catch_59
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_55} :catch_57
    .catch Ljava/lang/Error; {:try_start_8 .. :try_end_55} :catch_55

    :catch_55
    move-exception v0

    goto :goto_5a

    :catch_57
    move-exception v0

    goto :goto_5a

    :catch_59
    move-exception v0

    .line 370
    :goto_5a
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 371
    throw v0
.end method

.method public write(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 347
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->get()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method public write([B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 342
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->get()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LockFile$1;->get()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.LockFile$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.LockFile$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/LockFile$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/io/FilenameFilter;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 3

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lambda$0(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
