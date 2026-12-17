###### Class org.eclipse.jgit.util.SystemReader (org.eclipse.jgit.util.SystemReader)
.class public abstract Lorg/eclipse/jgit/util/SystemReader;
.super Ljava/lang/Object;
.source "SystemReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/SystemReader$Default;
    }
.end annotation


# static fields
.field private static final DEFAULT:Lorg/eclipse/jgit/util/SystemReader;

.field private static volatile INSTANCE:Lorg/eclipse/jgit/util/SystemReader;

.field private static final LOG:Lorg/slf4j/Logger;

.field private static volatile isMacOS:Ljava/lang/Boolean;

.field private static volatile isWindows:Ljava/lang/Boolean;


# instance fields
.field private jgitConfig:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/eclipse/jgit/storage/file/FileBasedConfig;",
            ">;"
        }
    .end annotation
.end field

.field private platformChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

.field private systemConfig:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/eclipse/jgit/storage/file/FileBasedConfig;",
            ">;"
        }
    .end annotation
.end field

.field private userConfig:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/eclipse/jgit/storage/file/FileBasedConfig;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 55
    const-class v0, Lorg/eclipse/jgit/util/SystemReader;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 54
    sput-object v0, Lorg/eclipse/jgit/util/SystemReader;->LOG:Lorg/slf4j/Logger;

    .line 64
    new-instance v0, Lorg/eclipse/jgit/util/SystemReader$Default;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/SystemReader$Default;-><init>(Lorg/eclipse/jgit/util/SystemReader$Default;)V

    .line 65
    invoke-direct {v0}, Lorg/eclipse/jgit/util/SystemReader;->init()V

    .line 66
    sput-object v0, Lorg/eclipse/jgit/util/SystemReader;->DEFAULT:Lorg/eclipse/jgit/util/SystemReader;

    .line 164
    sput-object v0, Lorg/eclipse/jgit/util/SystemReader;->INSTANCE:Lorg/eclipse/jgit/util/SystemReader;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->systemConfig:Ljava/util/concurrent/atomic/AtomicReference;

    .line 197
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->userConfig:Ljava/util/concurrent/atomic/AtomicReference;

    .line 199
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->jgitConfig:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method static synthetic access$0()Lorg/slf4j/Logger;
    .registers 1

    .line 54
    sget-object v0, Lorg/eclipse/jgit/util/SystemReader;->LOG:Lorg/slf4j/Logger;

    return-object v0
.end method

.method public static getInstance()Lorg/eclipse/jgit/util/SystemReader;
    .registers 1

    .line 172
    sget-object v0, Lorg/eclipse/jgit/util/SystemReader;->INSTANCE:Lorg/eclipse/jgit/util/SystemReader;

    return-object v0
.end method

.method private getOsName()Ljava/lang/String;
    .registers 2

    .line 514
    new-instance v0, Lorg/eclipse/jgit/util/SystemReader$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/util/SystemReader$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/util/SystemReader;)V

    .line 513
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private init()V
    .registers 2

    .line 204
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->platformChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    if-nez v0, :cond_7

    .line 205
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/SystemReader;->setPlatformChecker()V

    :cond_7
    return-void
.end method

.method public static setInstance(Lorg/eclipse/jgit/util/SystemReader;)V
    .registers 2

    const/4 v0, 0x0

    .line 183
    sput-object v0, Lorg/eclipse/jgit/util/SystemReader;->isMacOS:Ljava/lang/Boolean;

    .line 184
    sput-object v0, Lorg/eclipse/jgit/util/SystemReader;->isWindows:Ljava/lang/Boolean;

    if-nez p0, :cond_c

    .line 186
    sget-object p0, Lorg/eclipse/jgit/util/SystemReader;->DEFAULT:Lorg/eclipse/jgit/util/SystemReader;

    sput-object p0, Lorg/eclipse/jgit/util/SystemReader;->INSTANCE:Lorg/eclipse/jgit/util/SystemReader;

    goto :goto_11

    .line 188
    :cond_c
    invoke-direct {p0}, Lorg/eclipse/jgit/util/SystemReader;->init()V

    .line 189
    sput-object p0, Lorg/eclipse/jgit/util/SystemReader;->INSTANCE:Lorg/eclipse/jgit/util/SystemReader;

    :goto_11
    return-void
