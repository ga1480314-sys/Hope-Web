###### Class org.eclipse.jgit.util.FS_POSIX (org.eclipse.jgit.util.FS_POSIX)
.class public Lorg/eclipse/jgit/util/FS_POSIX;
.super Lorg/eclipse/jgit/util/FS;
.source "FS_POSIX.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;
    }
.end annotation


# static fields
.field private static final CAN_HARD_LINK:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/nio/file/FileStore;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_GIT_LOCATION:Ljava/lang/String; = "/usr/bin/git"

.field private static final DEFAULT_UMASK:I = 0x12

.field private static final LOG:Lorg/slf4j/Logger;


# instance fields
.field private volatile supportsAtomicFileCreation:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

.field private volatile umask:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 55
    const-class v0, Lorg/eclipse/jgit/util/FS_POSIX;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/FS_POSIX;->LOG:Lorg/slf4j/Logger;

    .line 62
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/FS_POSIX;->CAN_HARD_LINK:Ljava/util/Map;

    return-void
.end method

.method protected constructor <init>()V
    .registers 2

    .line 73
    invoke-direct {p0}, Lorg/eclipse/jgit/util/FS;-><init>()V

    const/4 v0, -0x1

    .line 60
    iput v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->umask:I

    .line 64
    sget-object v0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->UNDEFINED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->supportsAtomicFileCreation:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/util/FS;)V
    .registers 3

    .line 83
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/FS;-><init>(Lorg/eclipse/jgit/util/FS;)V

    const/4 v0, -0x1

    .line 60
    iput v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->umask:I

    .line 64
    sget-object v0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->UNDEFINED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->supportsAtomicFileCreation:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    .line 84
    instance-of v0, p1, Lorg/eclipse/jgit/util/FS_POSIX;

    if-eqz v0, :cond_14

    .line 85
    check-cast p1, Lorg/eclipse/jgit/util/FS_POSIX;

    iget p1, p1, Lorg/eclipse/jgit/util/FS_POSIX;->umask:I

    iput p1, p0, Lorg/eclipse/jgit/util/FS_POSIX;->umask:I

    :cond_14
    return-void
.end method

