###### Class org.eclipse.jgit.util.FS_Win32 (org.eclipse.jgit.util.FS_Win32)
.class public Lorg/eclipse/jgit/util/FS_Win32;
.super Lorg/eclipse/jgit/util/FS;
.source "FS_Win32.java"


# static fields
.field private static final LOG:Lorg/slf4j/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 42
    const-class v0, Lorg/eclipse/jgit/util/FS_Win32;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/FS_Win32;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Lorg/eclipse/jgit/util/FS;-><init>()V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/util/FS;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/FS;-><init>(Lorg/eclipse/jgit/util/FS;)V

    return-void
.end method


# virtual methods
.method public canExecute(Ljava/io/File;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method protected discoverGitExe()Ljava/io/File;
    .registers 8

    .line 143
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "PATH"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "git.exe"

    const-string v2, "git.cmd"

    .line 144
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FS_Win32;->searchPath(Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_57

    const-string v2, "bash.exe"

    .line 147
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/FS_Win32;->searchPath(Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_57

    const/4 v0, 0x0

    .line 152
    :try_start_25
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS_Win32;->userHome()Ljava/io/File;

    move-result-object v2

    const-string v3, "bash"

    const-string v4, "--login"

    const-string v5, "-c"

    const-string v6, "which git"

    .line 153
    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v3

    .line 154
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v4

    .line 152
    invoke-static {v2, v3, v4}, Lorg/eclipse/jgit/util/FS_Win32;->readPipe(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_41
    .catch Lorg/eclipse/jgit/errors/CommandFailedException; {:try_start_25 .. :try_end_41} :catch_4c

    .line 159
    invoke-static {v2}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_57

    .line 161
    invoke-virtual {p0, v0, v2}, Lorg/eclipse/jgit/util/FS_Win32;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    goto :goto_57

    :catch_4c
    move-exception v1

    .line 156
    sget-object v2, Lorg/eclipse/jgit/util/FS_Win32;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v1}, Lorg/eclipse/jgit/errors/CommandFailedException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    return-object v0

    :cond_57
    :goto_57
    return-object v1
.end method

.method public getAttributes(Ljava/io/File;)Lorg/eclipse/jgit/util/FS$Attributes;
    .registers 2

    .line 208
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/FileUtils;->getFileAttributesBasic(Lorg/eclipse/jgit/util/FS;Ljava/io/File;)Lorg/eclipse/jgit/util/FS$Attributes;

    move-result-object p1

    return-object p1
.end method

.method public isCaseSensitive()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public list(Ljava/io/File;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;
    .registers 12

    .line 100
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 102
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS;->supportsExecute()Z

    move-result v3

    .line 104
    :try_start_9
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    .line 105
    const-class v0, Ljava/nio/file/FileVisitOption;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v7

    .line 106
    new-instance v8, Lorg/eclipse/jgit/util/FS_Win32$1;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p0

    move-object v4, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/util/FS_Win32$1;-><init>(Lorg/eclipse/jgit/util/FS_Win32;Lorg/eclipse/jgit/util/FS;ZLjava/util/List;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V

    const/4 p2, 0x1

    .line 104
    invoke-static {p1, v7, p2, v8}, Ljava/nio/file/Files;->walkFileTree(Ljava/nio/file/Path;Ljava/util/Set;ILjava/nio/file/FileVisitor;)Ljava/nio/file/Path;
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_21} :catch_21

    .line 134
    :catch_21
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2a

    .line 135
    sget-object p1, Lorg/eclipse/jgit/util/FS_Win32;->NO_ENTRIES:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    return-object p1

    :cond_2a
    const/4 p1, 0x0

    new-array p1, p1, [Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    .line 137
    invoke-interface {v6, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    return-object p1
.end method

.method public newInstance()Lorg/eclipse/jgit/util/FS;
    .registers 2

    .line 64
    new-instance v0, Lorg/eclipse/jgit/util/FS_Win32;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/util/FS_Win32;-><init>(Lorg/eclipse/jgit/util/FS;)V

    return-object v0
.end method

.method public retryFailedLockFileCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public runInShell(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/ProcessBuilder;
    .registers 5

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    add-int/lit8 v1, v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const-string v1, "cmd.exe"

    .line 196
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/c"

    .line 197
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 200
    new-instance p1, Ljava/lang/ProcessBuilder;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 201
    invoke-virtual {p1, v0}, Ljava/lang/ProcessBuilder;->command(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    return-object p1
.end method

.method public setExecute(Ljava/io/File;Z)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public supportsExecute()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected userHomeImpl()Ljava/io/File;
    .registers 4

    .line 172
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "HOME"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    const/4 v1, 0x0

    .line 174
    invoke-virtual {p0, v1, v0}, Lorg/eclipse/jgit/util/FS_Win32;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 176
    :cond_12
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "HOMEDRIVE"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 178
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    const-string v2, "HOMEPATH"

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_30

    .line 180
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    .line 184
    :cond_30
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "HOMESHARE"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 186
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 189
    :cond_42
    invoke-super {p0}, Lorg/eclipse/jgit/util/FS;->userHomeImpl()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.FS_Win32.AnonymousClass1 (org.eclipse.jgit.util.FS_Win32$1)
.class Lorg/eclipse/jgit/util/FS_Win32$1;
.super Ljava/nio/file/SimpleFileVisitor;
.source "FS_Win32.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/util/FS_Win32;->list(Ljava/io/File;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/nio/file/SimpleFileVisitor<",
        "Ljava/nio/file/Path;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/util/FS_Win32;

.field private final synthetic val$checkExecutable:Z

.field private final synthetic val$fileModeStrategy:Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;

.field private final synthetic val$fs:Lorg/eclipse/jgit/util/FS;

.field private final synthetic val$result:Ljava/util/List;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/FS_Win32;Lorg/eclipse/jgit/util/FS;ZLjava/util/List;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V
    .registers 6

    .line 106
    iput-object p1, p0, Lorg/eclipse/jgit/util/FS_Win32$1;->this$0:Lorg/eclipse/jgit/util/FS_Win32;

    iput-object p2, p0, Lorg/eclipse/jgit/util/FS_Win32$1;->val$fs:Lorg/eclipse/jgit/util/FS;

    iput-boolean p3, p0, Lorg/eclipse/jgit/util/FS_Win32$1;->val$checkExecutable:Z

    iput-object p4, p0, Lorg/eclipse/jgit/util/FS_Win32$1;->val$result:Ljava/util/List;

    iput-object p5, p0, Lorg/eclipse/jgit/util/FS_Win32$1;->val$fileModeStrategy:Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;

    invoke-direct {p0}, Ljava/nio/file/SimpleFileVisitor;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic visitFile(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    check-cast p1, Ljava/nio/file/Path;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/util/FS_Win32$1;->visitFile(Ljava/nio/file/Path;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;

    move-result-object p1

    return-object p1
.end method

.method public visitFile(Ljava/nio/file/Path;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 110
    invoke-interface/range {p1 .. p1}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v14

    .line 111
    new-instance v15, Lorg/eclipse/jgit/util/FS$Attributes;

    iget-object v2, v0, Lorg/eclipse/jgit/util/FS_Win32$1;->val$fs:Lorg/eclipse/jgit/util/FS;

    const/4 v4, 0x1

    .line 112
    invoke-interface/range {p2 .. p2}, Ljava/nio/file/attribute/BasicFileAttributes;->isDirectory()Z

    move-result v5

    .line 113
    iget-boolean v1, v0, Lorg/eclipse/jgit/util/FS_Win32$1;->val$checkExecutable:Z

    if-eqz v1, :cond_1b

    invoke-virtual {v14}, Ljava/io/File;->canExecute()Z

    move-result v1

    if-eqz v1, :cond_1b

    const/4 v1, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v1, 0x0

    :goto_1c
    move v6, v1

    .line 114
    invoke-interface/range {p2 .. p2}, Ljava/nio/file/attribute/BasicFileAttributes;->isSymbolicLink()Z

    move-result v7

    .line 115
    invoke-interface/range {p2 .. p2}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v8

    .line 116
    invoke-interface/range {p2 .. p2}, Ljava/nio/file/attribute/BasicFileAttributes;->creationTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v9

    .line 117
    invoke-interface/range {p2 .. p2}, Ljava/nio/file/attribute/BasicFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v11

    .line 118
    invoke-interface/range {p2 .. p2}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v12

    move-object v1, v15

    move-object v3, v14

    .line 111
    invoke-direct/range {v1 .. v13}, Lorg/eclipse/jgit/util/FS$Attributes;-><init>(Lorg/eclipse/jgit/util/FS;Ljava/io/File;ZZZZZJLjava/time/Instant;J)V

    .line 119
    iget-object v1, v0, Lorg/eclipse/jgit/util/FS_Win32$1;->val$result:Ljava/util/List;

    new-instance v2, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;

    iget-object v3, v0, Lorg/eclipse/jgit/util/FS_Win32$1;->val$fs:Lorg/eclipse/jgit/util/FS;

    .line 120
    iget-object v4, v0, Lorg/eclipse/jgit/util/FS_Win32$1;->val$fileModeStrategy:Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;

    invoke-direct {v2, v14, v3, v15, v4}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/util/FS$Attributes;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V

    .line 119
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    sget-object v1, Ljava/nio/file/FileVisitResult;->CONTINUE:Ljava/nio/file/FileVisitResult;

    return-object v1
.end method

.method public bridge synthetic visitFileFailed(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    check-cast p1, Ljava/nio/file/Path;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/util/FS_Win32$1;->visitFileFailed(Ljava/nio/file/Path;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;

    move-result-object p1

    return-object p1
.end method

.method public visitFileFailed(Ljava/nio/file/Path;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    sget-object p1, Ljava/nio/file/FileVisitResult;->CONTINUE:Ljava/nio/file/FileVisitResult;

    return-object p1
.end method