.end method

.method private updateAll(Lorg/eclipse/jgit/lib/Config;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 385
    :cond_3
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Config;->getBaseConfig()Lorg/eclipse/jgit/lib/Config;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/SystemReader;->updateAll(Lorg/eclipse/jgit/lib/Config;)V

    .line 386
    instance-of v0, p1, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    if-eqz v0, :cond_20

    .line 387
    check-cast p1, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    .line 388
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->isOutdated()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 389
    sget-object v0, Lorg/eclipse/jgit/util/SystemReader;->LOG:Lorg/slf4j/Logger;

    const-string v1, "loading config {}"

    invoke-interface {v0, v1, p1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    .line 390
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->load()V

    :cond_20
    return-void
.end method


# virtual methods
.method public checkPath(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 528
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->platformChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPath(Ljava/lang/String;)V

    return-void
.end method

.method public checkPath([B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 543
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->platformChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    const/4 v1, 0x0

    array-length v2, p1

    invoke-virtual {v0, p1, v1, v2}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPath([BII)V

    return-void
.end method

.method public getClock()Lorg/eclipse/jgit/util/time/MonotonicClock;
    .registers 2

    .line 409
    new-instance v0, Lorg/eclipse/jgit/util/time/MonotonicSystemClock;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/time/MonotonicSystemClock;-><init>()V

    return-object v0
.end method

.method public abstract getCurrentTime()J
.end method

.method public getDateTimeInstance(II)Ljava/text/DateFormat;
    .registers 3

    .line 482
    invoke-static {p1, p2}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object p1

    return-object p1
.end method

.method public abstract getHostname()Ljava/lang/String;
.end method

.method public getJGitConfig()Lorg/eclipse/jgit/lib/StoredConfig;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 335
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->jgitConfig:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    if-nez v0, :cond_1e

    .line 337
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->jgitConfig:Ljava/util/concurrent/atomic/AtomicReference;

    .line 338
    sget-object v1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lorg/eclipse/jgit/util/SystemReader;->openJGitConfig(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v1

    .line 337
    invoke-static {v0, v2, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 339
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->jgitConfig:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    .line 341
    :cond_1e
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/SystemReader;->updateAll(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method public getLocale()Ljava/util/Locale;
    .registers 2

    .line 438
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method public abstract getProperty(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public getSimpleDateFormat(Ljava/lang/String;)Ljava/text/SimpleDateFormat;
    .registers 3

    .line 451
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getSimpleDateFormat(Ljava/lang/String;Ljava/util/Locale;)Ljava/text/SimpleDateFormat;
    .registers 4

    .line 466
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p1, p2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    return-object v0
.end method

.method public getSystemConfig()Lorg/eclipse/jgit/lib/StoredConfig;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 360
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->systemConfig:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    if-nez v0, :cond_22

    .line 362
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->systemConfig:Ljava/util/concurrent/atomic/AtomicReference;

    .line 363
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/SystemReader;->getJGitConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/util/SystemReader;->openSystemConfig(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v1

    const/4 v2, 0x0

    .line 362
    invoke-static {v0, v2, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 364
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->systemConfig:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    .line 366
    :cond_22
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/SystemReader;->updateAll(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method public getTimeZone()Ljava/util/TimeZone;
    .registers 2

    .line 428
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    return-object v0
.end method

.method public abstract getTimezone(J)I
.end method

.method public getUserConfig()Lorg/eclipse/jgit/lib/StoredConfig;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 308
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->userConfig:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    if-nez v0, :cond_22

    .line 310
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->userConfig:Ljava/util/concurrent/atomic/AtomicReference;

    .line 311
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/SystemReader;->getSystemConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/util/SystemReader;->openUserConfig(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v1

    const/4 v2, 0x0

    .line 310
    invoke-static {v0, v2, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 312
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->userConfig:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    .line 316
    :cond_22
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/SystemReader;->updateAll(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method public abstract getenv(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public isMacOS()Z
    .registers 3

    .line 504
    sget-object v0, Lorg/eclipse/jgit/util/SystemReader;->isMacOS:Ljava/lang/Boolean;

    if-nez v0, :cond_21

    .line 505
    invoke-direct {p0}, Lorg/eclipse/jgit/util/SystemReader;->getOsName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Mac OS X"

    .line 507
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "Darwin"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x1

    .line 506
    :goto_1b
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/SystemReader;->isMacOS:Ljava/lang/Boolean;

    .line 509
    :cond_21
    sget-object v0, Lorg/eclipse/jgit/util/SystemReader;->isMacOS:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isWindows()Z
    .registers 3

    .line 491
    sget-object v0, Lorg/eclipse/jgit/util/SystemReader;->isWindows:Ljava/lang/Boolean;

    if-nez v0, :cond_14

    .line 492
    invoke-direct {p0}, Lorg/eclipse/jgit/util/SystemReader;->getOsName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Windows"

    .line 493
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/SystemReader;->isWindows:Ljava/lang/Boolean;

    .line 495
    :cond_14
    sget-object v0, Lorg/eclipse/jgit/util/SystemReader;->isWindows:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method synthetic lambda$0$org-eclipse-jgit-util-SystemReader()Ljava/lang/String;
    .registers 2

    const-string v0, "os.name"

    .line 514
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/SystemReader;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract openJGitConfig(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/storage/file/FileBasedConfig;
.end method

.method public abstract openSystemConfig(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/storage/file/FileBasedConfig;
.end method

.method public abstract openUserConfig(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/storage/file/FileBasedConfig;
.end method

.method protected final setPlatformChecker()V
    .registers 3

    .line 214
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;-><init>()V

    .line 215
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/SystemReader;->isWindows()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->setSafeForWindows(Z)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object v0

    .line 216
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/SystemReader;->isMacOS()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->setSafeForMacOS(Z)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object v0

    .line 214
    iput-object v0, p0, Lorg/eclipse/jgit/util/SystemReader;->platformChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    return-void
.end method

###### Class org.eclipse.jgit.util.SystemReader.Default (org.eclipse.jgit.util.SystemReader$Default)
.class Lorg/eclipse/jgit/util/SystemReader$Default;
.super Lorg/eclipse/jgit/util/SystemReader;
.source "SystemReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/SystemReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Default"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private volatile hostname:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 69
    const-class v0, Lorg/eclipse/jgit/util/SystemReader;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Lorg/eclipse/jgit/util/SystemReader;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/util/SystemReader$Default;)V
    .registers 2

    .line 69
    invoke-direct {p0}, Lorg/eclipse/jgit/util/SystemReader$Default;-><init>()V

    return-void
.end method

.method private getXDGConfigHome(Lorg/eclipse/jgit/util/FS;)Ljava/nio/file/Path;
    .registers 5

    const-string v0, "XDG_CONFIG_HOME"

    .line 112
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/SystemReader$Default;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 113
    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 114
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS;->userHome()Ljava/io/File;

    move-result-object p1

    const-string v1, ".config"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :cond_1b
    const/4 p1, 0x0

    :try_start_1c
    new-array p1, p1, [Ljava/lang/String;

    .line 118
    invoke-static {v0, p1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1
    :try_end_22
    .catch Ljava/nio/file/InvalidPathException; {:try_start_1c .. :try_end_22} :catch_23

    return-object p1

    :catch_23
    move-exception p1

    .line 120
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->access$0()Lorg/slf4j/Logger;

    move-result-object v1

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->logXDGConfigHomeInvalid:Ljava/lang/String;

    invoke-interface {v1, v2, v0, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public getCurrentTime()J
    .registers 3

    .line 155
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getHostname()Ljava/lang/String;
    .registers 2

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader$Default;->hostname:Ljava/lang/String;

    if-nez v0, :cond_13

    .line 142
    :try_start_4
    invoke-static {}, Ljava/net/InetAddress;->getLocalHost()Ljava/net/InetAddress;

    move-result-object v0

    .line 143
    invoke-virtual {v0}, Ljava/net/InetAddress;->getCanonicalHostName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/SystemReader$Default;->hostname:Ljava/lang/String;
    :try_end_e
    .catch Ljava/net/UnknownHostException; {:try_start_4 .. :try_end_e} :catch_f

    goto :goto_13

    :catch_f
    const-string v0, "localhost"

    .line 146
    iput-object v0, p0, Lorg/eclipse/jgit/util/SystemReader$Default;->hostname:Ljava/lang/String;

    .line 150
    :cond_13
    :goto_13
    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader$Default;->hostname:Ljava/lang/String;

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 79
    invoke-static {p1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTimezone(J)I
    .registers 4

    .line 160
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/SystemReader$Default;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/util/TimeZone;->getOffset(J)I

    move-result p1

    const p2, 0xea60

    div-int/2addr p1, p2

    return p1
.end method

.method public getenv(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 74
    invoke-static {p1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public openJGitConfig(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/storage/file/FileBasedConfig;
    .registers 7

    .line 128
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/util/SystemReader$Default;->getXDGConfigHome(Lorg/eclipse/jgit/util/FS;)Ljava/nio/file/Path;

    move-result-object v0

    if-eqz v0, :cond_1c

    const-string v1, "jgit"

    .line 130
    invoke-interface {v0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    const-string v1, "config"

    .line 131
    invoke-interface {v0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    .line 132
    new-instance v1, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {v1, p1, v0, p2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-object v1

    .line 134
    :cond_1c
    new-instance v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    .line 135
    new-instance v1, Ljava/io/File;

    invoke-virtual {p2}, Lorg/eclipse/jgit/util/FS;->userHome()Ljava/io/File;

    move-result-object v2

    const-string v3, ".jgitconfig"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 134
    invoke-direct {v0, p1, v1, p2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-object v0
.end method

.method public openSystemConfig(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/storage/file/FileBasedConfig;
    .registers 5

    const-string v0, "GIT_CONFIG_NOSYSTEM"

    .line 85
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/SystemReader$Default;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 86
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/FS;->getGitSystemConfig()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 88
    new-instance v1, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    invoke-direct {v1, p1, v0, p2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-object v1

    .line 91
    :cond_18
    new-instance v0, Lorg/eclipse/jgit/util/SystemReader$Default$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1, p2}, Lorg/eclipse/jgit/util/SystemReader$Default$1;-><init>(Lorg/eclipse/jgit/util/SystemReader$Default;Lorg/eclipse/jgit/lib/Config;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-object v0
.end method

.method public openUserConfig(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/storage/file/FileBasedConfig;
    .registers 7

    .line 107
    new-instance v0, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p2}, Lorg/eclipse/jgit/util/FS;->userHome()Ljava/io/File;

    move-result-object v2

    const-string v3, ".gitconfig"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, p1, v1, p2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.util.SystemReader.Default.AnonymousClass1 (org.eclipse.jgit.util.SystemReader$Default$1)
.class Lorg/eclipse/jgit/util/SystemReader$Default$1;
.super Lorg/eclipse/jgit/storage/file/FileBasedConfig;
.source "SystemReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/util/SystemReader$Default;->openSystemConfig(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/storage/file/FileBasedConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/util/SystemReader$Default;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/SystemReader$Default;Lorg/eclipse/jgit/lib/Config;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V
    .registers 5

    .line 91
    iput-object p1, p0, Lorg/eclipse/jgit/util/SystemReader$Default$1;->this$1:Lorg/eclipse/jgit/util/SystemReader$Default;

    invoke-direct {p0, p2, p3, p4}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-void
.end method


# virtual methods
.method public isOutdated()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public load()V
    .registers 1

    return-void
.end method

###### Class org.eclipse.jgit.util.SystemReader$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.SystemReader$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/SystemReader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/security/PrivilegedAction;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/util/SystemReader;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/util/SystemReader;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/util/SystemReader$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/util/SystemReader;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/util/SystemReader$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/util/SystemReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->lambda$0$org-eclipse-jgit-util-SystemReader()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
