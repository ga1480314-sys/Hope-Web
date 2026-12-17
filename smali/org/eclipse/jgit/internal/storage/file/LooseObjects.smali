###### Class org.eclipse.jgit.internal.storage.file.LooseObjects (org.eclipse.jgit.internal.storage.file.LooseObjects)
.class Lorg/eclipse/jgit/internal/storage/file/LooseObjects;
.super Ljava/lang/Object;
.source "LooseObjects.java"


# static fields
.field private static final LOG:Lorg/slf4j/Logger;

.field private static final MAX_LOOSE_OBJECT_STALE_READ_ATTEMPTS:I = 0x5


# instance fields
.field private final directory:Ljava/io/File;

.field private final unpackedObjectCache:Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 43
    const-class v0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 42
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method constructor <init>(Ljava/io/File;)V
    .registers 2

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->directory:Ljava/io/File;

    .line 63
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;

    invoke-direct {p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->unpackedObjectCache:Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;

    return-void
.end method

.method private tryMove(Ljava/io/File;Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 263
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p2}, Lorg/eclipse/jgit/util/FileUtils;->toPath(Ljava/io/File;)Ljava/nio/file/Path;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/nio/file/CopyOption;

    const/4 v2, 0x0

    .line 264
    sget-object v3, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v3, v1, v2

    .line 263
    invoke-static {p1, v0, v1}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 265
    invoke-virtual {p2}, Ljava/io/File;->setReadOnly()Z

    .line 266
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->unpackedObjectCache()Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;

    move-result-object p1

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->add(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 267
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->INSERTED:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    return-object p1
.end method


# virtual methods
.method close()V
    .registers 2

    .line 80
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->unpackedObjectCache()Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->clear()V

    return-void
.end method

.method create()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->directory:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdirs(Ljava/io/File;)V

    return-void
.end method

.method fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;
    .registers 6

    .line 278
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x2

    .line 279
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 280
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 281
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->getDirectory()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method getDirectory()Ljava/io/File;
    .registers 2

    .line 72
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->directory:Ljava/io/File;

    return-object v0
.end method

.method getObjectLoader(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Ljava/io/File;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 186
    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_1b

    .line 187
    :try_start_6
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->unpackedObjectCache()Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;

    move-result-object v2

    invoke-virtual {v2, p3}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->add(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 188
    invoke-static {v1, p2, p3, p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->open(Ljava/io/InputStream;Ljava/io/File;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_15

    .line 189
    :try_start_11
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    return-object p1

    :catchall_15
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    throw v0
    :try_end_1b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_1b

    :catchall_1b
    move-exception p1

    if-eqz v0, :cond_24

    if-eq v0, p1, :cond_23

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_23
    move-object p1, v0

    :cond_24
    throw p1
.end method

.method getSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 207
    :try_start_5
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_1f

    .line 208
    :try_start_a
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->unpackedObjectCache()Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;

    move-result-object v3

    invoke-virtual {v3, p2}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->add(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 209
    invoke-static {v2, p2, p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->getSize(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)J

    move-result-wide v3
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_19

    .line 210
    :try_start_15
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return-wide v3

    :catchall_19
    move-exception p1

    move-object v1, p1

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    throw v1
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_1f

    :catchall_1f
    move-exception p1

    if-eqz v1, :cond_28

    if-eq v1, p1, :cond_27

    :try_start_24
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_27
    move-object p1, v1

    :cond_28
    throw p1
    :try_end_29
    .catch Ljava/io/FileNotFoundException; {:try_start_24 .. :try_end_29} :catch_29

    :catch_29
    move-exception p1

    .line 211
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3a

    .line 214
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->unpackedObjectCache()Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->remove(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const-wide/16 p1, -0x1

    return-wide p1

    .line 212
    :cond_3a
    throw p1
.end method

.method has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 2

    .line 101
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    return p1
.end method

.method hasCached(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3

    .line 90
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->unpackedObjectCache()Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->isUnpacked(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method

.method insert(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;

    move-result-object v0

    .line 221
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_11

    .line 226
    invoke-static {p1, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 227
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->EXISTS_LOOSE:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    return-object p1

    .line 231
    :cond_11
    :try_start_11
    invoke-direct {p0, p1, v0, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->tryMove(Ljava/io/File;Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    move-result-object p1
    :try_end_15
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_11 .. :try_end_15} :catch_26
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_15} :catch_16

    return-object p1

    :catch_16
    move-exception p2

    .line 243
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 244
    invoke-static {p1, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 245
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->FAILURE:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    return-object p1

    .line 239
    :catch_26
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;Z)V

    .line 249
    :try_start_2e
    invoke-direct {p0, p1, v0, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->tryMove(Ljava/io/File;Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    move-result-object p1
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_32} :catch_33

    return-object p1

    :catch_33
    move-exception p2

    .line 255
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 256
    invoke-static {p1, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 257
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->FAILURE:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    return-object p1
.end method

.method open(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :cond_2
    :goto_2
    const/4 v2, 0x5

    if-lt v1, v2, :cond_6

    goto :goto_4d

    :cond_6
    add-int/lit8 v1, v1, 0x1

    .line 147
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;

    move-result-object v3

    .line 149
    :try_start_c
    invoke-virtual {p0, p1, v3, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->getObjectLoader(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Ljava/io/File;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1
    :try_end_10
    .catch Ljava/io/FileNotFoundException; {:try_start_c .. :try_end_10} :catch_46
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_10} :catch_11

    return-object p1

    :catch_11
    move-exception v3

    .line 156
    invoke-static {v3}, Lorg/eclipse/jgit/util/FileUtils;->isStaleFileHandleInCausalChain(Ljava/lang/Throwable;)Z

    move-result v4

    if-eqz v4, :cond_45

    .line 159
    sget-object v3, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v3}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 161
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->looseObjectHandleIsStale:Ljava/lang/String;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v0

    .line 162
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v5, v7

    const/4 v6, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v5, v6

    .line 160
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    goto :goto_2

    .line 157
    :cond_45
    throw v3

    :catch_46
    move-exception p1

    .line 151
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_56

    .line 167
    :goto_4d
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->unpackedObjectCache()Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->remove(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 p1, 0x0

    return-object p1

    .line 152
    :cond_56
    throw p1
.end method

.method resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)Z
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            "I)Z"
        }
    .end annotation

    .line 120
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 121
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->directory:Ljava/io/File;

    invoke-direct {v1, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4f

    .line 123
    array-length v3, v1

    move v4, v2

    :goto_19
    if-lt v4, v3, :cond_1c

    goto :goto_4f

    :cond_1c
    aget-object v5, v1, v4

    .line 124
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x26

    if-eq v6, v7, :cond_27

    goto :goto_4c

    .line 128
    :cond_27
    :try_start_27
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 129
    invoke-virtual {p2, v5}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v6

    if-nez v6, :cond_45

    .line 130
    invoke-interface {p1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_45
    .catch Ljava/lang/IllegalArgumentException; {:try_start_27 .. :try_end_45} :catch_4c

    .line 135
    :cond_45
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v5

    if-le v5, p3, :cond_4c

    return v2

    :catch_4c
    :cond_4c
    :goto_4c
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    :cond_4f
    :goto_4f
    const/4 p1, 0x1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LooseObjects["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->directory:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method unpackedObjectCache()Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;
    .registers 2

    .line 202
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->unpackedObjectCache:Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;

    return-object v0
.end method
