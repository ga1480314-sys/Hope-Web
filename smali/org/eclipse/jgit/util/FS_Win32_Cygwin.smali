###### Class org.eclipse.jgit.util.FS_Win32_Cygwin (org.eclipse.jgit.util.FS_Win32_Cygwin)
.class public Lorg/eclipse/jgit/util/FS_Win32_Cygwin;
.super Lorg/eclipse/jgit/util/FS_Win32;
.source "FS_Win32_Cygwin.java"


# static fields
.field private static final LOG:Lorg/slf4j/Logger;

.field private static cygpath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    const-class v0, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 35
    sput-object v0, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Lorg/eclipse/jgit/util/FS_Win32;-><init>()V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/util/FS;)V
    .registers 2

    .line 72
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/FS_Win32;-><init>(Lorg/eclipse/jgit/util/FS;)V

    return-void
.end method

.method public static isCygwin()Z
    .registers 3

    .line 47
    new-instance v0, Lorg/eclipse/jgit/util/FS_Win32_Cygwin$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/FS_Win32_Cygwin$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_f

    return v1

    :cond_f
    const-string v2, "cygpath.exe"

    .line 52
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/FS;->searchPath(Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 54
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->cygpath:Ljava/lang/String;

    .line 55
    :cond_21
    sget-object v0, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->cygpath:Ljava/lang/String;

    if-eqz v0, :cond_27

    const/4 v0, 0x1

    return v0

    :cond_27
    return v1
.end method

.method static synthetic lambda$0()Ljava/lang/String;
    .registers 1

    const-string v0, "java.library.path"

    .line 48
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$1()Ljava/lang/String;
    .registers 1

    const-string v0, "HOME"

    .line 106
    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public newInstance()Lorg/eclipse/jgit/util/FS;
    .registers 2

    .line 78
    new-instance v0, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;-><init>(Lorg/eclipse/jgit/util/FS;)V

    return-object v0
.end method

.method public relativize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 135
    invoke-super {p0, p1, p2}, Lorg/eclipse/jgit/util/FS_Win32;->relativize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 136
    sget-char p2, Ljava/io/File;->separatorChar:C

    const/16 v0, 0x2f

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 6

    const-string v0, "jgit.usecygpath"

    .line 84
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_47

    const-string v1, "true"

    .line 85
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    const/4 v0, 0x4

    :try_start_11
    new-array v0, v0, [Ljava/lang/String;

    .line 89
    sget-object v1, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->cygpath:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "--windows"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "--absolute"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    aput-object p2, v0, v1

    .line 90
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    .line 88
    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->readPipe(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2f
    .catch Lorg/eclipse/jgit/errors/CommandFailedException; {:try_start_11 .. :try_end_2f} :catch_3b

    .line 95
    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_47

    .line 96
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p1

    :catch_3b
    move-exception p1

    .line 92
    sget-object p2, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p1}, Lorg/eclipse/jgit/errors/CommandFailedException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 99
    :cond_47
    invoke-super {p0, p1, p2}, Lorg/eclipse/jgit/util/FS_Win32;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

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

    .line 144
    invoke-virtual/range {p0 .. p6}, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->internalRunHookIfPresent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;[Ljava/lang/String;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/lang/String;)Lorg/eclipse/jgit/util/ProcessResult;

    move-result-object p1

    return-object p1
.end method

.method public runInShell(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/ProcessBuilder;
    .registers 6

    .line 116
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    add-int/lit8 v1, v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const-string v1, "sh.exe"

    .line 117
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "-c"

    .line 118
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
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

    .line 120
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 122
    new-instance p1, Ljava/lang/ProcessBuilder;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 123
    invoke-virtual {p1, v0}, Ljava/lang/ProcessBuilder;->command(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    return-object p1
.end method

.method shellQuote(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 129
    sget-object v0, Lorg/eclipse/jgit/util/QuotedString;->BOURNE:Lorg/eclipse/jgit/util/QuotedString$BourneStyle;

    sget-char v1, Ljava/io/File;->separatorChar:C

    const/16 v2, 0x2f

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/QuotedString$BourneStyle;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected userHomeImpl()Ljava/io/File;
    .registers 4

    .line 106
    new-instance v0, Lorg/eclipse/jgit/util/FS_Win32_Cygwin$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/FS_Win32_Cygwin$$ExternalSyntheticLambda0;-><init>()V

    .line 105
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_20

    .line 108
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_14

    goto :goto_20

    .line 110
    :cond_14
    new-instance v1, Ljava/io/File;

    const-string v2, "."

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1, v0}, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 109
    :cond_20
    :goto_20
    invoke-super {p0}, Lorg/eclipse/jgit/util/FS_Win32;->userHomeImpl()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.FS_Win32_Cygwin$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.FS_Win32_Cygwin$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/FS_Win32_Cygwin$$ExternalSyntheticLambda0;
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

    invoke-static {}, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->lambda$1()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.FS_Win32_Cygwin$$ExternalSyntheticLambda1 (org.eclipse.jgit.util.FS_Win32_Cygwin$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/util/FS_Win32_Cygwin$$ExternalSyntheticLambda1;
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

    invoke-static {}, Lorg/eclipse/jgit/util/FS_Win32_Cygwin;->lambda$0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
