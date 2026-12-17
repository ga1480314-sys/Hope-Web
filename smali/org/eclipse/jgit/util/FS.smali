###### Class org.eclipse.jgit.util.FS (org.eclipse.jgit.util.FS)
.class public abstract Lorg/eclipse/jgit/util/FS;
.super Ljava/lang/Object;
.source "FS.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/FS$Attributes;,
        Lorg/eclipse/jgit/util/FS$ExecutionResult;,
        Lorg/eclipse/jgit/util/FS$FSFactory;,
        Lorg/eclipse/jgit/util/FS$FileStoreAttributes;,
        Lorg/eclipse/jgit/util/FS$GobblerThread;,
        Lorg/eclipse/jgit/util/FS$Holder;,
        Lorg/eclipse/jgit/util/FS$LockToken;,
        Lorg/eclipse/jgit/util/FS$StreamGobbler;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field public static final DETECTED:Lorg/eclipse/jgit/util/FS;

.field private static final LOG:Lorg/slf4j/Logger;

.field protected static final NO_ENTRIES:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

.field private static final VERSION:Ljava/util/regex/Pattern;

.field private static volatile factory:Lorg/eclipse/jgit/util/FS$FSFactory;


# instance fields
.field private volatile gitSystemConfig:Lorg/eclipse/jgit/util/FS$Holder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/FS$Holder<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private volatile supportSymlinks:Ljava/lang/Boolean;

.field private volatile userHome:Lorg/eclipse/jgit/util/FS$Holder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/FS$Holder<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 89
    const-class v0, Lorg/eclipse/jgit/util/FS;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    .line 97
    sput-object v0, Lorg/eclipse/jgit/util/FS;->NO_ENTRIES:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    const-string v0, "\\s(\\d+)\\.(\\d+)\\.(\\d+)"

    .line 100
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 99
    sput-object v0, Lorg/eclipse/jgit/util/FS;->VERSION:Ljava/util/regex/Pattern;

    .line 868
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->detect()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    return-void
.end method

.method protected constructor <init>()V
    .registers 1

    .line 945
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/util/FS;)V
    .registers 3

    .line 955
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 956
    iget-object v0, p1, Lorg/eclipse/jgit/util/FS;->userHome:Lorg/eclipse/jgit/util/FS$Holder;

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS;->userHome:Lorg/eclipse/jgit/util/FS$Holder;

    .line 957
    iget-object p1, p1, Lorg/eclipse/jgit/util/FS;->gitSystemConfig:Lorg/eclipse/jgit/util/FS$Holder;

    iput-object p1, p0, Lorg/eclipse/jgit/util/FS;->gitSystemConfig:Lorg/eclipse/jgit/util/FS$Holder;

    return-void
.end method

.method static synthetic access$0()Lorg/slf4j/Logger;
    .registers 1

    .line 89
    sget-object v0, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    return-object v0
.end method

.method private defaultUserHomeImpl()Ljava/io/File;
    .registers 3

    .line 1283
    new-instance v0, Lorg/eclipse/jgit/util/FS$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/FS$$ExternalSyntheticLambda0;-><init>()V

    .line 1282
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1e

    .line 1285
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_14

    goto :goto_1e

    .line 1287
    :cond_14
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    return-object v0

    :cond_1e
    :goto_1e
    const/4 v0, 0x0

    return-object v0
.end method

.method public static detect()Lorg/eclipse/jgit/util/FS;
    .registers 1

    const/4 v0, 0x0

    .line 878
    invoke-static {v0}, Lorg/eclipse/jgit/util/FS;->detect(Ljava/lang/Boolean;)Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    return-object v0
.end method

.method public static detect(Ljava/lang/Boolean;)Lorg/eclipse/jgit/util/FS;
    .registers 2

    .line 917
    sget-object v0, Lorg/eclipse/jgit/util/FS;->factory:Lorg/eclipse/jgit/util/FS$FSFactory;

    if-nez v0, :cond_b

    .line 918
    new-instance v0, Lorg/eclipse/jgit/util/FS$FSFactory;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/FS$FSFactory;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/FS;->factory:Lorg/eclipse/jgit/util/FS$FSFactory;

    .line 920
    :cond_b
    sget-object v0, Lorg/eclipse/jgit/util/FS;->factory:Lorg/eclipse/jgit/util/FS$FSFactory;

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/util/FS$FSFactory;->detect(Ljava/lang/Boolean;)Lorg/eclipse/jgit/util/FS;

    move-result-object p0

    return-object p0
.end method

.method private detectSymlinkSupport()V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "tempsymlinktarget"

    const-string v2, ""

    .line 1007
    invoke-static {v1, v2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1008
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const-string v3, "tempsymlink"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1009
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/util/FS;->createSymLink(Ljava/io/File;Ljava/lang/String;)V

    .line 1010
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v2, p0, Lorg/eclipse/jgit/util/FS;->supportSymlinks:Ljava/lang/Boolean;

    .line 1011
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_22} :catch_27
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1 .. :try_end_22} :catch_27
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_22} :catch_27
    .catch Ljava/lang/InternalError; {:try_start_1 .. :try_end_22} :catch_27
    .catchall {:try_start_1 .. :try_end_22} :catchall_25

    if-eqz v0, :cond_3c

    goto :goto_2d

    :catchall_25
    move-exception v1

    goto :goto_3d

    .line 1014
    :catch_27
    :try_start_27
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lorg/eclipse/jgit/util/FS;->supportSymlinks:Ljava/lang/Boolean;
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_25

    if-eqz v0, :cond_3c

    .line 1018
    :goto_2d
    :try_start_2d
    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_30} :catch_31

    goto :goto_3c

    .line 1020
    :catch_31
    sget-object v1, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotDeleteFile:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3c
    :goto_3c
    return-void

    :goto_3d
    if-eqz v0, :cond_4e

    .line 1018
    :try_start_3f
    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_42} :catch_43

    goto :goto_4e

    .line 1020
    :catch_43
    sget-object v2, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotDeleteFile:Ljava/lang/String;

    invoke-interface {v2, v3, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Object;)V

    .line 1023
    :cond_4e
    :goto_4e
    throw v1
.end method

