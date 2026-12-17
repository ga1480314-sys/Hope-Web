###### Class org.eclipse.jgit.util.FileUtils (org.eclipse.jgit.util.FileUtils)
.class public Lorg/eclipse/jgit/util/FileUtils;
.super Ljava/lang/Object;
.source "FileUtils.java"


# static fields
.field public static final EMPTY_DIRECTORIES_ONLY:I = 0x10

.field public static final IGNORE_ERRORS:I = 0x8

.field private static final LOG:Lorg/slf4j/Logger;

.field public static final NONE:I = 0x0

.field public static final RECURSIVE:I = 0x1

.field public static final RETRY:I = 0x2

.field private static final RNG:Ljava/util/Random;

.field public static final SKIP_MISSING:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 58
    const-class v0, Lorg/eclipse/jgit/util/FileUtils;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/FileUtils;->LOG:Lorg/slf4j/Logger;

    .line 60
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/FileUtils;->RNG:Ljava/util/Random;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static canExecute(Ljava/io/File;)Z
    .registers 2

    .line 831
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->isFile(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 834
    :cond_8
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->isExecutable(Ljava/nio/file/Path;)Z

    move-result p0

    return p0
.end method

.method public static canonicalize(Ljava/io/File;)Ljava/io/File;
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 960
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_8} :catch_8

    :catch_8
    return-object p0
.end method

