###### Class org.eclipse.jgit.internal.transport.ssh.OpenSshConfigFile (org.eclipse.jgit.internal.transport.ssh.OpenSshConfigFile)
.class public Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;
.super Ljava/lang/Object;
.source "OpenSshConfigFile.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/SshConfigStore;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;,
        Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;,
        Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;
    }
.end annotation


# instance fields
.field private final configFile:Ljava/io/File;

.field private final home:Ljava/io/File;

.field private lastModified:Ljava/time/Instant;

.field private final localUserName:Ljava/lang/String;

.field private state:Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;


# direct methods
.method public constructor <init>(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V
    .registers 4

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->home:Ljava/io/File;

    .line 132
    iput-object p2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->configFile:Ljava/io/File;

    .line 133
    iput-object p3, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->localUserName:Ljava/lang/String;

    .line 134
    new-instance p1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;-><init>(Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->state:Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;

    return-void
.end method

.method static synthetic access$1(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 334
    invoke-static {p0, p1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->patternMatchesHost(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .registers 2

    .line 368
    invoke-static {p0, p1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->toFile(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private static dequote(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "\""

    .line 350
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 351
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1e

    .line 352
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1e
    return-object p0
.end method

.method public static flag(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "yes"

    .line 410
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    const-string v1, "on"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    const-string v1, "true"

    .line 411
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1d

    return v0

    :cond_1d
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$0(Ljava/lang/String;Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;)V
    .registers 3

    .line 167
    invoke-virtual {p2, p0}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 168
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->merge(Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;)V

    :cond_9
    return-void
.end method

.method private parse(Ljava/io/BufferedReader;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 214
    new-instance v1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;-><init>()V

    .line 216
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    :cond_d
    :goto_d
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_14

    return-object v0

    :cond_14
    const/16 v3, 0x23

    .line 225
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, 0x0

    if-ltz v3, :cond_21

    .line 227
    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 229
    :cond_21
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 230
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_d

    :cond_2c
    const-string v3, "[ \t]*[= \t]"

    const/4 v5, 0x2

    .line 233
    invoke-virtual {v2, v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 236
    aget-object v3, v2, v4

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->dequote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 240
    array-length v4, v2

    const/4 v5, 0x1

    if-le v4, v5, :cond_48

    aget-object v2, v2, v5

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    goto :goto_4a

    :cond_48
    const-string v2, ""

    :goto_4a
    const-string v4, "Host"

    .line 242
    invoke-static {v4, v3}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5f

    .line 243
    new-instance v1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->parseList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;-><init>(Ljava/util/List;)V

    .line 244
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 248
    :cond_5f
    invoke-static {v3}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->isListKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_71

    .line 249
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->parseList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->validate(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 250
    invoke-virtual {v1, v3, v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->setValue(Ljava/lang/String;Ljava/util/List;)V

    goto :goto_d

    .line 251
    :cond_71
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    .line 252
    invoke-static {v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->dequote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->validate(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 253
    invoke-virtual {v1, v3, v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_d
.end method

.method private parseList(Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 271
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 273
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_b
    if-lt v2, v1, :cond_e

    goto :goto_2b

    .line 276
    :cond_e
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v3

    if-eqz v3, :cond_1b

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 280
    :cond_1b
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x22

    if-ne v3, v4, :cond_36

    add-int/lit8 v2, v2, 0x1

    .line 281
    invoke-virtual {p1, v4, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-ge v3, v2, :cond_2c

    :goto_2b
    return-object v0

    .line 286
    :cond_2c
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_33
    add-int/lit8 v2, v3, 0x1

    goto :goto_b

    :cond_36
    add-int/lit8 v3, v2, 0x1

    :goto_38
    if-ge v3, v1, :cond_48

    .line 291
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-eqz v4, :cond_45

    goto :goto_48

    :cond_45
    add-int/lit8 v3, v3, 0x1

    goto :goto_38

    .line 294
    :cond_48
    :goto_48
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33
.end method

.method private static patternMatchesHost(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    const/16 v0, 0x2a

    .line 335
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_16

    const/16 v0, 0x3f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_11

    goto :goto_16

    .line 346
    :cond_11
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 338
    :cond_16
    :goto_16
    :try_start_16
    new-instance v0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;-><init>(Ljava/lang/String;Ljava/lang/Character;)V
    :try_end_1c
    .catch Lorg/eclipse/jgit/errors/InvalidPatternException; {:try_start_16 .. :try_end_1c} :catch_24

    .line 342
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->append(Ljava/lang/String;)V

    .line 343
    invoke-virtual {v0}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->isMatch()Z

    move-result p0

    return p0

    :catch_24
    const/4 p0, 0x0

    return p0
.end method

.method public static positive(Ljava/lang/String;)I
    .registers 1

    if-eqz p0, :cond_7

    .line 389
    :try_start_2
    invoke-static {p0}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)I

    move-result p0
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_6} :catch_7

    return p0

    :catch_7
    :cond_7
    const/4 p0, -0x1

    return p0
.end method

.method private declared-synchronized refresh()Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;
    .registers 6

    monitor-enter p0

    .line 191
    :try_start_1
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->configFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/FS;->lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;

    move-result-object v0

    .line 192
    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->lastModified:Ljava/time/Instant;

    invoke-virtual {v0, v1}, Ljava/time/Instant;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45

    .line 193
    new-instance v1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;-><init>(Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;)V
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_49

    .line 195
    :try_start_17
    iget-object v3, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->configFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v3, v4}, Ljava/nio/file/Files;->newBufferedReader(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/io/BufferedReader;

    move-result-object v3
    :try_end_23
    .catchall {:try_start_17 .. :try_end_23} :catchall_36

    .line 196
    :try_start_23
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->parse(Ljava/io/BufferedReader;)Ljava/util/List;

    move-result-object v4

    iput-object v4, v1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;->entries:Ljava/util/List;
    :try_end_29
    .catchall {:try_start_23 .. :try_end_29} :catchall_2f

    if-eqz v3, :cond_41

    .line 197
    :try_start_2b
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    goto :goto_41

    :catchall_2f
    move-exception v2

    if-eqz v3, :cond_35

    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    :cond_35
    throw v2
    :try_end_36
    .catchall {:try_start_2b .. :try_end_36} :catchall_36

    :catchall_36
    move-exception v3

    if-eqz v2, :cond_3f

    if-eq v2, v3, :cond_40

    :try_start_3b
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_40

    :cond_3f
    move-object v2, v3

    :cond_40
    :goto_40
    throw v2
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_41} :catch_41
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_41} :catch_41
    .catchall {:try_start_3b .. :try_end_41} :catchall_49

    .line 200
    :catch_41
    :cond_41
    :goto_41
    :try_start_41
    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->lastModified:Ljava/time/Instant;

    .line 201
    iput-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->state:Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;

    .line 203
    :cond_45
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->state:Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;
    :try_end_47
    .catchall {:try_start_41 .. :try_end_47} :catchall_49

    monitor-exit p0

    return-object v0

    :catchall_49
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private static stripWhitespace(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 358
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-lt v2, v1, :cond_11

    .line 365
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 360
    :cond_11
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 361
    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-nez v4, :cond_1e

    .line 362
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_a
.end method

.method private toCacheKey(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .registers 5

    if-lez p2, :cond_1d

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1d
    if-eqz p3, :cond_3c

    .line 184
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3c

    .line 185
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p3, 0x40

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_3c
    return-object p1
.end method

.method private static toFile(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .registers 4

    const-string v0, "~/"

    .line 369
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_32

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "~"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_32

    .line 372
    :cond_20
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 373
    invoke-virtual {v0}, Ljava/io/File;->isAbsolute()Z

    move-result v1

    if-eqz v1, :cond_2c

    return-object v0

    .line 376
    :cond_2c
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    .line 370
    :cond_32
    :goto_32
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getLocalUserName()Ljava/lang/String;
    .registers 2

    .line 420
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->localUserName:Ljava/lang/String;

    return-object v0
.end method

.method public lookup(Ljava/lang/String;ILjava/lang/String;)Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;
    .registers 13

    .line 154
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->refresh()Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;

    move-result-object v0

    .line 155
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->toCacheKey(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 156
    iget-object v2, v0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;->hosts:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;

    if-eqz v2, :cond_13

    return-object v2

    .line 160
    :cond_13
    new-instance v2, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;

    invoke-direct {v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;-><init>()V

    .line 161
    iget-object v3, v0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 162
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_35

    .line 165
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;

    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->merge(Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;)V

    .line 166
    new-instance v4, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$$ExternalSyntheticLambda2;

    invoke-direct {v4, p1, v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;)V

    invoke-interface {v3, v4}, Ljava/util/Iterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    .line 172
    :cond_35
    iget-object v7, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->localUserName:Ljava/lang/String;

    iget-object v8, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->home:Ljava/io/File;

    move-object v3, v2

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-virtual/range {v3 .. v8}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->substitute(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    .line 173
    iget-object p1, v0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;->hosts:Ljava/util/Map;

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2
.end method

.method public bridge synthetic lookup(Ljava/lang/String;ILjava/lang/String;)Lorg/eclipse/jgit/transport/SshConfigStore$HostConfig;
    .registers 4

    .line 1
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->lookup(Ljava/lang/String;ILjava/lang/String;)Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 949
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OpenSshConfig [home="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->home:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", configFile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->configFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lastModified="

    .line 950
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->lastModified:Ljava/time/Instant;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->state:Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 949
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected validate(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 312
    sget-object v0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    const-string v1, "PreferredAuthentications"

    invoke-interface {v0, p1, v1}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    if-nez p1, :cond_f

    .line 314
    invoke-static {p2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->stripWhitespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    return-object p2
.end method

.method protected validate(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    return-object p2
.end method

###### Class org.eclipse.jgit.internal.transport.ssh.OpenSshConfigFile.HostEntry (org.eclipse.jgit.internal.transport.ssh.OpenSshConfigFile$HostEntry)
.class public Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;
.super Ljava/lang/Object;
.source "OpenSshConfigFile.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/SshConfigStore$HostConfig;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HostEntry"
.end annotation


# static fields
.field private static final ALIASES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LIST_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MULTI_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private listOptions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private multiOptions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private options:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final patterns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 435
    new-instance v0, Ljava/util/TreeSet;

    .line 436
    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    .line 435
    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    sput-object v0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->MULTI_KEYS:Ljava/util/Set;

    const-string v1, "CertificateFile"

    .line 439
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "IdentityFile"

    .line 440
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "LocalForward"

    .line 441
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "RemoteForward"

    .line 442
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "SendEnv"

    .line 443
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 454
    new-instance v0, Ljava/util/TreeSet;

    .line 455
    sget-object v2, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    .line 454
    invoke-direct {v0, v2}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    sput-object v0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->LIST_KEYS:Ljava/util/Set;

    const-string v2, "CanonicalDomains"

    .line 458
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v2, "GlobalKnownHostsFile"

    .line 459
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 460
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "UserKnownHostsFile"

    .line 461
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 468
    new-instance v0, Ljava/util/TreeMap;

    .line 469
    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    .line 468
    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    sput-object v0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->ALIASES:Ljava/util/Map;

    const-string v1, "PubkeyAcceptedKeyTypes"

    const-string v2, "PubkeyAcceptedAlgorithms"

    .line 473
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 488
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 489
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->patterns:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 496
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 497
    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->patterns:Ljava/util/List;

    return-void
.end method

.method public static isListKey(Ljava/lang/String;)Z
    .registers 2

    .line 663
    sget-object v0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->LIST_KEYS:Ljava/util/Set;

    invoke-static {p0}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->toKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private replaceTilde(Ljava/util/List;Ljava/io/File;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 721
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 722
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_14

    return-object v0

    :cond_14
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 723
    invoke-static {v1, p2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->access$2(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d
.end method

.method private substitute(Ljava/util/List;Ljava/lang/String;Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;Z)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 713
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 714
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_14

    return-object v0

    :cond_14
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 715
    invoke-virtual {p3, v1, p2, p4}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->substitute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d
.end method

.method private static toKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 516
    sget-object v0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->ALIASES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_b

    move-object p0, v0

    :cond_b
    return-object p0
.end method


# virtual methods
.method public getMultiValuedOptions()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 833
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    if-nez v0, :cond_d

    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    if-nez v0, :cond_d

    .line 834
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 836
    :cond_d
    new-instance v0, Ljava/util/TreeMap;

    .line 837
    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    .line 836
    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 838
    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    if-eqz v1, :cond_1b

    .line 839
    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 841
    :cond_1b
    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    if-eqz v1, :cond_22

    .line 842
    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 844
    :cond_22
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getOptions()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 818
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    if-nez v0, :cond_9

    .line 819
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 821
    :cond_9
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 531
    invoke-static {p1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->toKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 532
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_11

    :cond_10
    move-object v0, v1

    :goto_11
    if-nez v0, :cond_3d

    .line 536
    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    if-eqz v2, :cond_1e

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    goto :goto_1f

    :cond_1e
    move-object v2, v1

    :goto_1f
    if-nez v2, :cond_2d

    .line 539
    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    if-eqz v2, :cond_2c

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/util/List;

    :cond_2c
    move-object v2, v1

    :cond_2d
    if-eqz v2, :cond_3d

    .line 541
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3d

    const/4 p1, 0x0

    .line 542
    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    :cond_3d
    return-object v0
.end method

.method public getValues(Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 559
    invoke-static {p1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->toKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 560
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    goto :goto_11

    :cond_10
    move-object v0, v1

    :goto_11
    if-nez v0, :cond_1f

    .line 563
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    if-eqz v0, :cond_1e

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/util/List;

    :cond_1e
    move-object v0, v1

    :cond_1f
    if-eqz v0, :cond_2e

    .line 565
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_28

    goto :goto_2e

    .line 568
    :cond_28
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1

    .line 566
    :cond_2e
    :goto_2e
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1
.end method

.method matches(Ljava/lang/String;)Z
    .registers 8

    .line 502
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->patterns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_f

    return v2

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "!"

    .line 503
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_29

    .line 504
    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->access$1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    return v1

    :cond_29
    if-nez v2, :cond_8

    .line 508
    invoke-static {v3, p1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->access$1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    move v2, v5

    goto :goto_8
.end method

.method merge(Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 671
    :cond_3
    iget-object v0, p1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    if-eqz v0, :cond_49

    .line 672
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    if-nez v0, :cond_14

    .line 673
    new-instance v0, Ljava/util/TreeMap;

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    .line 675
    :cond_14
    iget-object v0, p1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    .line 676
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 675
    :cond_1e
    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_25

    goto :goto_49

    .line 676
    :cond_25
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 677
    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 678
    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e

    .line 682
    :cond_49
    :goto_49
    iget-object v0, p1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    if-eqz v0, :cond_8f

    .line 683
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    if-nez v0, :cond_5a

    .line 684
    new-instance v0, Ljava/util/TreeMap;

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    .line 686
    :cond_5a
    iget-object v0, p1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    .line 687
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 686
    :cond_64
    :goto_64
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_6b

    goto :goto_8f

    .line 687
    :cond_6b
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 688
    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_64

    .line 689
    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_64

    .line 694
    :cond_8f
    :goto_8f
    iget-object v0, p1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    if-eqz v0, :cond_e6

    .line 695
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    if-nez v0, :cond_a0

    .line 696
    new-instance v0, Ljava/util/TreeMap;

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    .line 698
    :cond_a0
    iget-object p1, p1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    .line 699
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 698
    :goto_aa
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b1

    goto :goto_e6

    .line 699
    :cond_b1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 700
    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_dc

    .line 702
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 703
    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_aa

    .line 705
    :cond_dc
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_aa

    :cond_e6
    :goto_e6
    return-void
.end method

.method public setValue(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 582
    invoke-static {p1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->toKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p2, :cond_1c

    .line 584
    iget-object p2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    if-eqz p2, :cond_d

    .line 585
    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 587
    :cond_d
    iget-object p2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    if-eqz p2, :cond_14

    .line 588
    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    :cond_14
    iget-object p2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    if-eqz p2, :cond_1b

    .line 591
    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    return-void

    .line 595
    :cond_1c
    sget-object v0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->MULTI_KEYS:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 596
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    if-nez v0, :cond_31

    .line 597
    new-instance v0, Ljava/util/TreeMap;

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    .line 599
    :cond_31
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_46

    .line 601
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 602
    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 604
    :cond_46
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_64

    .line 606
    :cond_4a
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    if-nez v0, :cond_57

    .line 607
    new-instance v0, Ljava/util/TreeMap;

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    .line 609
    :cond_57
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_64

    .line 610
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_64
    :goto_64
    return-void
.end method

.method public setValue(Ljava/lang/String;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 624
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 627
    :cond_7
    invoke-static {p1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->toKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 634
    sget-object v0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->MULTI_KEYS:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 635
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    if-nez v0, :cond_20

    .line 636
    new-instance v0, Ljava/util/TreeMap;

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    .line 638
    :cond_20
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_35

    .line 640
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 641
    iget-object p2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53

    .line 643
    :cond_35
    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_53

    .line 646
    :cond_39
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    if-nez v0, :cond_46

    .line 647
    new-instance v0, Ljava/util/TreeMap;

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    .line 649
    :cond_46
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    .line 650
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_53
    :goto_53
    return-void
.end method

.method substitute(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .registers 12

    if-ltz p2, :cond_3

    goto :goto_d

    :cond_3
    const-string p2, "Port"

    .line 730
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->positive(Ljava/lang/String;)I

    move-result p2

    :goto_d
    if-gez p2, :cond_11

    const/16 p2, 0x16

    :cond_11
    move v2, p2

    if-eqz p3, :cond_1b

    .line 734
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1b

    goto :goto_21

    :cond_1b
    const-string p2, "User"

    .line 735
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :goto_21
    if-eqz p3, :cond_2c

    .line 736
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2a

    goto :goto_2c

    :cond_2a
    move-object v3, p3

    goto :goto_2d

    :cond_2c
    :goto_2c
    move-object v3, p4

    .line 739
    :goto_2d
    new-instance p2, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;

    move-object v0, p2

    move-object v1, p1

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    .line 741
    iget-object p3, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    const/4 p4, 0x0

    if-eqz p3, :cond_62

    const-string v0, "HostName"

    .line 743
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    if-eqz p3, :cond_5d

    .line 744
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4c

    goto :goto_5d

    :cond_4c
    const-string p1, "h"

    .line 747
    invoke-virtual {p2, p3, p1, p4}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->substitute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 748
    iget-object p3, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {p3, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p3, 0x68

    .line 749
    invoke-virtual {p2, p3, p1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->update(CLjava/lang/String;)V

    goto :goto_62

    .line 745
    :cond_5d
    :goto_5d
    iget-object p3, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {p3, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 752
    :cond_62
    :goto_62
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    const-string p3, "dhlru"

    const/4 v0, 0x1

    if-eqz p1, :cond_99

    const-string v1, "IdentityFile"

    .line 754
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_80

    .line 756
    invoke-direct {p0, p1, p3, p2, v0}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->substitute(Ljava/util/List;Ljava/lang/String;Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;Z)Ljava/util/List;

    move-result-object p1

    .line 757
    invoke-direct {p0, p1, p5}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->replaceTilde(Ljava/util/List;Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    .line 758
    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 760
    :cond_80
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    const-string v1, "CertificateFile"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_99

    .line 762
    invoke-direct {p0, p1, p3, p2, v0}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->substitute(Ljava/util/List;Ljava/lang/String;Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;Z)Ljava/util/List;

    move-result-object p1

    .line 763
    invoke-direct {p0, p1, p5}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->replaceTilde(Ljava/util/List;Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    .line 764
    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 767
    :cond_99
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    if-eqz p1, :cond_b0

    const-string v1, "UserKnownHostsFile"

    .line 769
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_b0

    .line 771
    invoke-direct {p0, p1, p5}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->replaceTilde(Ljava/util/List;Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    .line 772
    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 775
    :cond_b0
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    if-eqz p1, :cond_133

    const-string v1, "IdentityAgent"

    .line 777
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_cf

    .line 779
    invoke-virtual {p2, p1, p3, v0}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->substitute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 780
    invoke-static {p1, p5}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->access$2(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 781
    iget-object p3, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {p3, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 783
    :cond_cf
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    const-string p3, "ControlPath"

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_ee

    const-string v1, "ChLlnpru"

    .line 785
    invoke-virtual {p2, p1, v1, v0}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->substitute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 786
    invoke-static {p1, p5}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->access$2(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 787
    iget-object p5, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {p5, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 789
    :cond_ee
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    const-string p3, "LocalCommand"

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_105

    const-string p5, "CdhlnprTu"

    .line 791
    invoke-virtual {p2, p1, p5, p4}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->substitute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 792
    iget-object p5, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {p5, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 794
    :cond_105
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    const-string p3, "RemoteCommand"

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_11c

    const-string p5, "Cdhlnpru"

    .line 796
    invoke-virtual {p2, p1, p5, p4}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->substitute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 797
    iget-object p5, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {p5, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 799
    :cond_11c
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    const-string p3, "ProxyCommand"

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_133

    const-string p5, "hpr"

    .line 801
    invoke-virtual {p2, p1, p5, p4}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->substitute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 802
    iget-object p2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_133
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 850
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HostEntry [options="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->options:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", multiOptions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 851
    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->multiOptions:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", listOptions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;->listOptions:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 850
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.transport.ssh.OpenSshConfigFile.Replacer (org.eclipse.jgit.internal.transport.ssh.OpenSshConfigFile$Replacer)
.class Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;
.super Ljava/lang/Object;
.source "OpenSshConfigFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Replacer"
.end annotation


# instance fields
.field private final replacements:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .registers 9

    .line 858
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 856
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->replacements:Ljava/util/Map;

    const/16 v1, 0x25

    .line 860
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "%"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x64

    .line 861
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-virtual {p5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p5

    invoke-interface {v0, v1, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p5, 0x68

    .line 862
    invoke-static {p5}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p5

    invoke-interface {v0, p5, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 863
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object p5

    invoke-virtual {p5}, Lorg/eclipse/jgit/util/SystemReader;->getHostname()Ljava/lang/String;

    move-result-object p5

    const/16 v1, 0x6c

    .line 864
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x2e

    .line 865
    invoke-virtual {p5, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_49

    .line 867
    invoke-virtual {p5, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p5

    :cond_49
    const/16 v1, 0x4c

    .line 869
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p5, 0x6e

    .line 870
    invoke-static {p5}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p5

    invoke-interface {v0, p5, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0x70

    .line 871
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0x72

    .line 872
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    if-nez p3, :cond_72

    const-string p3, ""

    :cond_72
    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0x75

    .line 873
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-interface {v0, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0x43

    .line 874
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    const-string p2, "%l%h%p%r"

    const-string p3, "hlpr"

    .line 875
    invoke-virtual {p0, p2, p3, v2}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->substitute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p2

    .line 874
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0x54

    .line 876
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    const-string p2, "NONE"

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public substitute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 12

    if-eqz p1, :cond_a1

    .line 889
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_a1

    const/16 v0, 0x25

    .line 890
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1d

    if-eqz p3, :cond_a1

    const-string v1, "${"

    .line 891
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_1d

    goto/16 :goto_a1

    .line 894
    :cond_1d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 896
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    :goto_27
    if-lt v3, v2, :cond_2e

    .line 941
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 898
    :cond_2e
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x24

    if-eq v4, v5, :cond_69

    if-eq v4, v0, :cond_39

    goto :goto_9b

    :cond_39
    add-int/lit8 v5, v3, 0x1

    if-lt v5, v2, :cond_3e

    goto :goto_9b

    .line 905
    :cond_3e
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v0, :cond_4d

    .line 906
    invoke-virtual {p2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-ltz v5, :cond_4b

    goto :goto_4d

    :cond_4b
    const/4 v5, 0x0

    goto :goto_59

    .line 907
    :cond_4d
    :goto_4d
    iget-object v5, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->replacements:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    :goto_59
    if-nez v5, :cond_63

    .line 910
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_66

    .line 912
    :cond_63
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_66
    add-int/lit8 v3, v3, 0x2

    goto :goto_27

    :cond_69
    if-eqz p3, :cond_9b

    add-int/lit8 v6, v3, 0x2

    if-lt v6, v2, :cond_70

    goto :goto_9b

    :cond_70
    add-int/lit8 v4, v3, 0x1

    .line 920
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v7, 0x7b

    if-ne v4, v7, :cond_9a

    const/16 v4, 0x7d

    .line 922
    invoke-virtual {p1, v4, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-le v4, v6, :cond_9a

    .line 924
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v3

    .line 925
    invoke-virtual {p1, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 926
    invoke-static {v3}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_97

    .line 927
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_97
    add-int/lit8 v3, v4, 0x1

    goto :goto_27

    :cond_9a
    move v4, v5

    .line 938
    :cond_9b
    :goto_9b
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_27

    :cond_a1
    :goto_a1
    return-object p1
.end method

.method public update(CLjava/lang/String;)V
    .registers 6

    .line 880
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->replacements:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "lhpr"

    .line 881
    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-ltz p1, :cond_25

    .line 882
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->replacements:Ljava/util/Map;

    const/16 p2, 0x43

    invoke-static {p2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p2

    const-string v0, "hlpr"

    const/4 v1, 0x0

    const-string v2, "%l%h%p%r"

    .line 883
    invoke-virtual {p0, v2, v0, v1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$Replacer;->substitute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 882
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-void
.end method

###### Class org.eclipse.jgit.internal.transport.ssh.OpenSshConfigFile.State (org.eclipse.jgit.internal.transport.ssh.OpenSshConfigFile$State)
.class Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;
.super Ljava/lang/Object;
.source "OpenSshConfigFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "State"
.end annotation


# instance fields
.field entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;",
            ">;"
        }
    .end annotation
.end field

.field hosts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;->entries:Ljava/util/List;

    .line 106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;->hosts:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;)V
    .registers 2

    .line 102
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "State [entries="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;->entries:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hosts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$State;->hosts:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.transport.ssh.OpenSshConfigFile$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.transport.ssh.OpenSshConfigFile$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$$ExternalSyntheticLambda2;->f$1:Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$$ExternalSyntheticLambda2;->f$1:Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;

    check-cast p1, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile;->lambda$0(Ljava/lang/String;Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;Lorg/eclipse/jgit/internal/transport/ssh/OpenSshConfigFile$HostEntry;)V

    return-void
.end method