.method public static getFileStoreAttributes(Ljava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$FileStoreAttributes;
    .registers 1

    .line 935
    invoke-static {p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->get(Ljava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    move-result-object p0

    return-object p0
.end method

.method private getHooksDirectory(Lorg/eclipse/jgit/lib/Repository;)Ljava/io/File;
    .registers 6

    .line 2112
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    const-string v1, "hooksPath"

    const-string v2, "core"

    const/4 v3, 0x0

    .line 2113
    invoke-virtual {v0, v2, v3, v1}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 2116
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 2118
    :cond_15
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_1c

    goto :goto_23

    .line 2119
    :cond_1c
    new-instance v3, Ljava/io/File;

    const-string v0, "hooks"

    invoke-direct {v3, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_23
    return-object v3
.end method

.method private getRunDirectory(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 2096
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 2097
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p1

    return-object p1

    .line 2099
    :cond_b
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_4a

    goto :goto_45

    :sswitch_13
    const-string v0, "post-receive"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_40

    goto :goto_45

    :sswitch_1c
    const-string v0, "push-to-checkout"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_40

    goto :goto_45

    :sswitch_25
    const-string v0, "pre-receive"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_40

    goto :goto_45

    :sswitch_2e
    const-string v0, "post-update"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_40

    goto :goto_45

    :sswitch_37
    const-string v0, "update"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_40

    goto :goto_45

    .line 2105
    :cond_40
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p1

    return-object p1

    .line 2107
    :goto_45
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object p1

    return-object p1

    :sswitch_data_4a
    .sparse-switch
        -0x31ffc737 -> :sswitch_37
        -0x28dae96a -> :sswitch_2e
        -0x11264a47 -> :sswitch_25
        0x464ac625 -> :sswitch_1c
        0x5bf94eb6 -> :sswitch_13
    .end sparse-switch
.end method

.method static synthetic lambda$0()Ljava/lang/String;
    .registers 1

    const-string v0, "user.home"

    .line 1283
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private makeVersion(III)J
    .registers 8

    int-to-long v0, p1

    const-wide/16 v2, 0x2710

    mul-long/2addr v0, v2

    int-to-long p1, p2

    add-long/2addr v0, p1

    mul-long/2addr v0, v2

    int-to-long p1, p3

    add-long/2addr v0, p1

    return-wide v0
.end method

.method private parseVersion(Ljava/lang/String;)J
    .registers 5

    .line 1600
    sget-object v0, Lorg/eclipse/jgit/util/FS;->VERSION:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 1601
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_2c

    const/4 v0, 0x1

    .line 1604
    :try_start_d
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    .line 1605
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x3

    .line 1606
    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 1603
    invoke-direct {p0, v0, v1, p1}, Lorg/eclipse/jgit/util/FS;->makeVersion(III)J

    move-result-wide v0
    :try_end_2b
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_2b} :catch_2c

    return-wide v0

    :catch_2c
    :cond_2c
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method protected static readPipe(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CommandFailedException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 1341
    invoke-static {p0, p1, p2, v0}, Lorg/eclipse/jgit/util/FS;->readPipe(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static readPipe(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "[",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CommandFailedException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1366
    sget-object v0, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_2c

    .line 1369
    :try_start_c
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "readpipe "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1370
    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1369
    invoke-interface {v0, v6}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 1372
    :cond_2c
    new-instance v6, Ljava/lang/ProcessBuilder;

    invoke-direct {v6, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 1373
    invoke-virtual {v6, p0}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    if-eqz p3, :cond_3d

    .line 1375
    invoke-virtual {v6}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_3d} :catch_124
    .catch Ljava/security/AccessControlException; {:try_start_c .. :try_end_3d} :catch_106
    .catch Ljava/lang/SecurityException; {:try_start_c .. :try_end_3d} :catch_f0

    .line 1379
    :cond_3d
    :try_start_3d
    invoke-virtual {v6}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p3
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_41} :catch_e4
    .catch Ljava/security/AccessControlException; {:try_start_3d .. :try_end_41} :catch_106
    .catch Ljava/lang/SecurityException; {:try_start_3d .. :try_end_41} :catch_f0

    .line 1384
    :try_start_41
    invoke-virtual {p3}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 1385
    new-instance v6, Lorg/eclipse/jgit/util/FS$GobblerThread;

    invoke-direct {v6, p3, p1, p0}, Lorg/eclipse/jgit/util/FS$GobblerThread;-><init>(Ljava/lang/Process;[Ljava/lang/String;Ljava/io/File;)V

    .line 1386
    invoke-virtual {v6}, Lorg/eclipse/jgit/util/FS$GobblerThread;->start()V
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_41 .. :try_end_50} :catch_124
    .catch Ljava/security/AccessControlException; {:try_start_41 .. :try_end_50} :catch_106
    .catch Ljava/lang/SecurityException; {:try_start_41 .. :try_end_50} :catch_f0

    .line 1388
    :try_start_50
    new-instance v7, Ljava/io/BufferedReader;

    .line 1389
    new-instance v8, Ljava/io/InputStreamReader;

    invoke-virtual {p3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v8, v9, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 1388
    invoke-direct {v7, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_5e
    .catchall {:try_start_50 .. :try_end_5e} :catchall_d9

    .line 1390
    :try_start_5e
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p2

    if-eqz v1, :cond_8e

    .line 1392
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "readpipe may return \'"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\'"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    const-string v8, "remaining output:\n"

    .line 1393
    invoke-interface {v0, v8}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 1395
    :goto_81
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_88

    goto :goto_8e

    .line 1396
    :cond_88
    sget-object v8, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v8, v0}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V
    :try_end_8d
    .catchall {:try_start_5e .. :try_end_8d} :catchall_cf

    goto :goto_81

    .line 1399
    :cond_8e
    :goto_8e
    :try_start_8e
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_91
    .catchall {:try_start_8e .. :try_end_91} :catchall_d9

    .line 1403
    :catch_91
    :try_start_91
    invoke-virtual {p3}, Ljava/lang/Process;->waitFor()I

    move-result v0

    .line 1404
    invoke-virtual {v6}, Lorg/eclipse/jgit/util/FS$GobblerThread;->join()V

    if-nez v0, :cond_a3

    .line 1405
    iget-object v7, v6, Lorg/eclipse/jgit/util/FS$GobblerThread;->fail:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    if-nez v7, :cond_a3

    return-object p2

    :cond_a3
    if-eqz v1, :cond_b9

    .line 1409
    sget-object v7, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "readpipe rc="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 1411
    :cond_b9
    new-instance v7, Lorg/eclipse/jgit/errors/CommandFailedException;

    .line 1412
    iget-object v8, v6, Lorg/eclipse/jgit/util/FS$GobblerThread;->errorMessage:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 1413
    iget-object v9, v6, Lorg/eclipse/jgit/util/FS$GobblerThread;->exception:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Throwable;

    .line 1411
    invoke-direct {v7, v0, v8, v9}, Lorg/eclipse/jgit/errors/CommandFailedException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v7
    :try_end_cf
    .catch Ljava/lang/InterruptedException; {:try_start_91 .. :try_end_cf} :catch_91
    .catch Ljava/io/IOException; {:try_start_91 .. :try_end_cf} :catch_124
    .catch Ljava/security/AccessControlException; {:try_start_91 .. :try_end_cf} :catch_106
    .catch Ljava/lang/SecurityException; {:try_start_91 .. :try_end_cf} :catch_f0

    :catchall_cf
    move-exception p2

    .line 1399
    :try_start_d0
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V

    throw p2
    :try_end_d4
    .catchall {:try_start_d0 .. :try_end_d4} :catchall_d4

    :catchall_d4
    move-exception p3

    move-object v10, p3

    move-object p3, p2

    move-object p2, v10

    goto :goto_db

    :catchall_d9
    move-exception p2

    move-object p3, v2

    :goto_db
    if-eqz p3, :cond_e3

    if-eq p3, p2, :cond_e2

    :try_start_df
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e2
    move-object p2, p3

    :cond_e3
    throw p2

    :catch_e4
    move-exception p2

    .line 1382
    new-instance p3, Lorg/eclipse/jgit/errors/CommandFailedException;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v6, -0x1

    invoke-direct {p3, v6, v0, p2}, Lorg/eclipse/jgit/errors/CommandFailedException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p3
    :try_end_f0
    .catch Ljava/io/IOException; {:try_start_df .. :try_end_f0} :catch_124
    .catch Ljava/security/AccessControlException; {:try_start_df .. :try_end_f0} :catch_106
    .catch Ljava/lang/SecurityException; {:try_start_df .. :try_end_f0} :catch_f0

    .line 1425
    :catch_f0
    sget-object p2, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->readPipeIsNotAllowed:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p1, v0, v5

    aput-object p0, v0, v4

    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    goto :goto_12c

    :catch_106
    move-exception p2

    .line 1421
    sget-object p3, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    .line 1422
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->readPipeIsNotAllowedRequiredPermission:Ljava/lang/String;

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p1, v6, v5

    aput-object p0, v6, v4

    .line 1423
    invoke-virtual {p2}, Ljava/security/AccessControlException;->getPermission()Ljava/security/Permission;

    move-result-object p0

    aput-object p0, v6, v3

    .line 1421
    invoke-static {v0, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p3, p0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    goto :goto_12c

    :catch_124
    move-exception p0

    .line 1419
    sget-object p1, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    const-string p2, "Caught exception in FS.readPipe()"

    invoke-interface {p1, p2, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_12c
    if-eqz v1, :cond_135

    .line 1429
    sget-object p0, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    const-string p1, "readpipe returns null"

    invoke-interface {p0, p1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    :cond_135
    return-object v2
.end method

.method protected static resolveGrandparentFile(Ljava/io/File;)Ljava/io/File;
    .registers 1

    if-eqz p0, :cond_d

    .line 1656
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_d

    .line 1658
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    return-object p0

    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method

.method private safeUserHomeImpl()Ljava/io/File;
    .registers 7

    .line 1218
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS;->userHomeImpl()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 1220
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_9} :catch_a

    return-object v0

    :catch_a
    move-exception v0

    .line 1224
    sget-object v1, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionWhileFindingUserHome:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1226
    :cond_16
    invoke-direct {p0}, Lorg/eclipse/jgit/util/FS;->defaultUserHomeImpl()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 1229
    :try_start_1c
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;
    :try_end_1f
    .catch Ljava/nio/file/InvalidPathException; {:try_start_1c .. :try_end_1f} :catch_20

    return-object v0

    :catch_20
    move-exception v1

    .line 1232
    sget-object v2, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    .line 1233
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->invalidHomeDirectory:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1232
    invoke-interface {v2, v0, v1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_36
    const/4 v0, 0x0

    return-object v0
.end method

.method protected static varargs searchPath(Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;
    .registers 13

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1307
    :cond_4
    sget-object v1, Ljava/io/File;->pathSeparator:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_d
    if-lt v3, v1, :cond_10

    return-object v0

    :cond_10
    aget-object v4, p0, v3

    .line 1308
    array-length v5, p1

    move v6, v2

    :goto_14
    if-lt v6, v5, :cond_19

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_19
    aget-object v7, p1, v6

    .line 1309
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v4, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1311
    :try_start_20
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_49

    invoke-virtual {v8}, Ljava/io/File;->canExecute()Z

    move-result v7

    if-eqz v7, :cond_49

    .line 1312
    invoke-virtual {v8}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p0
    :try_end_30
    .catch Ljava/lang/SecurityException; {:try_start_20 .. :try_end_30} :catch_31

    return-object p0

    .line 1315
    :catch_31
    sget-object v7, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    .line 1316
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v9

    iget-object v9, v9, Lorg/eclipse/jgit/internal/JGitText;->skipNotAccessiblePath:Ljava/lang/String;

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    .line 1317
    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v10, v2

    .line 1315
    invoke-static {v9, v10}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    :cond_49
    add-int/lit8 v6, v6, 0x1

    goto :goto_14
.end method

.method public static setAsyncFileStoreAttributes(Z)V
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 893
    invoke-static {p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->setBackground(Z)V

    return-void
.end method

.method private static shutdownAndAwaitTermination(Ljava/util/concurrent/ExecutorService;)Z
    .registers 5

    .line 2274
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    const/4 v0, 0x0

    .line 2277
    :try_start_4
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x3c

    invoke-interface {p0, v2, v3, v1}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_1a

    .line 2278
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 2280
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p0, v2, v3, v1}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0
    :try_end_17
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_17} :catch_1c

    if-nez p0, :cond_1a

    goto :goto_26

    :cond_1a
    const/4 v0, 0x1

    goto :goto_26

    .line 2285
    :catch_1c
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 2287
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :goto_26
    return v0
.end method


# virtual methods
.method public abstract canExecute(Ljava/io/File;)Z
.end method

.method public createNewFile(Ljava/io/File;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1786
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    move-result p1

    return p1
.end method

.method public createNewFileAtomic(Ljava/io/File;)Lorg/eclipse/jgit/util/FS$LockToken;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1854
    new-instance v0, Lorg/eclipse/jgit/util/FS$LockToken;

    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    move-result p1

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/util/FS$LockToken;-><init>(ZLjava/util/Optional;)V

    return-object v0
.end method

.method public createSymLink(Ljava/io/File;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1768
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/FileUtils;->createSymLink(Ljava/io/File;Ljava/lang/String;)Ljava/nio/file/Path;

    return-void
.end method

.method public delete(Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1167
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    return-void
.end method

.method protected abstract discoverGitExe()Ljava/io/File;
.end method

.method protected discoverGitSystemConfig()Ljava/io/File;
    .registers 13

    .line 1522
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS;->discoverGitExe()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 1530
    :cond_8
    :try_start_8
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/String;

    .line 1531
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string v5, "--version"

    const/4 v7, 0x1

    aput-object v5, v4, v7

    .line 1532
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v5

    .line 1530
    invoke-static {v2, v4, v5}, Lorg/eclipse/jgit/util/FS;->readPipe(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_27
    .catch Lorg/eclipse/jgit/errors/CommandFailedException; {:try_start_8 .. :try_end_27} :catch_f5

    .line 1537
    invoke-static {v2}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_f4

    if-eqz v2, :cond_39

    const-string v4, "jgit"

    .line 1538
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_39

    goto/16 :goto_f4

    .line 1542
    :cond_39
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/util/FS;->parseVersion(Ljava/lang/String;)J

    move-result-wide v4

    const/16 v2, 0x8

    invoke-direct {p0, v3, v2, v6}, Lorg/eclipse/jgit/util/FS;->makeVersion(III)J

    move-result-wide v8

    cmp-long v2, v4, v8

    const/4 v4, 0x3

    const-string v5, "--system"

    const-string v8, "config"

    const/4 v9, 0x4

    if-gez v2, :cond_91

    .line 1546
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v10, "GIT_EDITOR"

    const-string v11, "echo"

    .line 1547
    invoke-interface {v2, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1552
    :try_start_59
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v10

    new-array v9, v9, [Ljava/lang/String;

    .line 1553
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v9, v6

    aput-object v8, v9, v7

    aput-object v5, v9, v3

    const-string v0, "--edit"

    aput-object v0, v9, v4

    .line 1555
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    .line 1552
    invoke-static {v10, v9, v0, v2}, Lorg/eclipse/jgit/util/FS;->readPipe(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0
    :try_end_79
    .catch Lorg/eclipse/jgit/errors/CommandFailedException; {:try_start_59 .. :try_end_79} :catch_86

    .line 1561
    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_80

    return-object v1

    .line 1565
    :cond_80
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v1

    :catch_86
    move-exception v0

    .line 1558
    sget-object v2, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/CommandFailedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    return-object v1

    .line 1569
    :cond_91
    :try_start_91
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const/4 v10, 0x6

    new-array v10, v10, [Ljava/lang/String;

    .line 1570
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v10, v6

    aput-object v8, v10, v7

    aput-object v5, v10, v3

    const-string v0, "--show-origin"

    aput-object v0, v10, v4

    const-string v0, "--list"

    aput-object v0, v10, v9

    const-string v0, "-z"

    const/4 v3, 0x5

    aput-object v0, v10, v3

    .line 1572
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    .line 1569
    invoke-static {v2, v10, v0}, Lorg/eclipse/jgit/util/FS;->readPipe(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_bb
    .catch Lorg/eclipse/jgit/errors/CommandFailedException; {:try_start_91 .. :try_end_bb} :catch_e4

    if-nez v0, :cond_be

    return-object v1

    .line 1586
    :cond_be
    invoke-virtual {v0, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gtz v2, :cond_c5

    return-object v1

    .line 1590
    :cond_c5
    invoke-virtual {v0, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x3a

    .line 1591
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_d2

    return-object v1

    :cond_d2
    add-int/2addr v2, v7

    .line 1595
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1596
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_de

    goto :goto_e3

    :cond_de
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_e3
    return-object v1

    :catch_e4
    move-exception v0

    .line 1575
    sget-object v2, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v2}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v3

    if-eqz v3, :cond_f4

    .line 1576
    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/CommandFailedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    :cond_f4
    :goto_f4
    return-object v1

    :catch_f5
    move-exception v0

    .line 1534
    sget-object v2, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/CommandFailedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    return-object v1
.end method

.method public execute(Ljava/lang/ProcessBuilder;Ljava/io/InputStream;)Lorg/eclipse/jgit/util/FS$ExecutionResult;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 2321
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_33

    .line 2322
    :try_start_6
    new-instance v2, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    const/16 v3, 0x400

    const/high16 v4, 0x100000

    invoke-direct {v2, v3, v4}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(II)V
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_25

    .line 2324
    :try_start_f
    invoke-virtual {p0, p1, v1, v2, p2}, Lorg/eclipse/jgit/util/FS;->runProcess(Ljava/lang/ProcessBuilder;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/io/InputStream;)I

    move-result p1

    .line 2325
    new-instance p2, Lorg/eclipse/jgit/util/FS$ExecutionResult;

    invoke-direct {p2, v1, v2, p1}, Lorg/eclipse/jgit/util/FS$ExecutionResult;-><init>(Lorg/eclipse/jgit/util/TemporaryBuffer;Lorg/eclipse/jgit/util/TemporaryBuffer;I)V
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_1f

    .line 2326
    :try_start_18
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->close()V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_25

    :try_start_1b
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->close()V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_33

    return-object p2

    :catchall_1f
    move-exception p1

    move-object v0, p1

    :try_start_21
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->close()V

    throw v0
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_25

    :catchall_25
    move-exception p1

    if-eqz v0, :cond_2e

    if-eq v0, p1, :cond_2f

    :try_start_2a
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2f

    :cond_2e
    move-object v0, p1

    :cond_2f
    :goto_2f
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->close()V

    throw v0
    :try_end_33
    .catchall {:try_start_2a .. :try_end_33} :catchall_33

    :catchall_33
    move-exception p1

    if-eqz v0, :cond_3c

    if-eq v0, p1, :cond_3b

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3b
    move-object p1, v0

    :cond_3c
    throw p1
.end method

.method public exists(Ljava/io/File;)Z
    .registers 2

    .line 1699
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->exists(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public fileAttributes(Ljava/io/File;)Ljava/nio/file/attribute/BasicFileAttributes;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1269
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->fileAttributes(Ljava/io/File;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object p1

    return-object p1
.end method

.method public findHook(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/io/File;
    .registers 7

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return-object v0

    .line 2058
    :cond_4
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/FS;->getHooksDirectory(Lorg/eclipse/jgit/lib/Repository;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_b

    return-object v0

    .line 2062
    :cond_b
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2063
    invoke-virtual {v2}, Ljava/io/File;->isAbsolute()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 2064
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_2a

    sget-object p1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS;->supportsExecute()Z

    move-result p2

    if-eqz p2, :cond_68

    .line 2065
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/util/FS;->canExecute(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_68

    :cond_2a
    return-object v0

    :cond_2b
    const/4 v1, 0x0

    .line 2070
    :try_start_2c
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/util/FS;->getRunDirectory(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    if-nez p2, :cond_33

    return-object v0

    .line 2074
    :cond_33
    invoke-virtual {p2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p2

    .line 2075
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/nio/file/Path;->resolve(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object p2

    .line 2076
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object p1

    if-nez p1, :cond_4b

    .line 2078
    sget-object p1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    :cond_4b
    new-array v3, v1, [Ljava/nio/file/LinkOption;

    .line 2080
    invoke-static {p2, v3}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v3

    if-eqz v3, :cond_69

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS;->supportsExecute()Z

    move-result v3

    if-eqz v3, :cond_64

    .line 2081
    invoke-interface {p2}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/util/FS;->canExecute(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_64

    goto :goto_69

    .line 2084
    :cond_64
    invoke-interface {p2}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v2
    :try_end_68
    .catch Ljava/nio/file/InvalidPathException; {:try_start_2c .. :try_end_68} :catch_6a

    :cond_68
    return-object v2

    :cond_69
    :goto_69
    return-object v0

    .line 2086
    :catch_6a
    sget-object p1, Lorg/eclipse/jgit/util/FS;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->invalidHooksPath:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v1

    invoke-static {p2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    return-object v0
.end method

.method public getAttributes(Ljava/io/File;)Lorg/eclipse/jgit/util/FS$Attributes;
    .registers 16

    .line 2484
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/FS;->isDirectory(Ljava/io/File;)Z

    move-result v4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez v4, :cond_10

    .line 2485
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_10

    move v7, v0

    goto :goto_11

    :cond_10
    move v7, v1

    :goto_11
    if-nez v4, :cond_17

    if-nez v7, :cond_17

    move v3, v1

    goto :goto_18

    :cond_17
    move v3, v0

    :goto_18
    if-eqz v3, :cond_24

    if-nez v4, :cond_24

    .line 2488
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/FS;->canExecute(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_24

    move v5, v0

    goto :goto_25

    :cond_24
    move v5, v1

    :goto_25
    const/4 v6, 0x0

    if-eqz v3, :cond_2d

    .line 2490
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/FS;->lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;

    move-result-object v0

    goto :goto_2f

    :cond_2d
    sget-object v0, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    :goto_2f
    move-object v10, v0

    const-wide/16 v8, 0x0

    .line 2492
    new-instance v13, Lorg/eclipse/jgit/util/FS$Attributes;

    const-wide/16 v11, -0x1

    move-object v0, v13

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v12}, Lorg/eclipse/jgit/util/FS$Attributes;-><init>(Lorg/eclipse/jgit/util/FS;Ljava/io/File;ZZZZZJLjava/time/Instant;J)V

    return-object v13
.end method

.method public getGitSystemConfig()Ljava/io/File;
    .registers 3

    .line 1626
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS;->gitSystemConfig:Lorg/eclipse/jgit/util/FS$Holder;

    if-nez v0, :cond_f

    .line 1627
    new-instance v0, Lorg/eclipse/jgit/util/FS$Holder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS;->discoverGitSystemConfig()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/FS$Holder;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS;->gitSystemConfig:Lorg/eclipse/jgit/util/FS$Holder;

    .line 1629
    :cond_f
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS;->gitSystemConfig:Lorg/eclipse/jgit/util/FS$Holder;

    iget-object v0, v0, Lorg/eclipse/jgit/util/FS$Holder;->value:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    return-object v0
.end method

.method protected internalRunHookIfPresent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;[Ljava/lang/String;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/lang/String;)Lorg/eclipse/jgit/util/ProcessResult;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/JGitInternalException;
        }
    .end annotation

    .line 1994
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/util/FS;->findHook(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_87

    if-nez p2, :cond_a

    goto/16 :goto_87

    .line 1999
    :cond_a
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/util/FS;->getRunDirectory(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_18

    .line 2001
    new-instance p1, Lorg/eclipse/jgit/util/ProcessResult;

    sget-object p2, Lorg/eclipse/jgit/util/ProcessResult$Status;->NOT_PRESENT:Lorg/eclipse/jgit/util/ProcessResult$Status;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/util/ProcessResult;-><init>(Lorg/eclipse/jgit/util/ProcessResult$Status;)V

    return-object p1

    .line 2003
    :cond_18
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 2004
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/FS;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p3}, Lorg/eclipse/jgit/util/FS;->runInShell(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object p3

    .line 2005
    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 2006
    invoke-virtual {p3}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v0

    .line 2008
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GIT_DIR"

    .line 2007
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2009
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v1

    if-nez v1, :cond_4f

    .line 2011
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v1, "GIT_WORK_TREE"

    .line 2010
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4f
    const/4 p1, 0x0

    const/4 v0, 0x1

    .line 2014
    :try_start_51
    new-instance v1, Lorg/eclipse/jgit/util/ProcessResult;

    invoke-virtual {p0, p3, p4, p5, p6}, Lorg/eclipse/jgit/util/FS;->runProcess(Ljava/lang/ProcessBuilder;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/lang/String;)I

    move-result p3

    .line 2015
    sget-object p4, Lorg/eclipse/jgit/util/ProcessResult$Status;->OK:Lorg/eclipse/jgit/util/ProcessResult$Status;

    .line 2014
    invoke-direct {v1, p3, p4}, Lorg/eclipse/jgit/util/ProcessResult;-><init>(ILorg/eclipse/jgit/util/ProcessResult$Status;)V
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_5c} :catch_72
    .catch Ljava/lang/InterruptedException; {:try_start_51 .. :try_end_5c} :catch_5d

    return-object v1

    :catch_5d
    move-exception p3

    .line 2021
    new-instance p4, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 2022
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p5

    iget-object p5, p5, Lorg/eclipse/jgit/internal/JGitText;->exceptionHookExecutionInterrupted:Ljava/lang/String;

    new-array p6, v0, [Ljava/lang/Object;

    aput-object p2, p6, p1

    .line 2021
    invoke-static {p5, p6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1, p3}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p4

    :catch_72
    move-exception p3

    .line 2017
    new-instance p4, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 2018
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p5

    iget-object p5, p5, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfHook:Ljava/lang/String;

    new-array p6, v0, [Ljava/lang/Object;

    aput-object p2, p6, p1

    .line 2017
    invoke-static {p5, p6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1, p3}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p4

    .line 1996
    :cond_87
    :goto_87
    new-instance p1, Lorg/eclipse/jgit/util/ProcessResult;

    sget-object p2, Lorg/eclipse/jgit/util/ProcessResult$Status;->NOT_PRESENT:Lorg/eclipse/jgit/util/ProcessResult$Status;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/util/ProcessResult;-><init>(Lorg/eclipse/jgit/util/ProcessResult$Status;)V

    return-object p1
.end method

.method public abstract isCaseSensitive()Z
.end method

.method public isDirectory(Ljava/io/File;)Z
    .registers 2

    .line 1712
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->isDirectory(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public isFile(Ljava/io/File;)Z
    .registers 2

    .line 1725
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->isFile(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public isHidden(Ljava/io/File;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1740
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->isHidden(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public isSymLink(Ljava/io/File;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1686
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->isSymlink(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public lastModified(Ljava/io/File;)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1078
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->lastModified(Ljava/io/File;)J

    move-result-wide v0

    return-wide v0
.end method

.method public lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;
    .registers 2

    .line 1106
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->lastModifiedInstant(Ljava/nio/file/Path;)Ljava/time/Instant;

    move-result-object p1

    return-object p1
.end method

.method public lastModifiedInstant(Ljava/nio/file/Path;)Ljava/time/Instant;
    .registers 2

    .line 1092
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->lastModifiedInstant(Ljava/nio/file/Path;)Ljava/time/Instant;

    move-result-object p1

    return-object p1
.end method

.method public length(Ljava/io/File;)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1154
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->getLength(Ljava/io/File;)J

    move-result-wide v0

    return-wide v0
.end method

.method public list(Ljava/io/File;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;
    .registers 8

    .line 1887
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_9

    .line 1889
    sget-object p1, Lorg/eclipse/jgit/util/FS;->NO_ENTRIES:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    return-object p1

    .line 1891
    :cond_9
    array-length v0, p1

    new-array v1, v0, [Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    const/4 v2, 0x0

    :goto_d
    if-lt v2, v0, :cond_10

    return-object v1

    .line 1893
    :cond_10
    new-instance v3, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;

    aget-object v4, p1, v2

    invoke-direct {v3, v4, p0, p2}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_d
.end method

.method public abstract newInstance()Lorg/eclipse/jgit/util/FS;
.end method

.method public normalize(Ljava/io/File;)Ljava/io/File;
    .registers 2

    return-object p1
.end method

.method public normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    return-object p1
.end method

.method public readSymLink(Ljava/io/File;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1673
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->readSymLink(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public relativize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1872
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS;->isCaseSensitive()Z

    move-result v1

    invoke-static {p1, p2, v0, v1}, Lorg/eclipse/jgit/util/FileUtils;->relativizePath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 5

    .line 1189
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1190
    invoke-virtual {v0}, Ljava/io/File;->isAbsolute()Z

    move-result v1

    if-eqz v1, :cond_c

    return-object v0

    .line 1192
    :cond_c
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public abstract retryFailedLockFileCommit()Z
.end method

.method public runHookIfPresent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;[Ljava/lang/String;)Lorg/eclipse/jgit/util/ProcessResult;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/JGitInternalException;
        }
    .end annotation

    .line 1922
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 1923
    sget-object v5, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 1922
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/util/FS;->runHookIfPresent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;[Ljava/lang/String;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/lang/String;)Lorg/eclipse/jgit/util/ProcessResult;

    move-result-object p1

    return-object p1
.end method

.method public runHookIfPresent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;[Ljava/lang/String;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/lang/String;)Lorg/eclipse/jgit/util/ProcessResult;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/JGitInternalException;
        }
    .end annotation

    .line 1958
    new-instance p1, Lorg/eclipse/jgit/util/ProcessResult;

    sget-object p2, Lorg/eclipse/jgit/util/ProcessResult$Status;->NOT_SUPPORTED:Lorg/eclipse/jgit/util/ProcessResult$Status;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/util/ProcessResult;-><init>(Lorg/eclipse/jgit/util/ProcessResult$Status;)V

    return-object p1
.end method

.method public abstract runInShell(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/ProcessBuilder;
.end method

.method public runProcess(Ljava/lang/ProcessBuilder;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/io/InputStream;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 2187
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    const/4 v1, 0x0

    .line 2193
    :try_start_6
    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 2195
    new-instance p1, Lorg/eclipse/jgit/util/FS$StreamGobbler;

    invoke-virtual {v1}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {p1, v2, p3}, Lorg/eclipse/jgit/util/FS$StreamGobbler;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 2194
    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2197
    new-instance p1, Lorg/eclipse/jgit/util/FS$StreamGobbler;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    invoke-direct {p1, p3, p2}, Lorg/eclipse/jgit/util/FS$StreamGobbler;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 2196
    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2199
    invoke-virtual {v1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_26} :catch_92
    .catchall {:try_start_6 .. :try_end_26} :catchall_67

    if-eqz p4, :cond_36

    .line 2202
    :try_start_28
    new-instance p2, Lorg/eclipse/jgit/util/FS$StreamGobbler;

    invoke-direct {p2, p4, p1}, Lorg/eclipse/jgit/util/FS$StreamGobbler;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-virtual {p2}, Lorg/eclipse/jgit/util/FS$StreamGobbler;->copy()V
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_31

    goto :goto_36

    :catchall_31
    move-exception p2

    .line 2206
    :try_start_32
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_35} :catch_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_67

    .line 2215
    :catch_35
    :try_start_35
    throw p2
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_36} :catch_92
    .catchall {:try_start_35 .. :try_end_36} :catchall_67

    .line 2206
    :cond_36
    :goto_36
    :try_start_36
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_39} :catch_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_67

    .line 2216
    :catch_39
    :try_start_39
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I

    move-result p1
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3d} :catch_92
    .catchall {:try_start_39 .. :try_end_3d} :catchall_67

    .line 2220
    invoke-static {v0}, Lorg/eclipse/jgit/util/FS;->shutdownAndAwaitTermination(Ljava/util/concurrent/ExecutorService;)Z

    if-eqz v1, :cond_66

    .line 2223
    :try_start_42
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I
    :try_end_45
    .catch Ljava/lang/InterruptedException; {:try_start_42 .. :try_end_45} :catch_46

    goto :goto_49

    .line 2229
    :catch_46
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    :goto_49
    if-eqz p4, :cond_4e

    .line 2235
    invoke-virtual {p4}, Ljava/io/InputStream;->close()V

    .line 2238
    :cond_4e
    :try_start_4e
    invoke-virtual {v1}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_4e .. :try_end_55} :catch_55

    .line 2243
    :catch_55
    :try_start_55
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_5c} :catch_5c

    .line 2248
    :catch_5c
    :try_start_5c
    invoke-virtual {v1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_5c .. :try_end_63} :catch_63

    .line 2252
    :catch_63
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    :cond_66
    return p1

    :catchall_67
    move-exception p1

    .line 2220
    invoke-static {v0}, Lorg/eclipse/jgit/util/FS;->shutdownAndAwaitTermination(Ljava/util/concurrent/ExecutorService;)Z

    if-eqz v1, :cond_91

    .line 2223
    :try_start_6d
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I
    :try_end_70
    .catch Ljava/lang/InterruptedException; {:try_start_6d .. :try_end_70} :catch_71

    goto :goto_74

    .line 2229
    :catch_71
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    :goto_74
    if-eqz p4, :cond_79

    .line 2235
    invoke-virtual {p4}, Ljava/io/InputStream;->close()V

    .line 2238
    :cond_79
    :try_start_79
    invoke-virtual {v1}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_80
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_80} :catch_80

    .line 2243
    :catch_80
    :try_start_80
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_87
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_87} :catch_87

    .line 2248
    :catch_87
    :try_start_87
    invoke-virtual {v1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_8e
    .catch Ljava/io/IOException; {:try_start_87 .. :try_end_8e} :catch_8e

    .line 2252
    :catch_8e
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 2254
    :cond_91
    throw p1

    :catch_92
    move-exception p1

    .line 2220
    invoke-static {v0}, Lorg/eclipse/jgit/util/FS;->shutdownAndAwaitTermination(Ljava/util/concurrent/ExecutorService;)Z

    if-eqz v1, :cond_bc

    .line 2223
    :try_start_98
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I
    :try_end_9b
    .catch Ljava/lang/InterruptedException; {:try_start_98 .. :try_end_9b} :catch_9c

    goto :goto_9f

    .line 2229
    :catch_9c
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    :goto_9f
    if-eqz p4, :cond_a4

    .line 2235
    invoke-virtual {p4}, Ljava/io/InputStream;->close()V

    .line 2238
    :cond_a4
    :try_start_a4
    invoke-virtual {v1}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_ab
    .catch Ljava/io/IOException; {:try_start_a4 .. :try_end_ab} :catch_ab

    .line 2243
    :catch_ab
    :try_start_ab
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_b2
    .catch Ljava/io/IOException; {:try_start_ab .. :try_end_b2} :catch_b2

    .line 2248
    :catch_b2
    :try_start_b2
    invoke-virtual {v1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_b9
    .catch Ljava/io/IOException; {:try_start_b2 .. :try_end_b9} :catch_b9

    .line 2252
    :catch_b9
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 2256
    :cond_bc
    throw p1
.end method

.method public runProcess(Ljava/lang/ProcessBuilder;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/lang/String;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    if-nez p4, :cond_4

    const/4 p4, 0x0

    goto :goto_10

    .line 2150
    :cond_4
    new-instance v0, Ljava/io/ByteArrayInputStream;

    .line 2151
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p4, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p4

    invoke-direct {v0, p4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object p4, v0

    .line 2152
    :goto_10
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/util/FS;->runProcess(Ljava/lang/ProcessBuilder;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/io/InputStream;)I

    move-result p1

    return p1
.end method

.method public abstract setExecute(Ljava/io/File;Z)Z
.end method

.method public setGitSystemConfig(Ljava/io/File;)Lorg/eclipse/jgit/util/FS;
    .registers 3

    .line 1641
    new-instance v0, Lorg/eclipse/jgit/util/FS$Holder;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/util/FS$Holder;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS;->gitSystemConfig:Lorg/eclipse/jgit/util/FS$Holder;

    return-object p0
.end method

.method public setHidden(Ljava/io/File;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1754
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/FileUtils;->setHidden(Ljava/io/File;Z)V

    return-void
.end method

.method public setLastModified(Ljava/io/File;J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1124
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/FileUtils;->setLastModified(Ljava/io/File;J)V

    return-void
.end method

.method public setLastModified(Ljava/nio/file/Path;Ljava/time/Instant;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1140
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/FileUtils;->setLastModified(Ljava/nio/file/Path;Ljava/time/Instant;)V

    return-void
.end method

.method public setUserHome(Ljava/io/File;)Lorg/eclipse/jgit/util/FS;
    .registers 3

    .line 1248
    new-instance v0, Lorg/eclipse/jgit/util/FS$Holder;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/util/FS$Holder;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS;->userHome:Lorg/eclipse/jgit/util/FS$Holder;

    return-object p0
.end method

.method shellQuote(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    return-object p1
.end method

.method public supportsAtomicCreateNewFile()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public abstract supportsExecute()Z
.end method

.method public supportsSymlinks()Z
    .registers 3

    .line 998
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS;->supportSymlinks:Ljava/lang/Boolean;

    if-nez v0, :cond_7

    .line 999
    invoke-direct {p0}, Lorg/eclipse/jgit/util/FS;->detectSymlinkSupport()V

    .line 1001
    :cond_7
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lorg/eclipse/jgit/util/FS;->supportSymlinks:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public userHome()Ljava/io/File;
    .registers 3

    .line 1207
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS;->userHome:Lorg/eclipse/jgit/util/FS$Holder;

    if-nez v0, :cond_f

    .line 1209
    new-instance v0, Lorg/eclipse/jgit/util/FS$Holder;

    invoke-direct {p0}, Lorg/eclipse/jgit/util/FS;->safeUserHomeImpl()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/FS$Holder;-><init>(Ljava/lang/Object;)V

    .line 1210
    iput-object v0, p0, Lorg/eclipse/jgit/util/FS;->userHome:Lorg/eclipse/jgit/util/FS$Holder;

    .line 1212
    :cond_f
    iget-object v0, v0, Lorg/eclipse/jgit/util/FS$Holder;->value:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    return-object v0
.end method

.method protected userHomeImpl()Ljava/io/File;
    .registers 2

    .line 1278
    invoke-direct {p0}, Lorg/eclipse/jgit/util/FS;->defaultUserHomeImpl()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.FS.Attributes (org.eclipse.jgit.util.FS$Attributes)
.class public Lorg/eclipse/jgit/util/FS$Attributes;
.super Ljava/lang/Object;
.source "FS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/FS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Attributes"
.end annotation


# instance fields
.field private final creationTime:J

.field private final exists:Z

.field private final file:Ljava/io/File;

.field final fs:Lorg/eclipse/jgit/util/FS;

.field private final isDirectory:Z

.field private final isExecutable:Z

.field private final isRegularFile:Z

.field private final isSymbolicLink:Z

.field private final lastModifiedInstant:Ljava/time/Instant;

.field protected length:J


# direct methods
.method public constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V
    .registers 16

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    .line 2444
    sget-object v10, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v11, 0x0

    move-object v0, p0

    move-object v1, p2

    move-object v2, p1

    invoke-direct/range {v0 .. v12}, Lorg/eclipse/jgit/util/FS$Attributes;-><init>(Lorg/eclipse/jgit/util/FS;Ljava/io/File;ZZZZZJLjava/time/Instant;J)V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/util/FS;Ljava/io/File;ZZZZZJLjava/time/Instant;J)V
    .registers 13

    .line 2420
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2424
    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$Attributes;->fs:Lorg/eclipse/jgit/util/FS;

    .line 2425
    iput-object p2, p0, Lorg/eclipse/jgit/util/FS$Attributes;->file:Ljava/io/File;

    .line 2426
    iput-boolean p3, p0, Lorg/eclipse/jgit/util/FS$Attributes;->exists:Z

    .line 2427
    iput-boolean p4, p0, Lorg/eclipse/jgit/util/FS$Attributes;->isDirectory:Z

    .line 2428
    iput-boolean p5, p0, Lorg/eclipse/jgit/util/FS$Attributes;->isExecutable:Z

    .line 2429
    iput-boolean p6, p0, Lorg/eclipse/jgit/util/FS$Attributes;->isSymbolicLink:Z

    .line 2430
    iput-boolean p7, p0, Lorg/eclipse/jgit/util/FS$Attributes;->isRegularFile:Z

    .line 2431
    iput-wide p8, p0, Lorg/eclipse/jgit/util/FS$Attributes;->creationTime:J

    .line 2432
    iput-object p10, p0, Lorg/eclipse/jgit/util/FS$Attributes;->lastModifiedInstant:Ljava/time/Instant;

    .line 2433
    iput-wide p11, p0, Lorg/eclipse/jgit/util/FS$Attributes;->length:J

    return-void
.end method


# virtual methods
.method exists()Z
    .registers 2

    .line 2471
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->exists:Z

    return v0
.end method

.method public getCreationTime()J
    .registers 3

    .line 2376
    iget-wide v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->creationTime:J

    return-wide v0
.end method

.method public getFile()Ljava/io/File;
    .registers 2

    .line 2467
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->file:Ljava/io/File;

    return-object v0
.end method

.method public getLastModifiedInstant()Ljava/time/Instant;
    .registers 2

    .line 2394
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->lastModifiedInstant:Ljava/time/Instant;

    return-object v0
.end method

.method public getLastModifiedTime()J
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2386
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->lastModifiedInstant:Ljava/time/Instant;

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLength()J
    .registers 5

    .line 2451
    iget-wide v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->length:J

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-nez v2, :cond_10

    .line 2452
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->length:J

    :cond_10
    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 2460
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isDirectory()Z
    .registers 2

    .line 2348
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->isDirectory:Z

    return v0
.end method

.method public isExecutable()Z
    .registers 2

    .line 2355
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->isExecutable:Z

    return v0
.end method

.method public isRegularFile()Z
    .registers 2

    .line 2369
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->isRegularFile:Z

    return v0
.end method

.method public isSymbolicLink()Z
    .registers 2

    .line 2362
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/FS$Attributes;->isSymbolicLink:Z

    return v0
.end method

###### Class org.eclipse.jgit.util.FS.ExecutionResult (org.eclipse.jgit.util.FS$ExecutionResult)
.class public Lorg/eclipse/jgit/util/FS$ExecutionResult;
.super Ljava/lang/Object;
.source "FS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/FS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExecutionResult"
.end annotation


# instance fields
.field private rc:I

.field private stderr:Lorg/eclipse/jgit/util/TemporaryBuffer;

.field private stdout:Lorg/eclipse/jgit/util/TemporaryBuffer;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/util/TemporaryBuffer;Lorg/eclipse/jgit/util/TemporaryBuffer;I)V
    .registers 4

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$ExecutionResult;->stdout:Lorg/eclipse/jgit/util/TemporaryBuffer;

    .line 159
    iput-object p2, p0, Lorg/eclipse/jgit/util/FS$ExecutionResult;->stderr:Lorg/eclipse/jgit/util/TemporaryBuffer;

    .line 160
    iput p3, p0, Lorg/eclipse/jgit/util/FS$ExecutionResult;->rc:I

    return-void
.end method


# virtual methods
.method public getRc()I
    .registers 2

    .line 181
    iget v0, p0, Lorg/eclipse/jgit/util/FS$ExecutionResult;->rc:I

    return v0
.end method

.method public getStderr()Lorg/eclipse/jgit/util/TemporaryBuffer;
    .registers 2

    .line 174
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$ExecutionResult;->stderr:Lorg/eclipse/jgit/util/TemporaryBuffer;

    return-object v0
.end method

.method public getStdout()Lorg/eclipse/jgit/util/TemporaryBuffer;
    .registers 2

    .line 167
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$ExecutionResult;->stdout:Lorg/eclipse/jgit/util/TemporaryBuffer;

    return-object v0
.end method

###### Class org.eclipse.jgit.util.FS.FSFactory (org.eclipse.jgit.util.FS$FSFactory)
.class public Lorg/eclipse/jgit/util/FS$FSFactory;
.super Ljava/lang/Object;
.source "FS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/FS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FSFactory"
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public detect(Ljava/lang/Boolean;)Lorg/eclipse/jgit/util/FS;
    .registers 3

    .line 125
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->isWindows()Z

    move-result v0

    if-eqz v0, :cond_26

    if-nez p1, :cond_14

    .line 127
    invoke-static {}, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->isCygwin()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 129
    :cond_14
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_20

    .line 130
    new-instance p1, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;

    invoke-direct {p1}, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;-><init>()V

    return-object p1

    .line 132
    :cond_20
    new-instance p1, Lorg/eclipse/jgit/util/FS_Win32;

    invoke-direct {p1}, Lorg/eclipse/jgit/util/FS_Win32;-><init>()V

    return-object p1

    .line 134
    :cond_26
    new-instance p1, Lorg/eclipse/jgit/util/FS_POSIX;

    invoke-direct {p1}, Lorg/eclipse/jgit/util/FS_POSIX;-><init>()V

    return-object p1
.end method

###### Class org.eclipse.jgit.util.FS.FileStoreAttributes (org.eclipse.jgit.util.FS$FileStoreAttributes)
.class public final Lorg/eclipse/jgit/util/FS$FileStoreAttributes;
.super Ljava/lang/Object;
.source "FS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/FS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FileStoreAttributes"
.end annotation


# static fields
.field public static final FALLBACK_FILESTORE_ATTRIBUTES:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

.field private static final FALLBACK_MIN_RACY_INTERVAL:Ljava/time/Duration;

.field public static final FALLBACK_TIMESTAMP_RESOLUTION:Ljava/time/Duration;

.field private static final FUTURE_RUNNER:Ljava/util/concurrent/ExecutorService;

.field private static final JAVA_VERSION_PREFIX:Ljava/lang/String;

.field private static final MINIMUM_RESOLUTION_NANOS:J

.field private static final ONE_MICROSECOND:J

.field private static final ONE_MILLISECOND:J

.field private static final ONE_SECOND:J

.field private static final SAVE_RUNNER:Ljava/util/concurrent/ExecutorService;

.field private static final UNDEFINED_DURATION:Ljava/time/Duration;

.field private static final attrCacheByPath:Lorg/eclipse/jgit/util/SimpleLruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/SimpleLruCache<",
            "Ljava/nio/file/Path;",
            "Lorg/eclipse/jgit/util/FS$FileStoreAttributes;",
            ">;"
        }
    .end annotation
.end field

.field private static final attributeCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/nio/file/FileStore;",
            "Lorg/eclipse/jgit/util/FS$FileStoreAttributes;",
            ">;"
        }
    .end annotation
.end field

.field private static final background:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final locks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/nio/file/FileStore;",
            "Ljava/util/concurrent/locks/Lock;",
            ">;"
        }
    .end annotation
.end field

.field private static final threadNumber:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private final fsTimestampResolution:Ljava/time/Duration;

.field private minimalRacyInterval:Ljava/time/Duration;


# direct methods
.method static constructor <clinit>()V
    .registers 18

    const-wide v0, 0x7fffffffffffffffL

    .line 196
    invoke-static {v0, v1}, Ljava/time/Duration;->ofNanos(J)Ljava/time/Duration;

    move-result-object v0

    .line 195
    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->UNDEFINED_DURATION:Ljava/time/Duration;

    const-wide/16 v0, 0x7d0

    .line 206
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    .line 205
    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_TIMESTAMP_RESOLUTION:Ljava/time/Duration;

    .line 213
    new-instance v1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;-><init>(Ljava/time/Duration;)V

    sput-object v1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_FILESTORE_ATTRIBUTES:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    .line 216
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    .line 217
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v3

    .line 216
    sput-wide v3, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->ONE_MICROSECOND:J

    .line 219
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 220
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v5

    .line 219
    sput-wide v5, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->ONE_MILLISECOND:J

    .line 222
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v0

    sput-wide v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->ONE_SECOND:J

    .line 233
    sput-wide v3, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->MINIMUM_RESOLUTION_NANOS:J

    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "java.vendor"

    .line 236
    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x7c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "java.version"

    .line 237
    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 235
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->JAVA_VERSION_PREFIX:Ljava/lang/String;

    const-wide/16 v0, 0xa

    .line 240
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    .line 239
    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_MIN_RACY_INTERVAL:Ljava/time/Duration;

    .line 242
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->attributeCache:Ljava/util/Map;

    .line 244
    new-instance v0, Lorg/eclipse/jgit/util/SimpleLruCache;

    const/16 v1, 0x64

    const v2, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/util/SimpleLruCache;-><init>(IF)V

    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->attrCacheByPath:Lorg/eclipse/jgit/util/SimpleLruCache;

    .line 247
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->background:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 249
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->locks:Ljava/util/Map;

    .line 251
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->threadNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 265
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v3, 0x0

    const/4 v4, 0x5

    const-wide/16 v5, 0x1e

    .line 266
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 267
    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 268
    new-instance v9, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda0;

    invoke-direct {v9}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda0;-><init>()V

    move-object v2, v0

    .line 265
    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FUTURE_RUNNER:Ljava/util/concurrent/ExecutorService;

    .line 289
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v11, 0x0

    const/4 v12, 0x1

    const-wide/16 v13, 0x1

    .line 290
    sget-object v15, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 291
    new-instance v16, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct/range {v16 .. v16}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 292
    new-instance v17, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda1;

    invoke-direct/range {v17 .. v17}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda1;-><init>()V

    move-object v10, v0

    .line 289
    invoke-direct/range {v10 .. v17}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->SAVE_RUNNER:Ljava/util/concurrent/ExecutorService;

    .line 303
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->addShutdownHook(Ljava/lang/Thread;)V

    return-void
.end method

.method public constructor <init>(Ljava/time/Duration;)V
    .registers 2

    .line 849
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 851
    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->fsTimestampResolution:Ljava/time/Duration;

    .line 852
    sget-object p1, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->minimalRacyInterval:Ljava/time/Duration;

    return-void
.end method

.method public static configureAttributesPathCache(IF)V
    .registers 3

    .line 343
    sget-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->attrCacheByPath:Lorg/eclipse/jgit/util/SimpleLruCache;

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/util/SimpleLruCache;->configure(IF)V

    return-void
.end method

.method private static deleteProbe(Ljava/nio/file/Path;)V
    .registers 3

    .line 690
    :try_start_0
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x6

    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_15

    :catch_9
    move-exception p0

    .line 693
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_15
    return-void
.end method

.method public static get(Ljava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$FileStoreAttributes;
    .registers 3

    .line 355
    :try_start_0
    invoke-interface {p0}, Ljava/nio/file/Path;->toAbsolutePath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    .line 356
    invoke-static {p0, v0}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_12

    :cond_e
    invoke-interface {p0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object p0

    :goto_12
    if-nez p0, :cond_17

    .line 358
    sget-object p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_FILESTORE_ATTRIBUTES:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    return-object p0

    .line 360
    :cond_17
    sget-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->attrCacheByPath:Lorg/eclipse/jgit/util/SimpleLruCache;

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/util/SimpleLruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    if-eqz v1, :cond_22

    return-object v1

    .line 364
    :cond_22
    invoke-static {p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getFileStoreAttributes(Ljava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    move-result-object v1

    if-nez v1, :cond_2b

    .line 367
    sget-object p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_FILESTORE_ATTRIBUTES:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    return-object p0

    .line 369
    :cond_2b
    invoke-virtual {v0, p0, v1}, Lorg/eclipse/jgit/util/SimpleLruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_2e} :catch_2f

    return-object v1

    .line 372
    :catch_2f
    sget-object p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_FILESTORE_ATTRIBUTES:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    return-object p0
.end method

.method private static getConfigKey(Ljava/nio/file/FileStore;)Ljava/lang/String;
    .registers 3

    .line 792
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->isWindows()Z

    move-result v0

    if-eqz v0, :cond_20

    :try_start_a
    const-string v0, "volume:vsn"

    .line 795
    invoke-virtual {p0, v0}, Ljava/nio/file/FileStore;->getAttribute(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_10} :catch_11

    goto :goto_12

    :catch_11
    const/4 v0, 0x0

    .line 799
    :goto_12
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1b

    .line 800
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_24

    .line 802
    :cond_1b
    invoke-virtual {p0}, Ljava/nio/file/FileStore;->name()Ljava/lang/String;

    move-result-object p0

    goto :goto_24

    .line 805
    :cond_20
    invoke-virtual {p0}, Ljava/nio/file/FileStore;->name()Ljava/lang/String;

    move-result-object p0

    .line 807
    :goto_24
    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->JAVA_VERSION_PREFIX:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getFileStoreAttributes(Ljava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$FileStoreAttributes;
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    new-array v0, v0, [Ljava/nio/file/LinkOption;

    .line 379
    invoke-static {p0, v0}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 380
    invoke-static {p0}, Ljava/nio/file/Files;->getFileStore(Ljava/nio/file/Path;)Ljava/nio/file/FileStore;

    move-result-object v0

    .line 381
    sget-object v1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->attributeCache:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    if-eqz v1, :cond_18

    return-object v1

    .line 385
    :cond_18
    invoke-static {p0}, Ljava/nio/file/Files;->isWritable(Ljava/nio/file/Path;)Z

    move-result v1

    if-nez v1, :cond_2e

    .line 387
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    const-string v1, "{}: cannot measure timestamp resolution in read-only directory {}"

    .line 389
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    .line 387
    invoke-interface {v0, v1, v2, p0}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 390
    sget-object p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_FILESTORE_ATTRIBUTES:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    return-object p0

    .line 401
    :cond_2e
    new-instance v1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0, p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda3;-><init>(Ljava/nio/file/FileStore;Ljava/nio/file/Path;)V

    .line 452
    sget-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FUTURE_RUNNER:Ljava/util/concurrent/ExecutorService;

    .line 401
    invoke-static {v1, v0}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    .line 453
    new-instance v1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    .line 459
    sget-object v1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->background:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_55

    .line 461
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x64

    .line 460
    invoke-virtual {v0, v3, v4, v2}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Optional;

    goto :goto_5b

    .line 461
    :cond_55
    invoke-virtual {v0}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Optional;

    .line 462
    :goto_5b
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-eqz v2, :cond_68

    .line 463
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    return-object v0

    :cond_68
    if-eqz v1, :cond_a0

    const/4 p0, 0x0

    return-object p0

    .line 394
    :cond_6c
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    const-string v1, "{}: cannot measure timestamp resolution of unborn directory {}"

    .line 396
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    .line 394
    invoke-interface {v0, v1, v2, p0}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 397
    sget-object p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_FILESTORE_ATTRIBUTES:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;
    :try_end_7b
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_7b} :catch_94
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_7b} :catch_92
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_7b} :catch_90
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_1 .. :try_end_7b} :catch_a0
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_7b} :catch_a0
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_7b} :catch_7c

    return-object p0

    :catch_7c
    move-exception v0

    .line 474
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 475
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_a0

    :catch_90
    move-exception v0

    goto :goto_95

    :catch_92
    move-exception v0

    goto :goto_95

    :catch_94
    move-exception v0

    .line 470
    :goto_95
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 477
    :catch_a0
    :cond_a0
    :goto_a0
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    const-string v1, "{}: use fallback timestamp resolution for directory {}"

    .line 478
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    .line 477
    invoke-interface {v0, v1, v2, p0}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 479
    sget-object p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_FILESTORE_ATTRIBUTES:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    return-object p0
.end method

.method private static getFsResolution(Ljava/nio/file/FileStore;Ljava/nio/file/Path;Ljava/nio/file/Path;)Ljava/time/Duration;
    .registers 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p2

    .line 588
    invoke-interface/range {p2 .. p2}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/nio/file/LinkOption;

    .line 589
    invoke-static {v0, v3}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v3

    .line 590
    invoke-virtual {v3}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v4

    .line 592
    sget-object v5, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_TIMESTAMP_RESOLUTION:Ljava/time/Duration;

    .line 593
    sget-wide v6, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->MINIMUM_RESOLUTION_NANOS:J

    .line 594
    sget-wide v8, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->ONE_SECOND:J

    .line 595
    sget-object v10, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5}, Ljava/time/Duration;->toMillis()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v10

    const/4 v12, 0x2

    new-array v13, v12, [J

    .line 598
    sget-wide v14, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->ONE_MICROSECOND:J

    aput-wide v14, v13, v2

    sget-wide v14, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->ONE_MILLISECOND:J

    const/16 v16, 0x1

    aput-wide v14, v13, v16

    move v14, v2

    :goto_2f
    const-wide/16 v17, 0x1

    const-wide/16 v19, 0x0

    if-lt v14, v12, :cond_39

    move-object v13, v3

    :goto_36
    move-wide/from16 v2, v19

    goto :goto_8c

    :cond_39
    move-object/from16 v21, v3

    .line 599
    aget-wide v2, v13, v14

    .line 600
    sget-wide v22, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->ONE_MILLISECOND:J

    cmp-long v22, v2, v22

    if-ltz v22, :cond_51

    .line 602
    invoke-virtual {v4, v2, v3}, Ljava/time/Instant;->plusNanos(J)Ljava/time/Instant;

    move-result-object v22

    move-object/from16 v24, v13

    invoke-virtual/range {v22 .. v22}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v12

    .line 601
    invoke-virtual {v1, v12, v13}, Ljava/io/File;->setLastModified(J)Z

    goto :goto_5e

    :cond_51
    move-object/from16 v24, v13

    .line 605
    invoke-virtual {v4, v2, v3}, Ljava/time/Instant;->plusNanos(J)Ljava/time/Instant;

    move-result-object v12

    invoke-static {v12}, Ljava/nio/file/attribute/FileTime;->from(Ljava/time/Instant;)Ljava/nio/file/attribute/FileTime;

    move-result-object v12

    .line 604
    invoke-static {v0, v12}, Ljava/nio/file/Files;->setLastModifiedTime(Ljava/nio/file/Path;Ljava/nio/file/attribute/FileTime;)Ljava/nio/file/Path;

    :goto_5e
    const/4 v12, 0x0

    new-array v13, v12, [Ljava/nio/file/LinkOption;

    .line 607
    invoke-static {v0, v13}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v12

    move-object/from16 v13, v21

    .line 608
    invoke-virtual {v12, v13}, Ljava/nio/file/attribute/FileTime;->compareTo(Ljava/nio/file/attribute/FileTime;)I

    move-result v21

    if-lez v21, :cond_187

    .line 609
    invoke-virtual {v12}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v12

    invoke-static {v4, v12}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v12

    .line 610
    invoke-virtual {v12}, Ljava/time/Duration;->isZero()Z

    move-result v21

    if-nez v21, :cond_184

    invoke-virtual {v12}, Ljava/time/Duration;->isNegative()Z

    move-result v21

    if-nez v21, :cond_184

    .line 611
    invoke-virtual {v12, v5}, Ljava/time/Duration;->compareTo(Ljava/time/Duration;)I

    move-result v21

    if-gez v21, :cond_184

    move-wide v8, v2

    move-object v5, v12

    move-wide/from16 v10, v17

    goto :goto_36

    :goto_8c
    cmp-long v12, v10, v2

    if-gtz v12, :cond_92

    goto/16 :goto_17b

    :cond_92
    add-long v21, v10, v2

    const-wide/16 v24, 0x2

    .line 624
    div-long v21, v21, v24

    cmp-long v12, v21, v19

    if-nez v12, :cond_b9

    const-wide/16 v21, 0xa

    .line 627
    div-long v21, v8, v21

    cmp-long v12, v21, v6

    if-gez v12, :cond_a6

    goto/16 :goto_17b

    .line 631
    :cond_a6
    div-long v8, v8, v21

    mul-long/2addr v10, v8

    mul-long/2addr v2, v8

    add-long v8, v10, v2

    .line 634
    div-long v8, v8, v24

    move-wide/from16 v24, v2

    move-wide/from16 v28, v8

    move-wide/from16 v8, v21

    move-wide/from16 v21, v10

    move-wide/from16 v10, v28

    goto :goto_c1

    :cond_b9
    move-wide/from16 v24, v2

    move-wide/from16 v28, v10

    move-wide/from16 v10, v21

    move-wide/from16 v21, v28

    :goto_c1
    mul-long v2, v10, v8

    .line 637
    sget-wide v26, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->ONE_MILLISECOND:J

    cmp-long v12, v8, v26

    if-ltz v12, :cond_d5

    .line 639
    invoke-virtual {v4, v2, v3}, Ljava/time/Instant;->plusNanos(J)Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    .line 638
    invoke-virtual {v1, v2, v3}, Ljava/io/File;->setLastModified(J)Z

    goto :goto_e0

    .line 642
    :cond_d5
    invoke-virtual {v4, v2, v3}, Ljava/time/Instant;->plusNanos(J)Ljava/time/Instant;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/attribute/FileTime;->from(Ljava/time/Instant;)Ljava/nio/file/attribute/FileTime;

    move-result-object v2

    .line 641
    invoke-static {v0, v2}, Ljava/nio/file/Files;->setLastModifiedTime(Ljava/nio/file/Path;Ljava/nio/file/attribute/FileTime;)Ljava/nio/file/Path;

    :goto_e0
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/nio/file/LinkOption;

    .line 644
    invoke-static {v0, v3}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v2

    .line 645
    invoke-virtual {v2, v13}, Ljava/nio/file/attribute/FileTime;->compareTo(Ljava/nio/file/attribute/FileTime;)I

    move-result v3

    const/4 v12, 0x6

    const/4 v14, 0x5

    const/16 v26, 0x4

    const/16 v27, 0x3

    if-lez v3, :cond_158

    .line 648
    invoke-virtual {v2}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v3

    invoke-static {v4, v3}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v3

    .line 649
    invoke-virtual {v3}, Ljava/time/Duration;->isZero()Z

    move-result v21

    if-nez v21, :cond_133

    invoke-virtual {v3}, Ljava/time/Duration;->isNegative()Z

    move-result v21

    if-eqz v21, :cond_108

    goto :goto_133

    .line 654
    :cond_108
    invoke-virtual {v3, v5}, Ljava/time/Duration;->compareTo(Ljava/time/Duration;)I

    move-result v2

    if-lez v2, :cond_12e

    .line 655
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->logLargerFiletimeDiff:Ljava/lang/String;

    new-array v2, v14, [Ljava/lang/Object;

    .line 656
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v2, v6

    aput-object p0, v2, v16

    const/4 v4, 0x2

    aput-object p1, v2, v4

    aput-object v3, v2, v27

    aput-object v5, v2, v26

    .line 655
    invoke-interface {v0, v1, v2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_17b

    :cond_12e
    move-object v5, v3

    move-wide/from16 v2, v24

    goto/16 :goto_8c

    .line 650
    :cond_133
    :goto_133
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->logInconsistentFiletimeDiff:Ljava/lang/String;

    const/4 v4, 0x7

    new-array v4, v4, [Ljava/lang/Object;

    .line 651
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v4, v7

    aput-object p0, v4, v16

    const/4 v6, 0x2

    aput-object p1, v4, v6

    aput-object v2, v4, v27

    aput-object v13, v4, v26

    aput-object v3, v4, v14

    aput-object v5, v4, v12

    .line 650
    invoke-interface {v0, v1, v4}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_17b

    :cond_158
    if-gez v3, :cond_17c

    .line 661
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->logSmallerFiletime:Ljava/lang/String;

    new-array v3, v12, [Ljava/lang/Object;

    .line 662
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    const/4 v12, 0x0

    aput-object v4, v3, v12

    aput-object p0, v3, v16

    const/4 v15, 0x2

    aput-object p1, v3, v15

    aput-object v2, v3, v27

    aput-object v13, v3, v26

    aput-object v5, v3, v14

    .line 661
    invoke-interface {v0, v1, v3}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_17b
    return-object v5

    :cond_17c
    const/4 v12, 0x0

    const/4 v15, 0x2

    add-long v2, v10, v17

    move-wide/from16 v10, v21

    goto/16 :goto_8c

    :cond_184
    const/4 v12, 0x0

    const/4 v15, 0x2

    goto :goto_18e

    :cond_187
    const/4 v12, 0x0

    const/4 v15, 0x2

    .line 619
    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    move-wide v6, v2

    :goto_18e
    add-int/lit8 v14, v14, 0x1

    move v2, v12

    move-object v3, v13

    move v12, v15

    move-object/from16 v13, v24

    goto/16 :goto_2f
.end method

.method private static getUnit(J)Ljava/util/concurrent/TimeUnit;
    .registers 4

    const-wide/32 v0, 0x30d40

    cmp-long v0, p0, v0

    if-gez v0, :cond_a

    .line 813
    sget-object p0, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    goto :goto_16

    :cond_a
    const-wide/32 v0, 0xbebc200

    cmp-long p0, p0, v0

    if-gez p0, :cond_14

    .line 815
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    goto :goto_16

    .line 817
    :cond_14
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    :goto_16
    return-object p0
.end method

.method static synthetic lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    .line 269
    new-instance v0, Ljava/lang/Thread;

    .line 270
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JGit-FileStoreAttributeReader-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 271
    sget-object v2, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->threadNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 270
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 269
    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 274
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$1(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    .line 293
    new-instance v0, Ljava/lang/Thread;

    .line 294
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JGit-FileStoreAttributeWriter-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 295
    sget-object v2, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->threadNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 294
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 293
    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 297
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$2()V
    .registers 4

    .line 305
    :try_start_0
    sget-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->SAVE_RUNNER:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 306
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x64

    invoke-interface {v0, v2, v3, v1}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_c

    :catch_c
    return-void
.end method

.method static synthetic lambda$3(Ljava/nio/file/FileStore;Ljava/nio/file/Path;)Ljava/util/Optional;
    .registers 10

    .line 402
    sget-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->locks:Ljava/util/Map;

    .line 403
    new-instance v1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda5;-><init>()V

    .line 402
    invoke-interface {v0, p0, v1}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/locks/Lock;

    .line 404
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result v2

    if-nez v2, :cond_25

    .line 405
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object p0

    const-string v0, "{}: couldn\'t get lock to measure timestamp resolution in {}"

    .line 407
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    .line 405
    invoke-interface {p0, v0, v1, p1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 408
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 411
    :cond_25
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 416
    :try_start_28
    sget-object v2, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->attributeCache:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    if-eqz v3, :cond_3d

    .line 418
    invoke-static {v3}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1
    :try_end_36
    .catchall {:try_start_28 .. :try_end_36} :catchall_a6

    .line 448
    :goto_36
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 449
    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    .line 420
    :cond_3d
    :try_start_3d
    invoke-static {p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->readFromConfig(Ljava/nio/file/FileStore;)Ljava/util/Optional;

    move-result-object v4

    .line 421
    invoke-virtual {v4}, Ljava/util/Optional;->isPresent()Z

    move-result v5

    if-eqz v5, :cond_57

    .line 422
    invoke-virtual {v4}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_50
    .catchall {:try_start_3d .. :try_end_50} :catchall_a6

    .line 448
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 449
    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v4

    .line 426
    :cond_57
    :try_start_57
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->measureFsTimestampResolution(Ljava/nio/file/FileStore;Ljava/nio/file/Path;)Ljava/util/Optional;

    move-result-object v4

    .line 428
    invoke-virtual {v4}, Ljava/util/Optional;->isPresent()Z

    move-result v5

    if-eqz v5, :cond_a1

    .line 429
    new-instance v3, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    .line 430
    invoke-virtual {v4}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/time/Duration;

    .line 429
    invoke-direct {v3, v4}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;-><init>(Ljava/time/Duration;)V

    .line 431
    invoke-interface {v2, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    iget-object v2, v3, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->fsTimestampResolution:Ljava/time/Duration;

    .line 435
    invoke-virtual {v2}, Ljava/time/Duration;->toNanos()J

    move-result-wide v4

    const-wide/32 v6, 0x5f5e100

    cmp-long v2, v4, v6

    if-gez v2, :cond_82

    .line 436
    invoke-static {p1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->measureMinimalRacyInterval(Ljava/nio/file/Path;)Ljava/time/Duration;

    move-result-object p1

    iput-object p1, v3, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->minimalRacyInterval:Ljava/time/Duration;

    .line 439
    :cond_82
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object p1

    invoke-interface {p1}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result p1

    if-eqz p1, :cond_97

    .line 440
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object p1

    invoke-virtual {v3}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 443
    :cond_97
    sget-object p1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->SAVE_RUNNER:Ljava/util/concurrent/ExecutorService;

    .line 444
    new-instance v2, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v3}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda6;-><init>(Ljava/nio/file/FileStore;Lorg/eclipse/jgit/util/FS$FileStoreAttributes;)V

    .line 443
    invoke-interface {p1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 446
    :cond_a1
    invoke-static {v3}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1
    :try_end_a5
    .catchall {:try_start_57 .. :try_end_a5} :catchall_a6

    goto :goto_36

    :catchall_a6
    move-exception p1

    .line 448
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 449
    sget-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->locks:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    throw p1
.end method

.method static synthetic lambda$4(Ljava/nio/file/FileStore;)Ljava/util/concurrent/locks/Lock;
    .registers 1

    .line 403
    new-instance p0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$5(Ljava/nio/file/FileStore;Lorg/eclipse/jgit/util/FS$FileStoreAttributes;)V
    .registers 2

    .line 444
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->saveToConfig(Ljava/nio/file/FileStore;Lorg/eclipse/jgit/util/FS$FileStoreAttributes;)V

    return-void
.end method

.method static synthetic lambda$6(Ljava/lang/Throwable;)Ljava/util/Optional;
    .registers 3

    .line 454
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 455
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private static measureClockResolution()Ljava/time/Duration;
    .registers 5

    .line 673
    sget-object v0, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    const/4 v1, 0x0

    :goto_3
    const/16 v2, 0xa

    if-lt v1, v2, :cond_8

    return-object v0

    .line 675
    :cond_8
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v2

    move-object v3, v2

    .line 677
    :goto_d
    invoke-virtual {v3, v2}, Ljava/time/Instant;->compareTo(Ljava/time/Instant;)I

    move-result v4

    if-lez v4, :cond_21

    .line 680
    invoke-static {v2, v3}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v2

    .line 681
    invoke-virtual {v2, v0}, Ljava/time/Duration;->compareTo(Ljava/time/Duration;)I

    move-result v3

    if-lez v3, :cond_1e

    move-object v0, v2

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 678
    :cond_21
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v3

    goto :goto_d
.end method

.method private static measureFsTimestampResolution(Ljava/nio/file/FileStore;Ljava/nio/file/Path;)Ljava/util/Optional;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/FileStore;",
            "Ljava/nio/file/Path;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/time/Duration;",
            ">;"
        }
    .end annotation

    .line 554
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    invoke-interface {v0}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-eqz v0, :cond_23

    .line 555
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    new-array v5, v3, [Ljava/lang/Object;

    .line 556
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    aput-object v6, v5, v4

    aput-object p0, v5, v2

    aput-object p1, v5, v1

    const-string v6, "{}: start measure timestamp resolution {} in {}"

    .line 555
    invoke-interface {v0, v6, v5}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 558
    :cond_23
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, ".probe-"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    .line 560
    :try_start_3a
    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->deleteOnExit()V

    new-array v5, v4, [Ljava/nio/file/attribute/FileAttribute;

    .line 561
    invoke-static {v0, v5}, Ljava/nio/file/Files;->createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    .line 562
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getFsResolution(Ljava/nio/file/FileStore;Ljava/nio/file/Path;Ljava/nio/file/Path;)Ljava/time/Duration;

    move-result-object v5

    .line 563
    invoke-static {}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->measureClockResolution()Ljava/time/Duration;

    move-result-object v6

    .line 564
    invoke-virtual {v5, v6}, Ljava/time/Duration;->plus(Ljava/time/Duration;)Ljava/time/Duration;

    move-result-object v5

    .line 565
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v6

    invoke-interface {v6}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v6

    if-eqz v6, :cond_74

    .line 566
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v6

    const-string v7, "{}: end measure timestamp resolution {} in {}; got {}"

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    .line 568
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    aput-object v9, v8, v4

    aput-object p0, v8, v2

    aput-object p1, v8, v1

    aput-object v5, v8, v3

    .line 566
    invoke-interface {v6, v7, v8}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 570
    :cond_74
    invoke-static {v5}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0
    :try_end_78
    .catch Ljava/lang/SecurityException; {:try_start_3a .. :try_end_78} :catch_98
    .catch Ljava/nio/file/AccessDeniedException; {:try_start_3a .. :try_end_78} :catch_8b
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_78} :catch_7e
    .catchall {:try_start_3a .. :try_end_78} :catchall_7c

    .line 581
    invoke-static {v0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->deleteProbe(Ljava/nio/file/Path;)V

    return-object p0

    :catchall_7c
    move-exception p0

    goto :goto_ac

    :catch_7e
    move-exception p0

    .line 579
    :try_start_7f
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/IOException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a4

    :catch_8b
    move-exception p0

    .line 577
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object p1

    invoke-virtual {p0}, Ljava/nio/file/AccessDeniedException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, p0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a4

    :catch_98
    move-exception p0

    .line 575
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/SecurityException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, p0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_a4
    .catchall {:try_start_7f .. :try_end_a4} :catchall_7c

    .line 581
    :goto_a4
    invoke-static {v0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->deleteProbe(Ljava/nio/file/Path;)V

    .line 583
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 581
    :goto_ac
    invoke-static {v0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->deleteProbe(Ljava/nio/file/Path;)V

    .line 582
    throw p0
.end method

.method private static measureMinimalRacyInterval(Ljava/nio/file/Path;)Ljava/time/Duration;
    .registers 11

    .line 484
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    const-string v1, "{}: start measure minimal racy interval in {}"

    .line 485
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    .line 484
    invoke-interface {v0, v1, v2, p0}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 489
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 490
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ".probe-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    .line 491
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    const-wide/16 v2, 0x3

    invoke-virtual {v1, v2, v3}, Ljava/time/Instant;->plusSeconds(J)Ljava/time/Instant;

    move-result-object v1

    .line 493
    :try_start_33
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->deleteOnExit()V

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/nio/file/attribute/FileAttribute;

    .line 494
    invoke-static {p0, v3}, Ljava/nio/file/Files;->createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    const-wide/16 v3, 0x0

    move v5, v2

    move v6, v5

    :cond_44
    const/4 v7, 0x1

    add-int/2addr v5, v7

    const-string v8, "a"

    .line 497
    invoke-static {p0, v8}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->write(Ljava/nio/file/Path;Ljava/lang/String;)V

    .line 498
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v8

    invoke-static {v8}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v8

    .line 499
    invoke-static {p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->read(Ljava/nio/file/Path;)Ljava/lang/String;

    const-string v9, "b"

    .line 500
    invoke-static {p0, v9}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->write(Ljava/nio/file/Path;Ljava/lang/String;)V

    .line 501
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v8, v9}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v9

    if-nez v9, :cond_76

    .line 502
    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastDelta()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 503
    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastRacyThreshold()J

    move-result-wide v3

    add-int/lit8 v6, v6, 0x1

    .line 506
    :cond_76
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/time/Instant;->compareTo(Ljava/time/Instant;)I

    move-result v8
    :try_end_7e
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_7e} :catch_111
    .catchall {:try_start_33 .. :try_end_7e} :catchall_10f

    if-ltz v8, :cond_44

    .line 511
    invoke-static {p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->deleteProbe(Ljava/nio/file/Path;)V

    if-lez v6, :cond_ff

    .line 514
    new-instance p0, Lorg/eclipse/jgit/util/Stats;

    invoke-direct {p0}, Lorg/eclipse/jgit/util/Stats;-><init>()V

    .line 515
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_f0

    .line 518
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/Object;

    .line 524
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    const/4 v2, 0x2

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/Stats;->min()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/Stats;->max()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    .line 525
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/Stats;->avg()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/Stats;->stddev()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v1, v3

    const-string v2, "delta [ns] since modification FileSnapshot failed to detect\ncount, failures, racy limit [ns], delta min [ns], delta max [ns], delta avg [ns], delta stddev [ns]\n{}, {}, {}, {}, {}, {}, {}"

    .line 518
    invoke-interface {v0, v2, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 527
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/Stats;->max()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Double;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofNanos(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 515
    :cond_f0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 516
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    long-to-double v8, v8

    invoke-virtual {p0, v8, v9}, Lorg/eclipse/jgit/util/Stats;->add(D)V

    goto :goto_8e

    .line 531
    :cond_ff
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object p0

    const-string v0, "{}: no failures when measuring minimal racy interval"

    .line 532
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    .line 531
    invoke-interface {p0, v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    .line 533
    sget-object p0, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    return-object p0

    :catchall_10f
    move-exception v0

    goto :goto_123

    :catch_111
    move-exception v0

    .line 508
    :try_start_112
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 509
    sget-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_MIN_RACY_INTERVAL:Ljava/time/Duration;
    :try_end_11f
    .catchall {:try_start_112 .. :try_end_11f} :catchall_10f

    .line 511
    invoke-static {p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->deleteProbe(Ljava/nio/file/Path;)V

    return-object v0

    :goto_123
    invoke-static {p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->deleteProbe(Ljava/nio/file/Path;)V

    .line 512
    throw v0
.end method

.method private static read(Ljava/nio/file/Path;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 548
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object p0

    .line 549
    new-instance v0, Ljava/lang/String;

    array-length v1, p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0
.end method

.method private static readFromConfig(Ljava/nio/file/FileStore;)Ljava/util/Optional;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/FileStore;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/eclipse/jgit/util/FS$FileStoreAttributes;",
            ">;"
        }
    .end annotation

    .line 701
    :try_start_0
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getUserConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_55
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_0 .. :try_end_8} :catch_53

    .line 706
    invoke-static {p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getConfigKey(Ljava/nio/file/FileStore;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "filesystem"

    const-string v4, "timestampResolution"

    .line 710
    sget-object v8, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->UNDEFINED_DURATION:Ljava/time/Duration;

    invoke-virtual {v8}, Ljava/time/Duration;->toNanos()J

    move-result-wide v5

    sget-object v7, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v1, v0

    move-object v3, p0

    .line 707
    invoke-virtual/range {v1 .. v7}, Lorg/eclipse/jgit/lib/StoredConfig;->getTimeUnit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/time/Duration;->ofNanos(J)Ljava/time/Duration;

    move-result-object v9

    .line 711
    invoke-virtual {v8, v9}, Ljava/time/Duration;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 712
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    :cond_2d
    const-string v2, "filesystem"

    const-string v4, "minRacyThreshold"

    .line 717
    invoke-virtual {v8}, Ljava/time/Duration;->toNanos()J

    move-result-wide v5

    sget-object v7, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v1, v0

    move-object v3, p0

    .line 714
    invoke-virtual/range {v1 .. v7}, Lorg/eclipse/jgit/lib/StoredConfig;->getTimeUnit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofNanos(J)Ljava/time/Duration;

    move-result-object p0

    .line 718
    new-instance v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    invoke-direct {v0, v9}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;-><init>(Ljava/time/Duration;)V

    .line 719
    invoke-virtual {v8, p0}, Ljava/time/Duration;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    .line 720
    iput-object p0, v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->minimalRacyInterval:Ljava/time/Duration;

    .line 722
    :cond_4e
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    :catch_53
    move-exception p0

    goto :goto_56

    :catch_55
    move-exception p0

    .line 703
    :goto_56
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v0

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->readFileStoreAttributesFailed:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 704
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private static saveToConfig(Ljava/nio/file/FileStore;Lorg/eclipse/jgit/util/FS$FileStoreAttributes;)V
    .registers 21

    const-string v0, "%d %s"

    const-string v1, "filesystem"

    .line 729
    :try_start_4
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/SystemReader;->getJGitConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v2
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_c} :catch_ec
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_4 .. :try_end_c} :catch_ea

    .line 734
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getFsTimestampResolution()Ljava/time/Duration;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/Duration;->toNanos()J

    move-result-wide v3

    .line 735
    invoke-static {v3, v4}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getUnit(J)Ljava/util/concurrent/TimeUnit;

    move-result-object v5

    .line 737
    sget-object v6, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    .line 736
    invoke-virtual {v5, v3, v4, v6}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v3

    .line 739
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getMinimalRacyInterval()Ljava/time/Duration;

    move-result-object v6

    invoke-virtual {v6}, Ljava/time/Duration;->toNanos()J

    move-result-wide v6

    .line 740
    invoke-static {v6, v7}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getUnit(J)Ljava/util/concurrent/TimeUnit;

    move-result-object v8

    .line 742
    sget-object v9, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v8, v6, v7, v9}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v6

    .line 747
    invoke-static/range {p0 .. p0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getConfigKey(Ljava/nio/file/FileStore;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    move v11, v10

    move v12, v11

    :goto_37
    if-nez v11, :cond_e9

    const/4 v13, 0x5

    if-lt v12, v13, :cond_3e

    goto/16 :goto_e9

    :cond_3e
    const/4 v14, 0x2

    :try_start_3f
    const-string v13, "timestampResolution"

    new-array v15, v14, [Ljava/lang/Object;

    .line 754
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    aput-object v16, v15, v10

    .line 755
    invoke-virtual {v5}, Ljava/util/concurrent/TimeUnit;->name()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x1

    aput-object v16, v15, v17

    .line 753
    invoke-static {v0, v15}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    .line 750
    invoke-virtual {v2, v1, v9, v13, v15}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v13, "minRacyThreshold"

    new-array v15, v14, [Ljava/lang/Object;

    .line 760
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    aput-object v16, v15, v10

    .line 761
    invoke-virtual {v8}, Ljava/util/concurrent/TimeUnit;->name()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x1

    aput-object v16, v15, v17

    .line 759
    invoke-static {v0, v15}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    .line 756
    invoke-virtual {v2, v1, v9, v13, v15}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 762
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V
    :try_end_7c
    .catch Lorg/eclipse/jgit/errors/LockFailedException; {:try_start_3f .. :try_end_7c} :catch_96
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_7c} :catch_7e

    const/4 v11, 0x1

    goto :goto_37

    :catch_7e
    move-exception v0

    .line 783
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v1

    .line 784
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotSaveConfig:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v10

    .line 783
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_e9

    :catch_96
    add-int/lit8 v12, v12, 0x1

    const/4 v13, 0x5

    if-ge v12, v13, :cond_c2

    const-wide/16 v15, 0x64

    .line 769
    :try_start_9d
    invoke-static/range {v15 .. v16}, Ljava/lang/Thread;->sleep(J)V

    .line 770
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v13

    const-string v15, "locking {} failed, retries {}/{}"

    const/4 v14, 0x3

    new-array v14, v14, [Ljava/lang/Object;

    aput-object v2, v14, v10

    .line 771
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v18, 0x1

    aput-object v17, v14, v18

    const/16 v17, 0x5

    .line 772
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v16, 0x2

    aput-object v17, v14, v16

    .line 770
    invoke-interface {v13, v15, v14}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_37

    .line 774
    :cond_c2
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v13

    .line 775
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v14

    iget-object v14, v14, Lorg/eclipse/jgit/internal/JGitText;->lockFailedRetry:Ljava/lang/String;

    const/4 v15, 0x2

    new-array v15, v15, [Ljava/lang/Object;

    aput-object v2, v15, v10

    .line 776
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v17, 0x1

    aput-object v16, v15, v17

    .line 774
    invoke-static {v14, v15}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v13, v14}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V
    :try_end_e0
    .catch Ljava/lang/InterruptedException; {:try_start_9d .. :try_end_e0} :catch_e2

    goto/16 :goto_37

    .line 779
    :catch_e2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_e9
    :goto_e9
    return-void

    :catch_ea
    move-exception v0

    goto :goto_ed

    :catch_ec
    move-exception v0

    .line 731
    :goto_ed
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v1

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->saveFileStoreAttributesFailed:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static setBackground(Z)V
    .registers 2

    .line 323
    sget-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->background:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method private static write(Ljava/nio/file/Path;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 537
    invoke-interface {p0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 539
    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FileUtils;->mkdirs(Ljava/io/File;Z)V

    :cond_e
    const/4 v0, 0x0

    .line 541
    :try_start_f
    new-instance v1, Ljava/io/OutputStreamWriter;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v2}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object p0

    .line 542
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 541
    invoke-direct {v1, p0, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_1d
    .catchall {:try_start_f .. :try_end_1d} :catchall_29

    .line 543
    :try_start_1d
    invoke-virtual {v1, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_24

    .line 544
    :try_start_20
    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    return-void

    :catchall_24
    move-exception v0

    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    throw v0
    :try_end_29
    .catchall {:try_start_20 .. :try_end_29} :catchall_29

    :catchall_29
    move-exception p0

    if-eqz v0, :cond_32

    if-eq v0, p0, :cond_31

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31
    move-object p0, v0

    :cond_32
    throw p0
.end method


# virtual methods
.method public getFsTimestampResolution()Ljava/time/Duration;
    .registers 2

    .line 840
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->fsTimestampResolution:Ljava/time/Duration;

    return-object v0
.end method

.method public getMinimalRacyInterval()Ljava/time/Duration;
    .registers 2

    .line 832
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->minimalRacyInterval:Ljava/time/Duration;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 861
    iget-object v1, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->fsTimestampResolution:Ljava/time/Duration;

    invoke-virtual {v1}, Ljava/time/Duration;->toNanos()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 862
    iget-object v1, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->minimalRacyInterval:Ljava/time/Duration;

    invoke-virtual {v1}, Ljava/time/Duration;->toNanos()J

    move-result-wide v1

    div-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "FileStoreAttributes[fsTimestampResolution=%,d \u00b5s, minimalRacyInterval=%,d \u00b5s]"

    .line 858
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 2

    invoke-static {p1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda1 (org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 2

    invoke-static {p1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->lambda$1(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda2 (org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->lambda$2()V

    return-void
.end method

###### Class org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda3 (org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Ljava/nio/file/FileStore;

.field public final synthetic f$1:Ljava/nio/file/Path;


# direct methods
.method public synthetic constructor <init>(Ljava/nio/file/FileStore;Ljava/nio/file/Path;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda3;->f$0:Ljava/nio/file/FileStore;

    iput-object p2, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda3;->f$1:Ljava/nio/file/Path;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda3;->f$0:Ljava/nio/file/FileStore;

    iget-object v1, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda3;->f$1:Ljava/nio/file/Path;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->lambda$3(Ljava/nio/file/FileStore;Ljava/nio/file/Path;)Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda4 (org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda4;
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

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->lambda$6(Ljava/lang/Throwable;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda5 (org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda5;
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

    invoke-static {p1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->lambda$4(Ljava/nio/file/FileStore;)Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda6 (org.eclipse.jgit.util.FS$FileStoreAttributes$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/nio/file/FileStore;

.field public final synthetic f$1:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;


# direct methods
.method public synthetic constructor <init>(Ljava/nio/file/FileStore;Lorg/eclipse/jgit/util/FS$FileStoreAttributes;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda6;->f$0:Ljava/nio/file/FileStore;

    iput-object p2, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda6;->f$1:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda6;->f$0:Ljava/nio/file/FileStore;

    iget-object v1, p0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes$$ExternalSyntheticLambda6;->f$1:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->lambda$5(Ljava/nio/file/FileStore;Lorg/eclipse/jgit/util/FS$FileStoreAttributes;)V

    return-void
.end method

###### Class org.eclipse.jgit.util.FS.GobblerThread (org.eclipse.jgit.util.FS$GobblerThread)
.class Lorg/eclipse/jgit/util/FS$GobblerThread;
.super Ljava/lang/Thread;
.source "FS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/FS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GobblerThread"
.end annotation


# static fields
.field private static final PROCESS_EXIT_TIMEOUT:I = 0x5


# instance fields
.field private final desc:Ljava/lang/String;

.field private final dir:Ljava/lang/String;

.field final errorMessage:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final exception:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/Throwable;",
            ">;"
        }
    .end annotation
.end field

.field final fail:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final p:Ljava/lang/Process;


# direct methods
.method constructor <init>(Ljava/lang/Process;[Ljava/lang/String;Ljava/io/File;)V
    .registers 5

    .line 1446
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1442
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->fail:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1443
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->errorMessage:Ljava/util/concurrent/atomic/AtomicReference;

    .line 1444
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->exception:Ljava/util/concurrent/atomic/AtomicReference;

    .line 1447
    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    .line 1448
    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->desc:Ljava/lang/String;

    .line 1449
    invoke-static {p3}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->dir:Ljava/lang/String;

    return-void
.end method

.method private setError(Ljava/io/IOException;Ljava/lang/String;I)V
    .registers 8

    .line 1498
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->exception:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 1499
    iget-object p1, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->errorMessage:Ljava/util/concurrent/atomic/AtomicReference;

    .line 1500
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfCommand:Ljava/lang/String;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 1501
    iget-object v3, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->desc:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->dir:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v1, v2

    const/4 p3, 0x3

    aput-object p2, v1, p3

    .line 1499
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method private waitForProcessCompletion(Ljava/io/IOException;)Z
    .registers 9

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1481
    :try_start_3
    iget-object v3, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x5

    invoke-virtual {v3, v5, v6, v4}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3

    if-nez v3, :cond_30

    .line 1483
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->commandClosedStderrButDidntExit:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 1484
    iget-object v5, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->desc:Ljava/lang/String;

    aput-object v5, v4, v1

    const/4 v5, 0x5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v2

    .line 1482
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, v3, v0}, Lorg/eclipse/jgit/util/FS$GobblerThread;->setError(Ljava/io/IOException;Ljava/lang/String;I)V

    .line 1485
    iget-object v3, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->fail:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_2f
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_2f} :catch_31

    return v1

    :cond_30
    return v2

    .line 1490
    :catch_31
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->threadInterruptedWhileRunning:Ljava/lang/String;

    new-array v4, v2, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->desc:Ljava/lang/String;

    aput-object v5, v4, v1

    .line 1489
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, v3, v0}, Lorg/eclipse/jgit/util/FS$GobblerThread;->setError(Ljava/io/IOException;Ljava/lang/String;I)V

    .line 1491
    iget-object p1, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->fail:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v1
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 1454
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1455
    :try_start_7
    iget-object v3, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    invoke-virtual {v3}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_4e

    .line 1457
    :goto_d
    :try_start_d
    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v4
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_45

    const/4 v5, -0x1

    if-ne v4, v5, :cond_40

    if-eqz v3, :cond_19

    .line 1460
    :try_start_16
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_4e

    .line 1469
    :cond_19
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/util/FS$GobblerThread;->waitForProcessCompletion(Ljava/io/IOException;)Z

    move-result v3

    if-eqz v3, :cond_9e

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_9e

    .line 1470
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    invoke-virtual {v3}, Ljava/lang/Process;->exitValue()I

    move-result v3

    invoke-direct {p0, v2, v0, v3}, Lorg/eclipse/jgit/util/FS$GobblerThread;->setError(Ljava/io/IOException;Ljava/lang/String;I)V

    .line 1471
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->exitValue()I

    move-result v0

    if-eqz v0, :cond_9e

    .line 1472
    :goto_3a
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->fail:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_9e

    :cond_40
    int-to-char v4, v4

    .line 1458
    :try_start_41
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_45

    goto :goto_d

    :catchall_45
    move-exception v4

    if-eqz v3, :cond_4b

    .line 1460
    :try_start_48
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_4b
    throw v4
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_4c

    :catchall_4c
    move-exception v3

    goto :goto_50

    :catchall_4e
    move-exception v3

    move-object v4, v2

    :goto_50
    if-eqz v4, :cond_58

    if-eq v4, v3, :cond_57

    :try_start_54
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_57
    move-object v3, v4

    :cond_58
    throw v3
    :try_end_59
    .catch Ljava/io/IOException; {:try_start_54 .. :try_end_59} :catch_5b
    .catchall {:try_start_54 .. :try_end_59} :catchall_59

    :catchall_59
    move-exception v3

    goto :goto_9f

    :catch_5b
    move-exception v3

    .line 1461
    :try_start_5c
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/util/FS$GobblerThread;->waitForProcessCompletion(Ljava/io/IOException;)Z

    move-result v4

    if-eqz v4, :cond_7c

    iget-object v4, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    invoke-virtual {v4}, Ljava/lang/Process;->exitValue()I

    move-result v4

    if-eqz v4, :cond_7c

    .line 1462
    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    invoke-virtual {v5}, Ljava/lang/Process;->exitValue()I

    move-result v5

    invoke-direct {p0, v3, v4, v5}, Lorg/eclipse/jgit/util/FS$GobblerThread;->setError(Ljava/io/IOException;Ljava/lang/String;I)V

    .line 1463
    iget-object v3, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->fail:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_7c
    .catchall {:try_start_5c .. :try_end_7c} :catchall_59

    .line 1469
    :cond_7c
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/util/FS$GobblerThread;->waitForProcessCompletion(Ljava/io/IOException;)Z

    move-result v3

    if-eqz v3, :cond_9e

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_9e

    .line 1470
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    invoke-virtual {v3}, Ljava/lang/Process;->exitValue()I

    move-result v3

    invoke-direct {p0, v2, v0, v3}, Lorg/eclipse/jgit/util/FS$GobblerThread;->setError(Ljava/io/IOException;Ljava/lang/String;I)V

    .line 1471
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->exitValue()I

    move-result v0

    if-eqz v0, :cond_9e

    goto :goto_3a

    :cond_9e
    :goto_9e
    return-void

    .line 1469
    :goto_9f
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/util/FS$GobblerThread;->waitForProcessCompletion(Ljava/io/IOException;)Z

    move-result v4

    if-eqz v4, :cond_c5

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_c5

    .line 1470
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    invoke-virtual {v4}, Ljava/lang/Process;->exitValue()I

    move-result v4

    invoke-direct {p0, v2, v0, v4}, Lorg/eclipse/jgit/util/FS$GobblerThread;->setError(Ljava/io/IOException;Ljava/lang/String;I)V

    .line 1471
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->exitValue()I

    move-result v0

    if-eqz v0, :cond_c5

    .line 1472
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$GobblerThread;->fail:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1475
    :cond_c5
    throw v3
.end method

###### Class org.eclipse.jgit.util.FS.Holder (org.eclipse.jgit.util.FS$Holder)
.class Lorg/eclipse/jgit/util/FS$Holder;
.super Ljava/lang/Object;
.source "FS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/FS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    .line 2332
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2333
    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$Holder;->value:Ljava/lang/Object;

    return-void
.end method

###### Class org.eclipse.jgit.util.FS.LockToken (org.eclipse.jgit.util.FS$LockToken)
.class public Lorg/eclipse/jgit/util/FS$LockToken;
.super Ljava/lang/Object;
.source "FS.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/FS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LockToken"
.end annotation


# instance fields
.field private isCreated:Z

.field private link:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ZLjava/util/Optional;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Optional<",
            "Ljava/nio/file/Path;",
            ">;)V"
        }
    .end annotation

    .line 1803
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1804
    iput-boolean p1, p0, Lorg/eclipse/jgit/util/FS$LockToken;->isCreated:Z

    .line 1805
    iput-object p2, p0, Lorg/eclipse/jgit/util/FS$LockToken;->link:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 6

    .line 1817
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$LockToken;->link:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1820
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/util/FS$LockToken;->link:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/file/Path;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/nio/file/LinkOption;

    .line 1821
    invoke-static {v0, v2}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_1b

    return-void

    .line 1825
    :cond_1b
    :try_start_1b
    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1e} :catch_1f

    goto :goto_36

    :catch_1f
    move-exception v0

    .line 1827
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->access$0()Lorg/slf4j/Logger;

    move-result-object v2

    .line 1828
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->closeLockTokenFailed:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p0, v4, v1

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1827
    invoke-interface {v2, v1, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_36
    return-void
.end method

.method public isCreated()Z
    .registers 2

    .line 1812
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/FS$LockToken;->isCreated:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1834
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LockToken [lockCreated="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lorg/eclipse/jgit/util/FS$LockToken;->isCreated:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", link="

    .line 1835
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1836
    iget-object v1, p0, Lorg/eclipse/jgit/util/FS$LockToken;->link:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_3b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lorg/eclipse/jgit/util/FS$LockToken;->link:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/file/Path;

    invoke-interface {v2}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3d

    :cond_3b
    const-string v1, "<null>]"

    :goto_3d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1834
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.FS.StreamGobbler (org.eclipse.jgit.util.FS$StreamGobbler)
.class Lorg/eclipse/jgit/util/FS$StreamGobbler;
.super Ljava/lang/Object;
.source "FS.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/FS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StreamGobbler"
.end annotation


# instance fields
.field private in:Ljava/io/InputStream;

.field private out:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 3

    .line 2537
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2538
    iput-object p1, p0, Lorg/eclipse/jgit/util/FS$StreamGobbler;->in:Ljava/io/InputStream;

    .line 2539
    iput-object p2, p0, Lorg/eclipse/jgit/util/FS$StreamGobbler;->out:Ljava/io/OutputStream;

    return-void
.end method


# virtual methods
.method copy()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1000

    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    .line 2555
    :cond_6
    :goto_6
    iget-object v3, p0, Lorg/eclipse/jgit/util/FS$StreamGobbler;->in:Ljava/io/InputStream;

    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_10

    return-void

    :cond_10
    if-nez v2, :cond_6

    .line 2559
    iget-object v4, p0, Lorg/eclipse/jgit/util/FS$StreamGobbler;->out:Ljava/io/OutputStream;

    if-eqz v4, :cond_6

    .line 2561
    :try_start_16
    invoke-virtual {v4, v0, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 2562
    iget-object v3, p0, Lorg/eclipse/jgit/util/FS$StreamGobbler;->out:Ljava/io/OutputStream;

    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_1e} :catch_1f

    goto :goto_6

    :catch_1f
    const/4 v2, 0x1

    goto :goto_6
.end method

.method public run()V
    .registers 1

    .line 2545
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS$StreamGobbler;->copy()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method

###### Class org.eclipse.jgit.util.FS$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.FS$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/FS$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/security/PrivilegedAction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/eclipse/jgit/util/FS;->lambda$0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