.method private static apply(Ljava/util/Set;ILjava/nio/file/attribute/PosixFilePermission;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;I",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            "I)V"
        }
    .end annotation

    and-int/2addr p1, p3

    if-nez p1, :cond_7

    .line 242
    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 245
    :cond_7
    invoke-interface {p0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :goto_a
    return-void
.end method

.method static synthetic lambda$0(Ljava/nio/file/FileStore;)Ljava/lang/Boolean;
    .registers 1

    .line 369
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic lambda$1(Ljava/nio/file/FileStore;)Ljava/lang/Boolean;
    .registers 1

    .line 443
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0
.end method

.method private static readUmask()I
    .registers 7

    const/16 v0, 0x12

    .line 118
    :try_start_2
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const-string v2, "sh"

    const-string v3, "-c"

    const-string v4, "umask"

    .line 119
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 118
    invoke-virtual {v1, v2, v3, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;

    move-result-object v1
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_15} :catch_5d

    .line 121
    :try_start_15
    new-instance v2, Ljava/io/BufferedReader;

    .line 122
    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 123
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-virtual {v6}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v6

    .line 122
    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 121
    invoke-direct {v2, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_53

    .line 124
    :try_start_2b
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I

    move-result v1

    if-nez v1, :cond_49

    .line 125
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_49

    const-string v4, "0?\\d{3}"

    .line 126
    invoke-virtual {v1, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_49

    const/16 v4, 0x8

    .line 127
    invoke-static {v1, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_45
    .catchall {:try_start_2b .. :try_end_45} :catchall_4d

    .line 131
    :try_start_45
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    return v1

    :cond_49
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    return v0

    :catchall_4d
    move-exception v1

    move-object v3, v1

    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    throw v3
    :try_end_53
    .catchall {:try_start_45 .. :try_end_53} :catchall_53

    :catchall_53
    move-exception v1

    if-eqz v3, :cond_5c

    if-eq v3, v1, :cond_5b

    :try_start_58
    invoke-virtual {v3, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5b
    move-object v1, v3

    :cond_5c
    throw v1
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_5d} :catch_5d

    :catch_5d
    return v0
.end method

.method private static token(ZLjava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$LockToken;
    .registers 3
    .param p1    # Ljava/nio/file/Path;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_15

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    .line 466
    invoke-static {p1, v0}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 467
    new-instance v0, Lorg/eclipse/jgit/util/FS$LockToken;

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/util/FS$LockToken;-><init>(ZLjava/util/Optional;)V

    goto :goto_1e

    .line 468
    :cond_15
    new-instance v0, Lorg/eclipse/jgit/util/FS$LockToken;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/util/FS$LockToken;-><init>(ZLjava/util/Optional;)V

    :goto_1e
    return-object v0
.end method

.method private umask()I
    .registers 3

    .line 107
    iget v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->umask:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_b

    .line 109
    invoke-static {}, Lorg/eclipse/jgit/util/FS_POSIX;->readUmask()I

    move-result v0

    .line 110
    iput v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->umask:I

    :cond_b
    return v0
.end method

.method private static uniqueLinkPath(Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 472
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    .line 473
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, "."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 474
    invoke-virtual {v0}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 475
    invoke-virtual {v0}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 473
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public canExecute(Ljava/io/File;)Z
    .registers 2

    .line 205
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->canExecute(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public createNewFile(Ljava/io/File;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 353
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 356
    :cond_8
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS_POSIX;->supportsAtomicCreateNewFile()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    return v2

    .line 359
    :cond_10
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    .line 363
    :try_start_14
    invoke-static {v0}, Ljava/nio/file/Files;->getFileStore(Ljava/nio/file/Path;)Ljava/nio/file/FileStore;

    move-result-object v3
    :try_end_18
    .catch Ljava/lang/SecurityException; {:try_start_14 .. :try_end_18} :catch_a2

    const/4 v4, 0x0

    .line 368
    :try_start_19
    sget-object v5, Lorg/eclipse/jgit/util/FS_POSIX;->CAN_HARD_LINK:Ljava/util/Map;

    .line 369
    new-instance v6, Lorg/eclipse/jgit/util/FS_POSIX$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lorg/eclipse/jgit/util/FS_POSIX$$ExternalSyntheticLambda0;-><init>()V

    .line 368
    invoke-interface {v5, v3, v6}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    .line 370
    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v7, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2f

    return v2

    .line 374
    :cond_2f
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v6, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, ".lnk"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v6, v1, [Ljava/lang/String;

    invoke-static {p1, v6}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    .line 373
    invoke-static {p1, v0}, Ljava/nio/file/Files;->createLink(Ljava/nio/file/Path;Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object v4

    const-string p1, "unix:nlink"

    new-array v6, v1, [Ljava/nio/file/LinkOption;

    .line 376
    invoke-static {v0, p1, v6}, Ljava/nio/file/Files;->getAttribute(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/LinkOption;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 378
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x2

    if-le v6, v7, :cond_7c

    .line 379
    sget-object v5, Lorg/eclipse/jgit/util/FS_POSIX;->LOG:Lorg/slf4j/Logger;

    .line 380
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->failedAtomicFileCreation:Ljava/lang/String;

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v0, v7, v1

    aput-object p1, v7, v2

    .line 379
    invoke-static {v6, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v5, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V
    :try_end_76
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_19 .. :try_end_76} :catch_8f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_76} :catch_8f
    .catchall {:try_start_19 .. :try_end_76} :catchall_8d

    if-eqz v4, :cond_7b

    .line 392
    invoke-static {v4}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_7b
    return v1

    .line 383
    :cond_7c
    :try_start_7c
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ge p1, v7, :cond_87

    .line 384
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v5, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_87
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_7c .. :try_end_87} :catch_8f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7c .. :try_end_87} :catch_8f
    .catchall {:try_start_7c .. :try_end_87} :catchall_8d

    :cond_87
    if-eqz v4, :cond_8c

    .line 392
    invoke-static {v4}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_8c
    return v2

    :catchall_8d
    move-exception p1

    goto :goto_9c

    .line 388
    :catch_8f
    :try_start_8f
    sget-object p1, Lorg/eclipse/jgit/util/FS_POSIX;->CAN_HARD_LINK:Ljava/util/Map;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_96
    .catchall {:try_start_8f .. :try_end_96} :catchall_8d

    if-eqz v4, :cond_9b

    .line 392
    invoke-static {v4}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_9b
    return v2

    :goto_9c
    if-eqz v4, :cond_a1

    invoke-static {v4}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    .line 394
    :cond_a1
    throw p1

    :catch_a2
    return v2
.end method

.method public createNewFileAtomic(Ljava/io/File;)Lorg/eclipse/jgit/util/FS$LockToken;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 426
    :try_start_2
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v3, v1, [Ljava/nio/file/attribute/FileAttribute;

    .line 427
    invoke-static {v2, v3}, Ljava/nio/file/Files;->createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    :try_end_b
    .catch Ljava/nio/file/FileAlreadyExistsException; {:try_start_2 .. :try_end_b} :catch_8f
    .catch Ljava/nio/file/InvalidPathException; {:try_start_2 .. :try_end_b} :catch_8f

    .line 431
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS_POSIX;->supportsAtomicCreateNewFile()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_17

    .line 432
    invoke-static {v4, v0}, Lorg/eclipse/jgit/util/FS_POSIX;->token(ZLjava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$LockToken;

    move-result-object p1

    return-object p1

    .line 437
    :cond_17
    :try_start_17
    invoke-static {v2}, Ljava/nio/file/Files;->getFileStore(Ljava/nio/file/Path;)Ljava/nio/file/FileStore;

    move-result-object v3
    :try_end_1b
    .catch Ljava/lang/SecurityException; {:try_start_17 .. :try_end_1b} :catch_8a

    .line 442
    :try_start_1b
    sget-object v5, Lorg/eclipse/jgit/util/FS_POSIX;->CAN_HARD_LINK:Ljava/util/Map;

    .line 443
    new-instance v6, Lorg/eclipse/jgit/util/FS_POSIX$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lorg/eclipse/jgit/util/FS_POSIX$$ExternalSyntheticLambda1;-><init>()V

    .line 442
    invoke-interface {v5, v3, v6}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    .line 444
    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v7, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_35

    .line 445
    invoke-static {v4, v0}, Lorg/eclipse/jgit/util/FS_POSIX;->token(ZLjava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$LockToken;

    move-result-object p1

    return-object p1

    .line 447
    :cond_35
    invoke-static {p1}, Lorg/eclipse/jgit/util/FS_POSIX;->uniqueLinkPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    new-array v6, v1, [Ljava/lang/String;

    invoke-static {p1, v6}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1, v2}, Ljava/nio/file/Files;->createLink(Ljava/nio/file/Path;Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object v0

    const-string p1, "unix:nlink"

    new-array v6, v1, [Ljava/nio/file/LinkOption;

    .line 448
    invoke-static {v2, p1, v6}, Ljava/nio/file/Files;->getAttribute(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/LinkOption;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 450
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x2

    if-le v6, v7, :cond_6e

    .line 451
    sget-object v5, Lorg/eclipse/jgit/util/FS_POSIX;->LOG:Lorg/slf4j/Logger;

    .line 452
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->failedAtomicFileCreation:Ljava/lang/String;

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v1

    aput-object p1, v7, v4

    .line 451
    invoke-static {v6, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v5, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    .line 453
    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/FS_POSIX;->token(ZLjava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$LockToken;

    move-result-object p1

    return-object p1

    .line 454
    :cond_6e
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ge p1, v7, :cond_79

    .line 455
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v5, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    :cond_79
    invoke-static {v4, v0}, Lorg/eclipse/jgit/util/FS_POSIX;->token(ZLjava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$LockToken;

    move-result-object p1
    :try_end_7d
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1b .. :try_end_7d} :catch_7e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_7d} :catch_7e
    .catch Ljava/nio/file/FileSystemException; {:try_start_1b .. :try_end_7d} :catch_7e
    .catch Ljava/lang/SecurityException; {:try_start_1b .. :try_end_7d} :catch_7e

    return-object p1

    .line 460
    :catch_7e
    sget-object p1, Lorg/eclipse/jgit/util/FS_POSIX;->CAN_HARD_LINK:Ljava/util/Map;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    invoke-static {v4, v0}, Lorg/eclipse/jgit/util/FS_POSIX;->token(ZLjava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$LockToken;

    move-result-object p1

    return-object p1

    .line 439
    :catch_8a
    invoke-static {v4, v0}, Lorg/eclipse/jgit/util/FS_POSIX;->token(ZLjava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$LockToken;

    move-result-object p1

    return-object p1

    .line 429
    :catch_8f
    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/FS_POSIX;->token(ZLjava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$LockToken;

    move-result-object p1

    return-object p1
.end method

.method protected discoverGitExe()Ljava/io/File;
    .registers 8

    .line 140
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "PATH"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "git"

    .line 141
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FS_POSIX;->searchPath(Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 143
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/SystemReader;->isMacOS()Z

    move-result v2

    if-eqz v2, :cond_a8

    const-string v2, "/usr/bin/git"

    if-eqz v1, :cond_2c

    .line 145
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_69

    :cond_2c
    const-string v3, "bash"

    .line 146
    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lorg/eclipse/jgit/util/FS_POSIX;->searchPath(Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_69

    .line 151
    :try_start_38
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS_POSIX;->userHome()Ljava/io/File;

    move-result-object v0

    const-string v4, "--login"

    const-string v5, "-c"

    const-string v6, "which git"

    .line 152
    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v3

    .line 153
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v4

    .line 151
    invoke-static {v0, v3, v4}, Lorg/eclipse/jgit/util/FS_POSIX;->readPipe(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_69

    .line 155
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_5d
    .catch Lorg/eclipse/jgit/errors/CommandFailedException; {:try_start_38 .. :try_end_5d} :catch_5f

    move-object v1, v3

    goto :goto_69

    :catch_5f
    move-exception v0

    .line 158
    sget-object v3, Lorg/eclipse/jgit/util/FS_POSIX;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/CommandFailedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    :cond_69
    :goto_69
    if-eqz v1, :cond_a8

    .line 163
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a8

    const/4 v0, 0x0

    .line 169
    :try_start_76
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS_POSIX;->userHome()Ljava/io/File;

    move-result-object v2

    const-string v3, "xcode-select"

    const-string v4, "-p"

    .line 170
    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 171
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v4

    .line 169
    invoke-static {v2, v3, v4}, Lorg/eclipse/jgit/util/FS_POSIX;->readPipe(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 172
    invoke-static {v2}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_95

    goto :goto_a7

    .line 175
    :cond_95
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v2, "usr/bin/git"

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 177
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_a5
    .catch Lorg/eclipse/jgit/errors/CommandFailedException; {:try_start_76 .. :try_end_a5} :catch_a7

    if-nez v2, :cond_a8

    :catch_a7
    :goto_a7
    move-object v1, v0

    :cond_a8
    return-object v1
.end method

.method public getAttributes(Ljava/io/File;)Lorg/eclipse/jgit/util/FS$Attributes;
    .registers 2

    .line 292
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/FileUtils;->getFileAttributesPosix(Lorg/eclipse/jgit/util/FS;Ljava/io/File;)Lorg/eclipse/jgit/util/FS$Attributes;

    move-result-object p1

    return-object p1
.end method

.method public isCaseSensitive()Z
    .registers 2

    .line 193
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->isMacOS()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public newInstance()Lorg/eclipse/jgit/util/FS;
    .registers 2

    .line 92
    new-instance v0, Lorg/eclipse/jgit/util/FS_POSIX;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/util/FS_POSIX;-><init>(Lorg/eclipse/jgit/util/FS;)V

    return-object v0
.end method

.method public normalize(Ljava/io/File;)Ljava/io/File;
    .registers 2

    .line 298
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->normalize(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 304
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public retryFailedLockFileCommit()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public runHookIfPresent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;[Ljava/lang/String;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/lang/String;)Lorg/eclipse/jgit/util/ProcessResult;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/JGitInternalException;
        }
    .end annotation

    .line 273
    invoke-virtual/range {p0 .. p6}, Lorg/eclipse/jgit/util/FS_POSIX;->internalRunHookIfPresent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;[Ljava/lang/String;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/lang/String;)Lorg/eclipse/jgit/util/ProcessResult;

    move-result-object p1

    return-object p1
.end method

.method public runInShell(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/ProcessBuilder;
    .registers 6

    .line 252
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    add-int/lit8 v1, v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const-string v1, "sh"

    .line 253
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "-c"

    .line 254
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 255
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \"$@\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 256
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 258
    new-instance p1, Ljava/lang/ProcessBuilder;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 259
    invoke-virtual {p1, v0}, Ljava/lang/ProcessBuilder;->command(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    return-object p1
.end method

.method public setExecute(Ljava/io/File;Z)Z
    .registers 7

    .line 211
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/FS_POSIX;->isFile(Ljava/io/File;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    if-nez p2, :cond_f

    .line 214
    invoke-virtual {p1, v1, v1}, Ljava/io/File;->setExecutable(ZZ)Z

    move-result p1

    return p1

    .line 217
    :cond_f
    :try_start_f
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object p1

    new-array p2, v1, [Ljava/nio/file/LinkOption;

    .line 218
    invoke-static {p1, p2}, Ljava/nio/file/Files;->getPosixFilePermissions(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/util/Set;

    move-result-object p2

    .line 221
    sget-object v0, Ljava/nio/file/attribute/PosixFilePermission;->OWNER_EXECUTE:Ljava/nio/file/attribute/PosixFilePermission;

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 223
    invoke-direct {p0}, Lorg/eclipse/jgit/util/FS_POSIX;->umask()I

    move-result v0

    .line 224
    sget-object v2, Ljava/nio/file/attribute/PosixFilePermission;->GROUP_EXECUTE:Ljava/nio/file/attribute/PosixFilePermission;

    const/16 v3, 0x8

    invoke-static {p2, v0, v2, v3}, Lorg/eclipse/jgit/util/FS_POSIX;->apply(Ljava/util/Set;ILjava/nio/file/attribute/PosixFilePermission;I)V

    .line 225
    sget-object v2, Ljava/nio/file/attribute/PosixFilePermission;->OTHERS_EXECUTE:Ljava/nio/file/attribute/PosixFilePermission;

    const/4 v3, 0x1

    invoke-static {p2, v0, v2, v3}, Lorg/eclipse/jgit/util/FS_POSIX;->apply(Ljava/util/Set;ILjava/nio/file/attribute/PosixFilePermission;I)V

    .line 226
    invoke-static {p1, p2}, Ljava/nio/file/Files;->setPosixFilePermissions(Ljava/nio/file/Path;Ljava/util/Set;)Ljava/nio/file/Path;
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_32} :catch_33

    return v3

    :catch_33
    move-exception p1

    .line 231
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object p2

    const-string v0, "jgit.fs.debug"

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/util/SystemReader;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 230
    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_49

    .line 233
    sget-object p2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :cond_49
    return v1
.end method

.method public setHidden(Ljava/io/File;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public setUmask(I)V
    .registers 2

    .line 103
    iput p1, p0, Lorg/eclipse/jgit/util/FS_POSIX;->umask:I

    return-void
.end method

.method shellQuote(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 265
    sget-object v0, Lorg/eclipse/jgit/util/QuotedString;->BOURNE:Lorg/eclipse/jgit/util/QuotedString$BourneStyle;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/QuotedString$BourneStyle;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public supportsAtomicCreateNewFile()Z
    .registers 5

    .line 310
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->supportsAtomicFileCreation:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    sget-object v1, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->UNDEFINED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    if-ne v0, v1, :cond_3e

    .line 312
    :try_start_6
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getUserConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    const-string v1, "core"

    const-string v2, "supportsatomicfilecreation"

    const/4 v3, 0x0

    .line 313
    invoke-virtual {v0, v1, v3, v2}, Lorg/eclipse/jgit/lib/StoredConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 316
    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->toBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 317
    sget-object v0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->SUPPORTED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    goto :goto_24

    .line 318
    :cond_22
    sget-object v0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->NOT_SUPPORTED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    .line 316
    :goto_24
    iput-object v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->supportsAtomicFileCreation:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    goto :goto_3e

    .line 320
    :cond_27
    sget-object v0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->SUPPORTED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->supportsAtomicFileCreation:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_2b} :catch_2e
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_6 .. :try_end_2b} :catch_2c

    goto :goto_3e

    :catch_2c
    move-exception v0

    goto :goto_2f

    :catch_2e
    move-exception v0

    .line 323
    :goto_2f
    sget-object v1, Lorg/eclipse/jgit/util/FS_POSIX;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->assumeAtomicCreateNewFile:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 324
    sget-object v0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->SUPPORTED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->supportsAtomicFileCreation:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    .line 327
    :cond_3e
    :goto_3e
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS_POSIX;->supportsAtomicFileCreation:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    sget-object v1, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->SUPPORTED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    if-ne v0, v1, :cond_46

    const/4 v0, 0x1

    return v0

    :cond_46
    const/4 v0, 0x0

    return v0
.end method

.method public supportsExecute()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.util.FS_POSIX.AtomicFileCreation (org.eclipse.jgit.util.FS_POSIX$AtomicFileCreation)
.class final enum Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;
.super Ljava/lang/Enum;
.source "FS_POSIX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/FS_POSIX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "AtomicFileCreation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

.field public static final enum NOT_SUPPORTED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

.field public static final enum SUPPORTED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

.field public static final enum UNDEFINED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 67
    new-instance v0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    const-string v1, "SUPPORTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->SUPPORTED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    new-instance v1, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    const-string v3, "NOT_SUPPORTED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->NOT_SUPPORTED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    new-instance v3, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    const-string v5, "UNDEFINED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->UNDEFINED:Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 66
    sput-object v5, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->ENUM$VALUES:[Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 66
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;->ENUM$VALUES:[Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/util/FS_POSIX$AtomicFileCreation;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.util.FS_POSIX$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.FS_POSIX$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/FS_POSIX$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/nio/file/FileStore;

    invoke-static {p1}, Lorg/eclipse/jgit/util/FS_POSIX;->lambda$0(Ljava/nio/file/FileStore;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.util.FS_POSIX$$ExternalSyntheticLambda1 (org.eclipse.jgit.util.FS_POSIX$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/util/FS_POSIX$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/nio/file/FileStore;

    invoke-static {p1}, Lorg/eclipse/jgit/util/FS_POSIX;->lambda$1(Ljava/nio/file/FileStore;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