.method public static createNewFile(Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 434
    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 435
    :cond_7
    new-instance v0, Ljava/io/IOException;

    .line 436
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->createNewFileFailed:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    .line 435
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static createSymLink(Ljava/io/File;Ljava/lang/String;)Ljava/nio/file/Path;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 452
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/nio/file/LinkOption;

    .line 453
    sget-object v3, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 455
    const-class v2, Ljava/nio/file/attribute/BasicFileAttributes;

    new-array v1, v1, [Ljava/nio/file/LinkOption;

    sget-object v3, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    aput-object v3, v1, v4

    .line 454
    invoke-static {v0, v2, v1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v1

    .line 456
    invoke-interface {v1}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v2

    if-nez v2, :cond_31

    invoke-interface {v1}, Ljava/nio/file/attribute/BasicFileAttributes;->isSymbolicLink()Z

    move-result v1

    if-eqz v1, :cond_2b

    goto :goto_31

    :cond_2b
    const/16 v1, 0x11

    .line 459
    invoke-static {p0, v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    goto :goto_34

    .line 457
    :cond_31
    :goto_31
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    .line 462
    :cond_34
    :goto_34
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/SystemReader;->isWindows()Z

    move-result p0

    if-eqz p0, :cond_46

    const/16 p0, 0x2f

    const/16 v1, 0x5c

    .line 463
    invoke-virtual {p1, p0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 465
    :cond_46
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object p0

    new-array p1, v4, [Ljava/nio/file/attribute/FileAttribute;

    .line 466
    invoke-static {v0, p0, p1}, Ljava/nio/file/Files;->createSymbolicLink(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object p0

    return-object p0
.end method

.method public static createTempDir(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 507
    invoke-static {p0, p1, p2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 508
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 510
    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    move-result p1

    if-eqz p1, :cond_11

    return-object p0

    .line 514
    :cond_11
    new-instance p0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->cannotCreateTempDir:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static delay(JJJ)J
    .registers 8

    const-wide/16 v0, 0x3

    mul-long/2addr p0, v0

    sub-long/2addr p0, p2

    const-wide/16 v0, 0x0

    .line 1014
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    cmp-long v0, p0, v0

    if-lez v0, :cond_20

    const-wide/16 v0, 0x1

    add-long/2addr p0, v0

    const-wide/32 v0, 0x7fffffff

    .line 1016
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    .line 1017
    sget-object p1, Lorg/eclipse/jgit/util/FileUtils;->RNG:Ljava/util/Random;

    invoke-virtual {p1, p0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    int-to-long p0, p0

    :cond_20
    add-long/2addr p0, p2

    .line 1019
    invoke-static {p0, p1, p4, p5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method public static delete(Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 127
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    return-void
.end method

.method public static delete(Ljava/io/File;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    and-int/lit8 v1, p1, 0x4

    if-eqz v1, :cond_d

    .line 149
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/util/FS;->exists(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    and-int/lit8 v1, p1, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_67

    .line 152
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/util/FS;->isDirectory(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 153
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_67

    .line 155
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 156
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 157
    array-length v4, v0

    move v5, v2

    :goto_2a
    if-lt v5, v4, :cond_55

    .line 165
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_30
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_4b

    .line 167
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_41

    goto :goto_67

    :cond_41
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 168
    invoke-static {v1, p1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    goto :goto_3a

    .line 165
    :cond_4b
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 166
    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    goto :goto_30

    .line 157
    :cond_55
    aget-object v6, v0, v5

    .line 158
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_61

    .line 159
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_64

    .line 161
    :cond_61
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_64
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    :cond_67
    :goto_67
    and-int/lit8 v0, p1, 0x10

    const/4 v1, 0x1

    if-eqz v0, :cond_91

    .line 174
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_73

    goto :goto_91

    :cond_73
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_79

    move v0, v2

    goto :goto_92

    .line 177
    :cond_79
    new-instance p1, Ljava/io/IOException;

    .line 178
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->deleteFileFailed:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v2

    .line 177
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_91
    :goto_91
    move v0, v1

    :goto_92
    if-eqz v0, :cond_d8

    .line 186
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    const/4 v3, 0x0

    :cond_99
    const/16 v4, 0x8

    .line 191
    :try_start_9b
    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V
    :try_end_9e
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_9b .. :try_end_9e} :catch_d2
    .catch Ljava/io/FileNotFoundException; {:try_start_9b .. :try_end_9e} :catch_d0
    .catch Ljava/nio/file/DirectoryNotEmptyException; {:try_start_9b .. :try_end_9e} :catch_cb
    .catch Ljava/io/IOException; {:try_start_9b .. :try_end_9e} :catch_9f

    return-void

    :catch_9f
    move-exception v5

    .line 201
    invoke-virtual {p0}, Ljava/io/File;->canWrite()Z

    move-result v6

    if-nez v6, :cond_ab

    .line 202
    invoke-virtual {p0, v1}, Ljava/io/File;->setWritable(Z)Z

    move-result v6

    goto :goto_ac

    :cond_ab
    move v6, v2

    :goto_ac
    if-nez v6, :cond_af

    move-object v3, v5

    :cond_af
    if-nez v6, :cond_99

    and-int/lit8 v2, p1, 0x2

    if-eqz v2, :cond_c7

    :goto_b5
    const/16 v2, 0xa

    if-lt v1, v2, :cond_ba

    goto :goto_c7

    :cond_ba
    const-wide/16 v2, 0x64

    .line 213
    :try_start_bc
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_bf
    .catch Ljava/lang/InterruptedException; {:try_start_bc .. :try_end_bf} :catch_bf

    .line 218
    :catch_bf
    :try_start_bf
    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_c2
    .catch Ljava/io/IOException; {:try_start_bf .. :try_end_c2} :catch_c3

    return-void

    :catch_c3
    move-exception v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_b5

    .line 225
    :cond_c7
    :goto_c7
    invoke-static {p0, v3, p1, v4}, Lorg/eclipse/jgit/util/FileUtils;->handleDeleteException(Ljava/io/File;Ljava/io/IOException;II)V

    goto :goto_d8

    :catch_cb
    move-exception v0

    .line 198
    invoke-static {p0, v0, p1, v4}, Lorg/eclipse/jgit/util/FileUtils;->handleDeleteException(Ljava/io/File;Ljava/io/IOException;II)V

    return-void

    :catch_d0
    move-exception v0

    goto :goto_d3

    :catch_d2
    move-exception v0

    :goto_d3
    const/16 v1, 0xc

    .line 194
    invoke-static {p0, v0, p1, v1}, Lorg/eclipse/jgit/util/FileUtils;->handleDeleteException(Ljava/io/File;Ljava/io/IOException;II)V

    :cond_d8
    :goto_d8
    return-void
.end method

.method static exists(Ljava/io/File;)Z
    .registers 4

    .line 743
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    const/4 v1, 0x0

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    return p0
.end method

.method static fileAttributes(Ljava/io/File;)Ljava/nio/file/attribute/BasicFileAttributes;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 710
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const-class v0, Ljava/nio/file/attribute/BasicFileAttributes;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/nio/file/LinkOption;

    const/4 v2, 0x0

    sget-object v3, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    aput-object v3, v1, v2

    invoke-static {p0, v0, v1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object p0

    return-object p0
.end method

.method static getFileAttributesBasic(Lorg/eclipse/jgit/util/FS;Ljava/io/File;)Lorg/eclipse/jgit/util/FS$Attributes;
    .registers 21

    .line 844
    :try_start_0
    invoke-static/range {p1 .. p1}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object v0

    .line 846
    invoke-interface {v0}, Ljava/nio/file/Path;->getFileSystem()Ljava/nio/file/FileSystem;

    move-result-object v1

    .line 847
    invoke-virtual {v1}, Ljava/nio/file/FileSystem;->provider()Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v1

    .line 849
    const-class v2, Ljava/nio/file/attribute/BasicFileAttributeView;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/nio/file/LinkOption;

    .line 850
    sget-object v4, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 848
    invoke-virtual {v1, v0, v2, v3}, Ljava/nio/file/spi/FileSystemProvider;->getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;

    move-result-object v0

    check-cast v0, Ljava/nio/file/attribute/BasicFileAttributeView;

    .line 850
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributeView;->readAttributes()Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    .line 851
    new-instance v1, Lorg/eclipse/jgit/util/FS$Attributes;

    const/4 v9, 0x1

    .line 853
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->isDirectory()Z

    move-result v10

    .line 854
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/util/FS;->supportsExecute()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->canExecute()Z

    move-result v5

    :cond_31
    move v11, v5

    .line 855
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->isSymbolicLink()Z

    move-result v12

    .line 856
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v13

    .line 857
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->creationTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v14

    .line 858
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v16

    .line 859
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->isSymbolicLink()Z

    move-result v2

    if-eqz v2, :cond_5b

    .line 860
    invoke-static/range {p1 .. p1}, Lorg/eclipse/jgit/util/FileUtils;->readSymLink(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    array-length v0, v0

    int-to-long v2, v0

    goto :goto_5f

    .line 861
    :cond_5b
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v2

    :goto_5f
    move-wide/from16 v17, v2

    move-object v6, v1

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 851
    invoke-direct/range {v6 .. v18}, Lorg/eclipse/jgit/util/FS$Attributes;-><init>(Lorg/eclipse/jgit/util/FS;Ljava/io/File;ZZZZZJLjava/time/Instant;J)V
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_69} :catch_6a

    return-object v1

    .line 864
    :catch_6a
    new-instance v0, Lorg/eclipse/jgit/util/FS$Attributes;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-direct {v0, v2, v1}, Lorg/eclipse/jgit/util/FS$Attributes;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-object v0
.end method

.method public static getFileAttributesPosix(Lorg/eclipse/jgit/util/FS;Ljava/io/File;)Lorg/eclipse/jgit/util/FS$Attributes;
    .registers 17

    .line 880
    :try_start_0
    invoke-static/range {p1 .. p1}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object v0

    .line 882
    invoke-interface {v0}, Ljava/nio/file/Path;->getFileSystem()Ljava/nio/file/FileSystem;

    move-result-object v1

    .line 883
    invoke-virtual {v1}, Ljava/nio/file/FileSystem;->provider()Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v1

    .line 885
    const-class v2, Ljava/nio/file/attribute/PosixFileAttributeView;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/nio/file/LinkOption;

    .line 886
    sget-object v4, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 884
    invoke-virtual {v1, v0, v2, v3}, Ljava/nio/file/spi/FileSystemProvider;->getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;

    move-result-object v0

    check-cast v0, Ljava/nio/file/attribute/PosixFileAttributeView;

    .line 886
    invoke-interface {v0}, Ljava/nio/file/attribute/PosixFileAttributeView;->readAttributes()Ljava/nio/file/attribute/PosixFileAttributes;

    move-result-object v0

    .line 887
    new-instance v14, Lorg/eclipse/jgit/util/FS$Attributes;

    const/4 v4, 0x1

    .line 891
    invoke-interface {v0}, Ljava/nio/file/attribute/PosixFileAttributes;->isDirectory()Z

    move-result v5

    .line 892
    invoke-interface {v0}, Ljava/nio/file/attribute/PosixFileAttributes;->permissions()Ljava/util/Set;

    move-result-object v1

    .line 893
    sget-object v2, Ljava/nio/file/attribute/PosixFilePermission;->OWNER_EXECUTE:Ljava/nio/file/attribute/PosixFilePermission;

    .line 892
    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    .line 894
    invoke-interface {v0}, Ljava/nio/file/attribute/PosixFileAttributes;->isSymbolicLink()Z

    move-result v7

    .line 895
    invoke-interface {v0}, Ljava/nio/file/attribute/PosixFileAttributes;->isRegularFile()Z

    move-result v8

    .line 896
    invoke-interface {v0}, Ljava/nio/file/attribute/PosixFileAttributes;->creationTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v9

    .line 897
    invoke-interface {v0}, Ljava/nio/file/attribute/PosixFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v11

    .line 898
    invoke-interface {v0}, Ljava/nio/file/attribute/PosixFileAttributes;->size()J

    move-result-wide v12

    move-object v1, v14

    move-object v2, p0

    move-object/from16 v3, p1

    .line 887
    invoke-direct/range {v1 .. v13}, Lorg/eclipse/jgit/util/FS$Attributes;-><init>(Lorg/eclipse/jgit/util/FS;Ljava/io/File;ZZZZZJLjava/time/Instant;J)V
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_54} :catch_55

    return-object v14

    .line 901
    :catch_55
    new-instance v0, Lorg/eclipse/jgit/util/FS$Attributes;

    move-object v1, p0

    move-object/from16 v2, p1

    invoke-direct {v0, v2, p0}, Lorg/eclipse/jgit/util/FS$Attributes;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-object v0
.end method

.method public static getLength(Ljava/io/File;)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 780
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object p0

    .line 781
    invoke-static {p0}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 782
    invoke-static {p0}, Ljava/nio/file/Files;->readSymbolicLink(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 783
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    array-length p0, p0

    int-to-long v0, p0

    return-wide v0

    .line 784
    :cond_1b
    invoke-static {p0}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static handleDeleteException(Ljava/io/File;Ljava/io/IOException;II)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_20

    and-int/2addr p2, p3

    if-eqz p2, :cond_6

    goto :goto_20

    .line 232
    :cond_6
    new-instance p2, Ljava/io/IOException;

    .line 233
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->deleteFileFailed:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v1

    .line 232
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_20
    :goto_20
    return-void
.end method

.method public static hasFiles(Ljava/nio/file/Path;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 817
    :try_start_1
    invoke-static {p0}, Ljava/nio/file/Files;->list(Ljava/nio/file/Path;)Ljava/util/stream/Stream;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_1a

    .line 818
    :try_start_5
    invoke-interface {p0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_13

    if-eqz p0, :cond_12

    .line 819
    :try_start_f
    invoke-interface {p0}, Ljava/util/stream/Stream;->close()V

    :cond_12
    return v1

    :catchall_13
    move-exception v0

    if-eqz p0, :cond_19

    invoke-interface {p0}, Ljava/util/stream/Stream;->close()V

    :cond_19
    throw v0
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_1a

    :catchall_1a
    move-exception p0

    if-eqz v0, :cond_23

    if-eq v0, p0, :cond_22

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_22
    move-object p0, v0

    :cond_23
    throw p0
.end method

.method static isDirectory(Ljava/io/File;)Z
    .registers 4

    .line 793
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    const/4 v1, 0x0

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    return p0
.end method

.method static isFile(Ljava/io/File;)Z
    .registers 4

    .line 802
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    const/4 v1, 0x0

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    return p0
.end method

.method static isHidden(Ljava/io/File;)Z
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 752
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->isHidden(Ljava/nio/file/Path;)Z

    move-result p0

    return p0
.end method

.method public static isStaleFileHandle(Ljava/io/IOException;)Z
    .registers 2

    .line 630
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_16

    .line 632
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "stale .*file .*handle"

    .line 633
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static isStaleFileHandleInCausalChain(Ljava/lang/Throwable;)Z
    .registers 2

    :goto_0
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 648
    :cond_4
    instance-of v0, p0, Ljava/io/IOException;

    if-eqz v0, :cond_13

    .line 649
    move-object v0, p0

    check-cast v0, Ljava/io/IOException;

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->isStaleFileHandle(Ljava/io/IOException;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 p0, 0x1

    return p0

    .line 652
    :cond_13
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_0
.end method

.method static isSymlink(Ljava/io/File;)Z
    .registers 1

    .line 662
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result p0

    return p0
.end method

.method static lastModified(Ljava/io/File;)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 675
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    const/4 v1, 0x0

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object p0

    .line 676
    invoke-virtual {p0}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method static lastModifiedInstant(Ljava/nio/file/Path;)Ljava/time/Instant;
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_2
    new-array v2, v1, [Ljava/nio/file/LinkOption;

    .line 686
    sget-object v3, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    aput-object v3, v2, v0

    invoke-static {p0, v2}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v2

    .line 687
    invoke-virtual {v2}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object p0
    :try_end_10
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_2 .. :try_end_10} :catch_32
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_10} :catch_11

    return-object p0

    :catch_11
    move-exception v2

    .line 694
    sget-object v3, Lorg/eclipse/jgit/util/FileUtils;->LOG:Lorg/slf4j/Logger;

    .line 695
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->readLastModifiedFailed:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v0

    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 694
    invoke-interface {v3, v0, v2}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 696
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0

    return-object p0

    .line 689
    :catch_32
    sget-object v0, Lorg/eclipse/jgit/util/FileUtils;->LOG:Lorg/slf4j/Logger;

    const-string v1, "Cannot read lastModifiedInstant since path {} does not exist"

    invoke-interface {v0, v1, p0}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    .line 692
    sget-object p0, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    return-object p0
.end method

.method public static mkdir(Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 342
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;Z)V

    return-void
.end method

.method public static mkdir(Ljava/io/File;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 362
    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    move-result v0

    if-nez v0, :cond_29

    if-eqz p1, :cond_f

    .line 363
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_f

    return-void

    .line 365
    :cond_f
    new-instance p1, Ljava/io/IOException;

    .line 366
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->mkDirFailed:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v2

    .line 365
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_29
    return-void
.end method

.method public static mkdirs(Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 386
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdirs(Ljava/io/File;Z)V

    return-void
.end method

.method public static mkdirs(Ljava/io/File;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 409
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_29

    if-eqz p1, :cond_f

    .line 410
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_f

    return-void

    .line 412
    :cond_f
    new-instance p1, Ljava/io/IOException;

    .line 413
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->mkDirsFailed:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v2

    .line 412
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_29
    return-void
.end method

.method public static normalize(Ljava/io/File;)Ljava/io/File;
    .registers 2

    .line 915
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->isMacOS()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 918
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 919
    sget-object v0, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    .line 918
    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    .line 920
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_1a
    return-object p0
.end method

.method public static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 934
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->isMacOS()Z

    move-result v0

    if-eqz v0, :cond_14

    if-nez p0, :cond_e

    const/4 p0, 0x0

    return-object p0

    .line 937
    :cond_e
    sget-object v0, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    :cond_14
    return-object p0
.end method

.method public static pathToString(Ljava/io/File;)Ljava/lang/String;
    .registers 3

    .line 975
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 976
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->isWindows()Z

    move-result v0

    if-eqz v0, :cond_16

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    .line 977
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    :cond_16
    return-object p0
.end method

.method public static readSymLink(Ljava/io/File;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 479
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object p0

    .line 480
    invoke-static {p0}, Ljava/nio/file/Files;->readSymbolicLink(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object p0

    .line 481
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 482
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->isWindows()Z

    move-result v0

    if-eqz v0, :cond_1f

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    .line 483
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    goto :goto_2f

    .line 484
    :cond_1f
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->isMacOS()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 485
    sget-object v0, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    :cond_2f
    :goto_2f
    return-object p0
.end method

.method public static relativizeGitPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "/"

    const/4 v1, 0x0

    .line 552
    invoke-static {p0, p1, v0, v1}, Lorg/eclipse/jgit/util/FileUtils;->relativizePath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static relativizeNativePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 533
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/util/FS;->relativize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static relativizePath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 7

    .line 588
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, ""

    return-object p0

    .line 591
    :cond_9
    invoke-static {p2}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 593
    invoke-static {p2}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 592
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 596
    :goto_1a
    array-length v1, p0

    if-ge v0, v1, :cond_3d

    .line 597
    array-length v1, p1

    if-lt v0, v1, :cond_21

    goto :goto_3d

    :cond_21
    if-eqz p3, :cond_30

    .line 599
    aget-object v1, p0, v0

    .line 600
    aget-object v2, p1, v0

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    :goto_2d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    :cond_30
    if-nez p3, :cond_3d

    .line 603
    aget-object v1, p0, v0

    .line 604
    aget-object v2, p1, v0

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    goto :goto_2d

    .line 610
    :cond_3d
    :goto_3d
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    move v1, v0

    .line 611
    :goto_43
    array-length v2, p0

    if-lt v1, v2, :cond_5e

    .line 613
    :goto_46
    array-length p0, p1

    if-lt v0, p0, :cond_4e

    .line 618
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 614
    :cond_4e
    aget-object p0, p1, v0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 615
    array-length p0, p1

    add-int/lit8 p0, p0, -0x1

    if-ge v0, p0, :cond_5b

    .line 616
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5b
    add-int/lit8 v0, v0, 0x1

    goto :goto_46

    :cond_5e
    const-string v2, ".."

    .line 612
    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_43
.end method

.method public static rename(Ljava/io/File;Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/nio/file/CopyOption;

    const/4 v1, 0x0

    .line 261
    sget-object v2, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v2, v0, v1

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V

    return-void
.end method

.method public static varargs rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/file/AtomicMoveNotSupportedException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 295
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS;->retryFailedLockFileCommit()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    const/16 v0, 0xa

    goto :goto_d

    :cond_c
    move v0, v1

    :goto_d
    add-int/lit8 v0, v0, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ltz v0, :cond_5d

    .line 298
    :try_start_13
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object v4

    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v4, v5, p2}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_1e
    .catch Ljava/nio/file/AtomicMoveNotSupportedException; {:try_start_13 .. :try_end_1e} :catch_5b
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1e} :catch_1f

    return-void

    .line 304
    :catch_1f
    :try_start_1f
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v4

    if-nez v4, :cond_2a

    const/16 v4, 0x11

    .line 305
    invoke-static {p1, v4}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 308
    :cond_2a
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object v4

    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v4, v5, p2}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_35} :catch_36

    return-void

    :catch_36
    const-wide/16 v4, 0x64

    .line 315
    :try_start_38
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3b
    .catch Ljava/lang/InterruptedException; {:try_start_38 .. :try_end_3b} :catch_3c

    goto :goto_d

    :catch_3c
    move-exception p2

    .line 317
    new-instance v0, Ljava/io/IOException;

    .line 318
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->renameFileFailed:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    .line 319
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v1

    .line 318
    invoke-static {v4, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 317
    invoke-direct {v0, p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_5b
    move-exception p0

    .line 301
    throw p0

    .line 323
    :cond_5d
    new-instance p2, Ljava/io/IOException;

    .line 324
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->renameFileFailed:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    .line 325
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v1

    .line 324
    invoke-static {v0, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 323
    invoke-direct {p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static setHidden(Ljava/io/File;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 766
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    const/4 v1, 0x0

    .line 767
    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    aput-object v2, v0, v1

    const-string v1, "dos:hidden"

    .line 766
    invoke-static {p0, v1, p1, v0}, Ljava/nio/file/Files;->setAttribute(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/Object;[Ljava/nio/file/LinkOption;)Ljava/nio/file/Path;

    return-void
.end method

.method static setLastModified(Ljava/io/File;J)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 722
    invoke-static {p0}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p1, p2}, Ljava/nio/file/attribute/FileTime;->fromMillis(J)Ljava/nio/file/attribute/FileTime;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/nio/file/Files;->setLastModifiedTime(Ljava/nio/file/Path;Ljava/nio/file/attribute/FileTime;)Ljava/nio/file/Path;

    return-void
.end method

.method static setLastModified(Ljava/nio/file/Path;Ljava/time/Instant;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 734
    invoke-static {p1}, Ljava/nio/file/attribute/FileTime;->from(Ljava/time/Instant;)Ljava/nio/file/attribute/FileTime;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/nio/file/Files;->setLastModifiedTime(Ljava/nio/file/Path;Ljava/nio/file/attribute/FileTime;)Ljava/nio/file/Path;

    return-void
.end method

.method public static toPath(Ljava/io/File;)Ljava/nio/file/Path;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0
    :try_end_4
    .catch Ljava/nio/file/InvalidPathException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 111
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static touch(Ljava/nio/file/Path;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    .line 991
    sget-object v1, Ljava/nio/file/StandardOpenOption;->CREATE:Ljava/nio/file/StandardOpenOption;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 992
    sget-object v1, Ljava/nio/file/StandardOpenOption;->APPEND:Ljava/nio/file/StandardOpenOption;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Ljava/nio/file/StandardOpenOption;->SYNC:Ljava/nio/file/StandardOpenOption;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 991
    invoke-static {p0, v0}, Ljava/nio/channels/FileChannel;->open(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/nio/channels/FileChannel;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 994
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V

    .line 995
    :cond_1b
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/attribute/FileTime;->from(Ljava/time/Instant;)Ljava/nio/file/attribute/FileTime;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/nio/file/Files;->setLastModifiedTime(Ljava/nio/file/Path;Ljava/nio/file/attribute/FileTime;)Ljava/nio/file/Path;

    return-void
.end method
