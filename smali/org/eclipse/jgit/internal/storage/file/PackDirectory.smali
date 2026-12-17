###### Class org.eclipse.jgit.internal.storage.file.PackDirectory (org.eclipse.jgit.internal.storage.file.PackDirectory)
.class Lorg/eclipse/jgit/internal/storage/file/PackDirectory;
.super Ljava/lang/Object;
.source "PackDirectory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;
    }
.end annotation


# static fields
.field private static final LOG:Lorg/slf4j/Logger;

.field private static final NO_PACKS:Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;


# instance fields
.field private final config:Lorg/eclipse/jgit/lib/Config;

.field private final directory:Ljava/io/File;

.field private final packList:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 61
    const-class v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 60
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->LOG:Lorg/slf4j/Logger;

    .line 63
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->DIRTY:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    const/4 v2, 0x0

    new-array v2, v2, [Lorg/eclipse/jgit/internal/storage/file/Pack;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;[Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;)V
    .registers 3

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->config:Lorg/eclipse/jgit/lib/Config;

    .line 82
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->directory:Ljava/io/File;

    .line 83
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    sget-object p2, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method private doLogExponentialBackoff(I)Z
    .registers 3

    add-int/lit8 v0, p1, -0x1

    and-int/2addr p1, v0

    if-nez p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    const/4 p1, 0x0

    return p1
.end method

.method private getPackFilesByExtById()Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/internal/storage/pack/PackExt;",
            "Lorg/eclipse/jgit/internal/storage/file/PackFile;",
            ">;>;"
        }
    .end annotation

    .line 511
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->directory:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    .line 513
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 515
    :cond_d
    new-instance v1, Ljava/util/HashMap;

    .line 516
    array-length v2, v0

    div-int/lit8 v2, v2, 0x2

    .line 515
    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 517
    array-length v2, v0

    const/4 v3, 0x0

    :goto_17
    if-lt v3, v2, :cond_1a

    return-object v1

    :cond_1a
    aget-object v4, v0, v3

    .line 519
    :try_start_1c
    new-instance v5, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->directory:Ljava/io/File;

    invoke-direct {v5, v6, v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 520
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPackExt()Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v4

    if-eqz v4, :cond_4a

    .line 522
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    if-nez v4, :cond_43

    .line 524
    new-instance v4, Ljava/util/EnumMap;

    const-class v6, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-direct {v4, v6}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 525
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    :cond_43
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPackExt()Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v6

    invoke-interface {v4, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1c .. :try_end_4a} :catch_4a

    :catch_4a
    :cond_4a
    add-int/lit8 v3, v3, 0x1

    goto :goto_17
.end method

.method private handlePackError(Ljava/io/IOException;Lorg/eclipse/jgit/internal/storage/file/Pack;)V
    .registers 10

    .line 288
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->exceptionWhileReadingPack:Ljava/lang/String;

    .line 289
    instance-of v1, p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_4a

    .line 290
    instance-of v1, p1, Lorg/eclipse/jgit/errors/PackInvalidException;

    if-eqz v1, :cond_11

    goto :goto_4a

    .line 296
    :cond_11
    instance-of v1, p1, Ljava/io/FileNotFoundException;

    const/4 v4, 0x0

    if-eqz v1, :cond_35

    .line 297
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->exists()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 298
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->packInaccessible:Ljava/lang/String;

    .line 299
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->incrementTransientErrorCount()I

    move-result v1

    goto :goto_69

    .line 301
    :cond_2b
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v4, v1, Lorg/eclipse/jgit/internal/JGitText;->packWasDeleted:Ljava/lang/String;

    .line 302
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->remove(Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    goto :goto_68

    .line 304
    :cond_35
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->isStaleFileHandleInCausalChain(Ljava/lang/Throwable;)Z

    move-result v1

    if-eqz v1, :cond_45

    .line 305
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v4, v1, Lorg/eclipse/jgit/internal/JGitText;->packHandleIsStale:Ljava/lang/String;

    .line 306
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->remove(Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    goto :goto_68

    .line 308
    :cond_45
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->incrementTransientErrorCount()I

    move-result v1

    goto :goto_69

    .line 291
    :cond_4a
    :goto_4a
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v4, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptPack:Ljava/lang/String;

    .line 292
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->LOG:Lorg/slf4j/Logger;

    new-array v5, v2, [Ljava/lang/Object;

    .line 293
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v6

    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v3

    .line 292
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 295
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->remove(Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    :goto_68
    move v1, v3

    :goto_69
    if-eqz v4, :cond_81

    .line 311
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->LOG:Lorg/slf4j/Logger;

    new-array v1, v2, [Ljava/lang/Object;

    .line 312
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v3

    .line 311
    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a3

    .line 314
    :cond_81
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->doLogExponentialBackoff(I)Z

    move-result v4

    if-eqz v4, :cond_a3

    .line 317
    sget-object v4, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->LOG:Lorg/slf4j/Logger;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    .line 318
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v5, v3

    .line 319
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v5, v2

    .line 317
    invoke-static {v0, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v4, p2, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_a3
    :goto_a3
    return-void
.end method

.method private static indexOf([Lorg/eclipse/jgit/internal/storage/file/Pack;Lorg/eclipse/jgit/internal/storage/file/Pack;)I
    .registers 4

    const/4 v0, 0x0

    .line 392
    :goto_1
    array-length v1, p0

    if-lt v0, v1, :cond_6

    const/4 p0, -0x1

    return p0

    .line 393
    :cond_6
    aget-object v1, p0, v0

    if-ne v1, p1, :cond_b

    return v0

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private remove(Lorg/eclipse/jgit/internal/storage/file/Pack;)V
    .registers 8

    .line 375
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    .line 377
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 378
    invoke-static {v1, p1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->indexOf([Lorg/eclipse/jgit/internal/storage/file/Pack;Lorg/eclipse/jgit/internal/storage/file/Pack;)I

    move-result v2

    if-gez v2, :cond_11

    goto :goto_2f

    .line 383
    :cond_11
    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    new-array v4, v3, [Lorg/eclipse/jgit/internal/storage/file/Pack;

    const/4 v5, 0x0

    .line 384
    invoke-static {v1, v5, v4, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v2, 0x1

    sub-int/2addr v3, v2

    .line 385
    invoke-static {v1, v5, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 386
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-direct {v1, v2, v4}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;[Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    .line 387
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v2, v0, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 388
    :goto_2f
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->close()V

    return-void
.end method

.method private static reuseMap(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;"
        }
    .end annotation

    .line 473
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 474
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-lt v2, v1, :cond_c

    return-object v0

    :cond_c
    aget-object v3, p0, v2

    .line 475
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalid()Z

    move-result v4

    if-eqz v4, :cond_18

    .line 479
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->close()V

    goto :goto_36

    .line 483
    :cond_18
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/internal/storage/file/Pack;

    if-eqz v4, :cond_36

    .line 491
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 492
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->close()V

    :cond_36
    :goto_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_9
.end method

.method private scanPacks(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;
    .registers 6

    .line 401
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    monitor-enter v0

    .line 404
    :cond_3
    :try_start_3
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    if-eq v1, p1, :cond_f

    .line 409
    monitor-exit v0

    return-object v1

    .line 411
    :cond_f
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->scanPacksImpl(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    move-result-object v2

    if-ne v2, v1, :cond_17

    .line 413
    monitor-exit v0

    return-object v2

    .line 415
    :cond_17
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v3, v1, v2}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 416
    monitor-exit v0

    return-object v2

    :catchall_21
    move-exception p1

    .line 401
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw p1
.end method

.method private scanPacksImpl(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;
    .registers 12

    .line 421
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->reuseMap(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Ljava/util/Map;

    move-result-object v0

    .line 422
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->directory:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v1

    .line 423
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->getPackFilesByExtById()Ljava/util/Map;

    move-result-object v2

    .line 424
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 427
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v4, 0x0

    move v5, v4

    .line 426
    :cond_21
    :goto_21
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_78

    if-nez v5, :cond_3d

    .line 454
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3d

    iget-object v2, p1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->equals(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 455
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->setClean(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)V

    return-object p1

    .line 459
    :cond_3d
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_45
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_6e

    .line 463
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5b

    .line 464
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    invoke-direct {p1, v1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;[Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    return-object p1

    :cond_5b
    new-array p1, v4, [Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 467
    invoke-interface {v3, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 468
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/Pack;->SORT:Ljava/util/Comparator;

    invoke-static {p1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 469
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;[Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    return-object v0

    .line 459
    :cond_6e
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 460
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->close()V

    goto :goto_45

    .line 427
    :cond_78
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    .line 428
    sget-object v7, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    if-eqz v7, :cond_21

    .line 429
    sget-object v8, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-interface {v6, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_91

    goto :goto_21

    .line 437
    :cond_91
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/eclipse/jgit/internal/storage/file/Pack;

    if-eqz v8, :cond_b3

    .line 439
    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getFileSnapshot()Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;

    move-result-object v9

    invoke-virtual {v9, v7}, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v9

    if-nez v9, :cond_b3

    .line 440
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 441
    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_21

    .line 445
    :cond_b3
    new-instance v5, Lorg/eclipse/jgit/internal/storage/file/Pack;

    sget-object v8, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-direct {v5, v7, v6}, Lorg/eclipse/jgit/internal/storage/file/Pack;-><init>(Ljava/io/File;Lorg/eclipse/jgit/internal/storage/file/PackFile;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x1

    goto/16 :goto_21
.end method


# virtual methods
.method close()V
    .registers 5

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    .line 101
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    if-eq v0, v1, :cond_23

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v2, v0, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 102
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_18
    if-lt v2, v1, :cond_1b

    goto :goto_23

    :cond_1b
    aget-object v3, v0, v2

    .line 103
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->close()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_23
    :goto_23
    return-void
.end method

.method create()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->directory:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    return-void
.end method

.method getDirectory()Ljava/io/File;
    .registers 2

    .line 92
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->directory:Ljava/io/File;

    return-object v0
.end method

.method getPack(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/file/Pack;
    .registers 13
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 148
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    .line 149
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    if-lt v4, v2, :cond_17

    .line 164
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->searchPacksAgain(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 149
    :cond_17
    aget-object v5, v1, v4

    .line 151
    :try_start_19
    invoke-virtual {v5, p1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->hasObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v6
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_1d} :catch_20

    if-eqz v6, :cond_40

    return-object v5

    :catch_20
    move-exception v6

    .line 158
    sget-object v7, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->LOG:Lorg/slf4j/Logger;

    .line 159
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v8

    iget-object v8, v8, Lorg/eclipse/jgit/internal/JGitText;->unableToReadPackfile:Ljava/lang/String;

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Object;

    .line 160
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v10

    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v3

    .line 158
    invoke-static {v8, v9}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v6}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 161
    invoke-direct {p0, v5}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->remove(Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    :cond_40
    add-int/lit8 v4, v4, 0x1

    goto :goto_d
.end method

.method getPacks()Ljava/util/Collection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;"
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    .line 110
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    if-ne v0, v1, :cond_10

    .line 111
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->scanPacks(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    move-result-object v0

    .line 113
    :cond_10
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 114
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method getSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 12

    .line 235
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    .line 236
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-lt v3, v2, :cond_17

    .line 254
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->searchPacksAgain(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 p1, -0x1

    return-wide p1

    .line 236
    :cond_17
    aget-object v4, v1, v3

    .line 238
    :try_start_19
    invoke-virtual {v4, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getObjectSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v5

    .line 239
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/Pack;->resetTransientErrorCount()V
    :try_end_20
    .catch Lorg/eclipse/jgit/errors/PackMismatchException; {:try_start_19 .. :try_end_20} :catch_2c
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_20} :catch_27

    const-wide/16 v7, 0x0

    cmp-long v4, v7, v5

    if-gtz v4, :cond_33

    return-wide v5

    :catch_27
    move-exception v5

    .line 249
    invoke-direct {p0, v5, v4}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->handlePackError(Ljava/io/IOException;Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    goto :goto_33

    .line 245
    :catch_2c
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->searchPacksAgain(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Z

    move-result v4

    if-eqz v4, :cond_33

    goto :goto_0

    :cond_33
    :goto_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_c
.end method

.method has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 2

    .line 131
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->getPack(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method insert(Lorg/eclipse/jgit/internal/storage/file/Pack;)V
    .registers 9

    .line 351
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    .line 357
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 358
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v2

    .line 359
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_15
    if-lt v5, v3, :cond_32

    .line 365
    array-length v2, v1

    const/4 v3, 0x1

    add-int/2addr v2, v3

    new-array v2, v2, [Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 366
    aput-object p1, v2, v4

    .line 367
    array-length v5, v1

    invoke-static {v1, v4, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 368
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-direct {v1, v3, v2}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;[Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    .line 369
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v2, v0, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 359
    :cond_32
    aget-object v6, v1, v5

    .line 360
    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v6

    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_43

    return-void

    :cond_43
    add-int/lit8 v5, v5, 0x1

    goto :goto_15
.end method

.method open(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 9

    .line 209
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    .line 210
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-lt v3, v2, :cond_16

    .line 227
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->searchPacksAgain(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 210
    :cond_16
    aget-object v4, v1, v3

    .line 212
    :try_start_18
    invoke-virtual {v4, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->get(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v5

    .line 213
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/Pack;->resetTransientErrorCount()V
    :try_end_1f
    .catch Lorg/eclipse/jgit/errors/PackMismatchException; {:try_start_18 .. :try_end_1f} :catch_27
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1f} :catch_22

    if-eqz v5, :cond_2e

    return-object v5

    :catch_22
    move-exception v5

    .line 222
    invoke-direct {p0, v5, v4}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->handlePackError(Ljava/io/IOException;Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    goto :goto_2e

    .line 218
    :catch_27
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->searchPacksAgain(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Z

    move-result v4

    if-eqz v4, :cond_2e

    goto :goto_0

    :cond_2e
    :goto_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_c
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

    .line 186
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    .line 189
    :cond_4
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    .line 190
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_11
    if-lt v5, v3, :cond_21

    .line 201
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v2

    if-ne v2, v0, :cond_1f

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->searchPacksAgain(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Z

    move-result v1

    if-nez v1, :cond_4

    :cond_1f
    const/4 p1, 0x1

    return p1

    .line 190
    :cond_21
    aget-object v6, v2, v5

    .line 192
    :try_start_23
    invoke-virtual {v6, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)V

    .line 193
    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/file/Pack;->resetTransientErrorCount()V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_29} :catch_2a

    goto :goto_2e

    :catch_2a
    move-exception v7

    .line 195
    invoke-direct {p0, v7, v6}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->handlePackError(Ljava/io/IOException;Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    .line 197
    :goto_2e
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v6

    if-le v6, p3, :cond_35

    return v4

    :cond_35
    add-int/lit8 v5, v5, 0x1

    goto :goto_11
.end method

.method searchPacksAgain(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Z
    .registers 6

    .line 340
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->config:Lorg/eclipse/jgit/lib/Config;

    const-string v1, "core"

    const-string v2, "trustfolderstat"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 344
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->directory:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 345
    :cond_17
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->scanPacks(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    move-result-object v0

    if-eq p1, v0, :cond_1e

    return v3

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method selectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    .registers 10

    .line 260
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    .line 262
    :goto_8
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-lt v3, v2, :cond_f

    goto :goto_2d

    :cond_f
    aget-object v4, v1, v3

    .line 264
    :try_start_11
    invoke-virtual {v4, p3, p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->representation(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;

    move-result-object v5

    .line 265
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/Pack;->resetTransientErrorCount()V

    if-eqz v5, :cond_25

    .line 267
    invoke-virtual {p1, p2, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->select(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;)V

    .line 268
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->checkSearchForReuseTimeout()V
    :try_end_20
    .catch Lorg/eclipse/jgit/errors/SearchForReuseTimeout; {:try_start_11 .. :try_end_20} :catch_2d
    .catch Lorg/eclipse/jgit/errors/PackMismatchException; {:try_start_11 .. :try_end_20} :catch_28
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_20} :catch_21

    goto :goto_25

    :catch_21
    move-exception v5

    .line 278
    invoke-direct {p0, v5, v4}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->handlePackError(Ljava/io/IOException;Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    :cond_25
    :goto_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 275
    :catch_28
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->scanPacks(Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;)Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;

    move-result-object v0

    goto :goto_8

    :catch_2d
    :goto_2d
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PackDirectory["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->getDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackDirectory.PackList (org.eclipse.jgit.internal.storage.file.PackDirectory$PackList)
.class final Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;
.super Ljava/lang/Object;
.source "PackDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "PackList"
.end annotation


# instance fields
.field final packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

.field final snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;[Lorg/eclipse/jgit/internal/storage/file/Pack;)V
    .registers 3

    .line 543
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 544
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 545
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackDirectory$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    return-void
.end method
