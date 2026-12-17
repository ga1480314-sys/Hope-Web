###### Class org.eclipse.jgit.internal.storage.file.GcLog (org.eclipse.jgit.internal.storage.file.GcLog)
.class Lorg/eclipse/jgit/internal/storage/file/GcLog;
.super Ljava/lang/Object;
.source "GcLog.java"


# static fields
.field private static final LOG_EXPIRY_DEFAULT:Ljava/lang/String; = "1.day.ago"


# instance fields
.field private gcLogExpire:Ljava/time/Instant;

.field private final lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

.field private final logFile:Ljava/io/File;

.field private nonEmpty:Z

.field private final repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V
    .registers 4

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->nonEmpty:Z

    .line 52
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    .line 53
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object p1

    const-string v1, "gc.log"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->logFile:Ljava/io/File;

    .line 54
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    return-void
.end method

.method private autoGcBlockedByOldLockFile()Z
    .registers 4

    const/4 v0, 0x0

    .line 73
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->logFile:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object v1

    new-array v2, v0, [Ljava/nio/file/LinkOption;

    invoke-static {v1, v2}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    .line 74
    invoke-virtual {v1}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v1

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->getLogExpiry()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/time/Instant;->compareTo(Ljava/time/Instant;)I

    move-result v1
    :try_end_19
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_1 .. :try_end_19} :catch_2a
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_19} :catch_1f
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_19} :catch_1d

    if-lez v1, :cond_2a

    const/4 v0, 0x1

    return v0

    :catch_1d
    move-exception v0

    goto :goto_20

    :catch_1f
    move-exception v0

    .line 81
    :goto_20
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_2a
    :cond_2a
    return v0
.end method

.method private getLogExpiry()Ljava/time/Instant;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->gcLogExpire:Ljava/time/Instant;

    if-nez v0, :cond_29

    .line 59
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v0

    const-string v1, "gc"

    const-string v2, "logExpiry"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    const-string v0, "1.day.ago"

    .line 66
    :cond_17
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/SystemReader;->getLocale()Ljava/util/Locale;

    move-result-object v1

    .line 65
    invoke-static {v0, v3, v1}, Lorg/eclipse/jgit/util/GitDateParser;->parse(Ljava/lang/String;Ljava/util/Calendar;Ljava/util/Locale;)Ljava/util/Date;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Ljava/util/Date;->toInstant()Ljava/time/Instant;

    move-result-object v0

    .line 65
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->gcLogExpire:Ljava/time/Instant;

    .line 68
    :cond_29
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->gcLogExpire:Ljava/time/Instant;

    return-object v0
.end method


# virtual methods
.method commit()Z
    .registers 2

    .line 120
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->nonEmpty:Z

    if-eqz v0, :cond_b

    .line 121
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z

    move-result v0

    return v0

    .line 123
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->logFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    const/4 v0, 0x1

    return v0
.end method

.method lock()Z
    .registers 4

    .line 93
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_18

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 99
    :cond_a
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->autoGcBlockedByOldLockFile()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v1

    :cond_16
    const/4 v0, 0x1

    return v0

    :catch_18
    move-exception v0

    .line 97
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method unlock()V
    .registers 2

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return-void
.end method

.method write(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_9

    const/4 v0, 0x1

    .line 138
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->nonEmpty:Z

    .line 140
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GcLog;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write([B)V

    return-void
.end method
