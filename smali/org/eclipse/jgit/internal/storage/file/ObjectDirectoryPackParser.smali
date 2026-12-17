###### Class org.eclipse.jgit.internal.storage.file.ObjectDirectoryPackParser (org.eclipse.jgit.internal.storage.file.ObjectDirectoryPackParser)
.class public Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;
.super Lorg/eclipse/jgit/transport/PackParser;
.source "ObjectDirectoryPackParser.java"


# instance fields
.field private final crc:Ljava/util/zip/CRC32;

.field private final db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

.field private def:Ljava/util/zip/Deflater;

.field private indexVersion:I

.field private keepEmpty:Z

.field private newPack:Lorg/eclipse/jgit/internal/storage/file/Pack;

.field private origEnd:J

.field private origHash:[B

.field private out:Ljava/io/RandomAccessFile;

.field private packEnd:J

.field private packHash:[B

.field private pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field private final tailDigest:Ljava/security/MessageDigest;

.field private tmpIdx:Ljava/io/File;

.field private tmpPack:Ljava/io/File;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;Ljava/io/InputStream;)V
    .registers 4

    .line 97
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/PackParser;-><init>(Lorg/eclipse/jgit/lib/ObjectDatabase;Ljava/io/InputStream;)V

    .line 98
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    .line 99
    new-instance p2, Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getConfig()Lorg/eclipse/jgit/lib/Config;

    move-result-object v0

    invoke-direct {p2, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    .line 100
    new-instance p2, Ljava/util/zip/CRC32;

    invoke-direct {p2}, Ljava/util/zip/CRC32;-><init>()V

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    .line 101
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tailDigest:Ljava/security/MessageDigest;

    .line 103
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getConfig()Lorg/eclipse/jgit/lib/Config;

    move-result-object p1

    sget-object p2, Lorg/eclipse/jgit/lib/CoreConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/Config;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/CoreConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/CoreConfig;->getPackIndexVersion()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->indexVersion:I

    return-void
.end method

.method private static baseName(Ljava/io/File;)Ljava/lang/String;
    .registers 3

    .line 304
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2e

    .line 305
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private cleanupTemporaryFiles()V
    .registers 2

    .line 309
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpIdx:Ljava/io/File;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpIdx:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 310
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpIdx:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V

    .line 311
    :cond_17
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpPack:Ljava/io/File;

    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpPack:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 312
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpPack:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V

    :cond_2e
    return-void
.end method

.method private renameAndOpenPack(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/PackLock;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 417
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->keepEmpty:Z

    const/4 v1, 0x0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->getObjectCount()I

    move-result v0

    if-nez v0, :cond_f

    .line 418
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->cleanupTemporaryFiles()V

    return-object v1

    .line 422
    :cond_f
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v0

    const/16 v2, 0x14

    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    .line 424
    :goto_19
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->getObjectCount()I

    move-result v5

    if-lt v4, v5, :cond_149

    .line 430
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 431
    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getDirectory()Ljava/io/File;

    move-result-object v4

    const-string v5, "pack"

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 432
    new-instance v4, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    sget-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-direct {v4, v2, v0, v5}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 433
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v0

    .line 434
    new-instance v5, Lorg/eclipse/jgit/internal/storage/file/PackLock;

    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v6

    invoke-direct {v5, v4, v6}, Lorg/eclipse/jgit/internal/storage/file/PackLock;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    .line 436
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_7b

    invoke-virtual {v2}, Ljava/io/File;->mkdir()Z

    move-result v6

    if-nez v6, :cond_7b

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_60

    goto :goto_7b

    .line 440
    :cond_60
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->cleanupTemporaryFiles()V

    .line 441
    new-instance p1, Ljava/io/IOException;

    .line 442
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->cannotCreateDirectory:Ljava/lang/String;

    new-array v1, v7, [Ljava/lang/Object;

    .line 443
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    .line 441
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 446
    :cond_7b
    :goto_7b
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->exists()Z

    move-result v2

    if-eqz v2, :cond_85

    .line 449
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->cleanupTemporaryFiles()V

    return-object v1

    :cond_85
    if-eqz p1, :cond_a7

    .line 458
    :try_start_87
    invoke-virtual {v5, p1}, Lorg/eclipse/jgit/internal/storage/file/PackLock;->lock(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8e

    goto :goto_a7

    .line 459
    :cond_8e
    new-instance p1, Lorg/eclipse/jgit/errors/LockFailedException;

    .line 461
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->cannotLockPackIn:Ljava/lang/String;

    new-array v1, v7, [Ljava/lang/Object;

    aput-object v4, v1, v3

    .line 460
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 459
    invoke-direct {p1, v4, v0}, Lorg/eclipse/jgit/errors/LockFailedException;-><init>(Ljava/io/File;Ljava/lang/String;)V

    throw p1
    :try_end_a2
    .catch Ljava/io/IOException; {:try_start_87 .. :try_end_a2} :catch_a2

    :catch_a2
    move-exception p1

    .line 463
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->cleanupTemporaryFiles()V

    .line 464
    throw p1

    .line 469
    :cond_a7
    :goto_a7
    :try_start_a7
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpPack:Ljava/io/File;

    new-array v6, v7, [Ljava/nio/file/CopyOption;

    .line 470
    sget-object v8, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v8, v6, v3

    .line 469
    invoke-static {v2, v4, v6}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_b2
    .catch Ljava/io/IOException; {:try_start_a7 .. :try_end_b2} :catch_12e

    .line 479
    :try_start_b2
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpIdx:Ljava/io/File;

    new-array v6, v7, [Ljava/nio/file/CopyOption;

    sget-object v8, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v8, v6, v3

    invoke-static {v2, v0, v6}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_bd
    .catch Ljava/io/IOException; {:try_start_b2 .. :try_end_bd} :catch_10a

    .line 491
    :try_start_bd
    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v2

    .line 492
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size()J

    move-result-wide v8

    invoke-virtual {v6, v8, v9}, Lorg/eclipse/jgit/storage/pack/PackConfig;->doWaitPreventRacyPack(J)Z

    move-result v6

    if-eqz v6, :cond_d2

    .line 493
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->waitUntilNotRacy()V
    :try_end_d0
    .catch Ljava/lang/InterruptedException; {:try_start_bd .. :try_end_d0} :catch_d1

    goto :goto_d2

    :catch_d1
    move v3, v7

    .line 499
    :cond_d2
    :goto_d2
    :try_start_d2
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->openPack(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->newPack:Lorg/eclipse/jgit/internal/storage/file/Pack;
    :try_end_da
    .catch Ljava/io/IOException; {:try_start_d2 .. :try_end_da} :catch_e9
    .catchall {:try_start_d2 .. :try_end_da} :catchall_e7

    if-eqz v3, :cond_e3

    .line 510
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_e3
    if-eqz p1, :cond_e6

    move-object v1, v5

    :cond_e6
    return-object v1

    :catchall_e7
    move-exception p1

    goto :goto_100

    :catch_e9
    move-exception p1

    .line 501
    :try_start_ea
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/PackLock;->unlock()V

    .line 502
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->exists()Z

    move-result v1

    if-eqz v1, :cond_f6

    .line 503
    invoke-static {v4}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    .line 504
    :cond_f6
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->exists()Z

    move-result v1

    if-eqz v1, :cond_ff

    .line 505
    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    .line 506
    :cond_ff
    throw p1
    :try_end_100
    .catchall {:try_start_ea .. :try_end_100} :catchall_e7

    :goto_100
    if-eqz v3, :cond_109

    .line 510
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 512
    :cond_109
    throw p1

    :catch_10a
    move-exception p1

    .line 481
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->cleanupTemporaryFiles()V

    .line 482
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/PackLock;->unlock()V

    .line 483
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->delete()Z

    move-result v1

    if-nez v1, :cond_11a

    .line 484
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->deleteOnExit()V

    .line 485
    :cond_11a
    new-instance v1, Ljava/io/IOException;

    .line 486
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotMoveIndexTo:Ljava/lang/String;

    new-array v4, v7, [Ljava/lang/Object;

    aput-object v0, v4, v3

    .line 485
    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_12e
    move-exception p1

    .line 472
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->cleanupTemporaryFiles()V

    .line 473
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/PackLock;->unlock()V

    .line 474
    new-instance v0, Ljava/io/IOException;

    .line 475
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotMovePackTo:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    aput-object v4, v2, v3

    .line 474
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 425
    :cond_149
    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->getObject(I)Lorg/eclipse/jgit/transport/PackedObjectInfo;

    move-result-object v5

    .line 426
    invoke-virtual {v5, v2, v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->copyRawTo([BI)V

    .line 427
    invoke-virtual {v0, v2}, Ljava/security/MessageDigest;->update([B)V

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_19
.end method

.method private writeIdx()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 403
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->getSortedObjectList(Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 404
    :try_start_5
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpIdx:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_2f

    .line 406
    :try_start_c
    iget v3, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->indexVersion:I

    if-gtz v3, :cond_15

    .line 407
    invoke-static {v2, v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->createOldestPossible(Ljava/io/OutputStream;Ljava/util/List;)Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;

    move-result-object v3

    goto :goto_19

    .line 409
    :cond_15
    invoke-static {v2, v3}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->createVersion(Ljava/io/OutputStream;I)Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;

    move-result-object v3

    .line 410
    :goto_19
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packHash:[B

    invoke-virtual {v3, v1, v4}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->write(Ljava/util/List;[B)V

    .line 411
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_2a

    .line 412
    :try_start_26
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_2a
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    throw v0
    :try_end_2f
    .catchall {:try_start_26 .. :try_end_2f} :catchall_2f

    :catchall_2f
    move-exception v1

    if-eqz v0, :cond_38

    if-eq v0, v1, :cond_39

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_39

    :cond_38
    move-object v0, v1

    :cond_39
    :goto_39
    throw v0
.end method


# virtual methods
.method protected checkCRC(I)Z
    .registers 4

    .line 300
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    long-to-int v0, v0

    if-ne p1, v0, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;
    .registers 2

    .line 141
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->newPack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    return-object v0
.end method

.method public getPackSize()J
    .registers 7

    .line 147
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->newPack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    if-nez v0, :cond_9

    .line 148
    invoke-super {p0}, Lorg/eclipse/jgit/transport/PackParser;->getPackSize()J

    move-result-wide v0

    return-wide v0

    .line 150
    :cond_9
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v0

    .line 151
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 152
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 153
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x5

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ".idx"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 154
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 155
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 156
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    add-long/2addr v1, v3

    :cond_43
    return-wide v1
.end method

.method protected onAppendBase(I[BLorg/eclipse/jgit/transport/PackedObjectInfo;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 319
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packEnd:J

    invoke-virtual {p3, v0, v1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setOffset(J)V

    .line 321
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->buffer()[B

    move-result-object v0

    .line 322
    array-length v1, p2

    shl-int/lit8 p1, p1, 0x4

    and-int/lit8 v2, v1, 0xf

    or-int/2addr p1, v2

    int-to-byte p1, p1

    const/4 v2, 0x0

    .line 324
    aput-byte p1, v0, v2

    ushr-int/lit8 p1, v1, 0x4

    const/4 v1, 0x1

    move v3, v1

    :goto_17
    if-gtz p1, :cond_83

    .line 332
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tailDigest:Ljava/security/MessageDigest;

    invoke-virtual {p1, v0, v2, v3}, Ljava/security/MessageDigest;->update([BII)V

    .line 333
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    .line 334
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1, v0, v2, v3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 335
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packEnd:J

    invoke-virtual {p1, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 336
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {p1, v0, v2, v3}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 337
    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packEnd:J

    int-to-long v6, v3

    add-long/2addr v4, v6

    iput-wide v4, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packEnd:J

    .line 339
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->def:Ljava/util/zip/Deflater;

    if-nez p1, :cond_47

    .line 340
    new-instance p1, Ljava/util/zip/Deflater;

    const/4 v3, -0x1

    invoke-direct {p1, v3, v2}, Ljava/util/zip/Deflater;-><init>(IZ)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->def:Ljava/util/zip/Deflater;

    goto :goto_4a

    .line 342
    :cond_47
    invoke-virtual {p1}, Ljava/util/zip/Deflater;->reset()V

    .line 343
    :goto_4a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->def:Ljava/util/zip/Deflater;

    invoke-virtual {p1, p2}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 344
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->def:Ljava/util/zip/Deflater;

    invoke-virtual {p1}, Ljava/util/zip/Deflater;->finish()V

    .line 346
    :goto_54
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->def:Ljava/util/zip/Deflater;

    invoke-virtual {p1}, Ljava/util/zip/Deflater;->finished()Z

    move-result p1

    if-eqz p1, :cond_67

    .line 354
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p1

    long-to-int p1, p1

    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setCRC(I)V

    return v1

    .line 347
    :cond_67
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->def:Ljava/util/zip/Deflater;

    invoke-virtual {p1, v0}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result p1

    .line 348
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tailDigest:Ljava/security/MessageDigest;

    invoke-virtual {p2, v0, v2, p1}, Ljava/security/MessageDigest;->update([BII)V

    .line 349
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p2, v0, v2, p1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 350
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {p2, v0, v2, p1}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 351
    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packEnd:J

    int-to-long p1, p1

    add-long/2addr v3, p1

    iput-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packEnd:J

    goto :goto_54

    :cond_83
    add-int/lit8 v4, v3, -0x1

    .line 327
    aget-byte v5, v0, v4

    or-int/lit8 v5, v5, -0x80

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    add-int/lit8 v4, v3, 0x1

    and-int/lit8 v5, p1, 0x7f

    int-to-byte v5, v5

    .line 328
    aput-byte v5, v0, v3

    ushr-int/lit8 p1, p1, 0x7

    move v3, v4

    goto :goto_17
.end method

.method protected onBeginOfsDelta(JJJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    return-void
.end method

.method protected onBeginRefDelta(JLorg/eclipse/jgit/lib/AnyObjectId;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 225
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    return-void
.end method

.method protected onBeginWholeObject(JIJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    return-void
.end method

.method protected onEndDelta()Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    new-instance v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;-><init>()V

    .line 232
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->setCRC(I)V

    return-object v0
.end method

.method protected onEndThinPack()V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 361
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->buffer()[B

    move-result-object v0

    .line 363
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v1

    .line 364
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v2

    .line 365
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v3

    .line 367
    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->origEnd:J

    .line 368
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    const-wide/16 v7, 0x0

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 369
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    const/4 v9, 0x0

    const/16 v10, 0xc

    invoke-virtual {v6, v0, v9, v10}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 370
    invoke-virtual {v1, v0, v9, v10}, Ljava/security/MessageDigest;->update([BII)V

    const-wide/16 v11, 0xc

    sub-long/2addr v4, v11

    const/16 v6, 0x8

    .line 373
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->getObjectCount()I

    move-result v11

    invoke-static {v0, v6, v11}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 374
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 375
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v6, v0, v9, v10}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 376
    invoke-virtual {v3, v0, v9, v10}, Ljava/security/MessageDigest;->update([BII)V

    .line 379
    :goto_3d
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v6, v0}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v6

    if-gez v6, :cond_74

    .line 394
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->origHash:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_68

    .line 395
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tailDigest:Ljava/security/MessageDigest;

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_68

    .line 399
    invoke-virtual {v3}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packHash:[B

    return-void

    .line 396
    :cond_68
    new-instance v0, Ljava/io/IOException;

    .line 397
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->packCorruptedWhileWritingToFilesystem:Ljava/lang/String;

    .line 396
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_74
    cmp-long v10, v4, v7

    if-eqz v10, :cond_8d

    int-to-long v10, v6

    .line 383
    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v10, v10

    .line 384
    invoke-virtual {v1, v0, v9, v10}, Ljava/security/MessageDigest;->update([BII)V

    int-to-long v11, v10

    sub-long/2addr v4, v11

    cmp-long v11, v4, v7

    if-nez v11, :cond_90

    sub-int v11, v6, v10

    .line 387
    invoke-virtual {v2, v0, v10, v11}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_90

    .line 389
    :cond_8d
    invoke-virtual {v2, v0, v9, v6}, Ljava/security/MessageDigest;->update([BII)V

    .line 391
    :cond_90
    :goto_90
    invoke-virtual {v3, v0, v9, v6}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_3d
.end method

.method protected onEndWholeObject(Lorg/eclipse/jgit/transport/PackedObjectInfo;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setCRC(I)V

    return-void
.end method

.method protected onInflatedObjectData(Lorg/eclipse/jgit/transport/PackedObjectInfo;I[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected onObjectData(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 254
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1, p2, p3, p4}, Ljava/util/zip/CRC32;->update([BII)V

    return-void
.end method

.method protected onObjectHeader(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1, p2, p3, p4}, Ljava/util/zip/CRC32;->update([BII)V

    return-void
.end method

.method protected onPackFooter([B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packEnd:J

    .line 268
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->origEnd:J

    .line 269
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->origHash:[B

    .line 270
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packHash:[B

    return-void
.end method

.method protected onPackHeader(J)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected onStoreStream([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/RandomAccessFile;->write([BII)V

    return-void
.end method

.method public parse(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "incoming_"

    const-string v2, ".pack"

    invoke-static {v1, v2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpPack:Ljava/io/File;

    .line 165
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getDirectory()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpPack:Ljava/io/File;

    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->baseName(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ".idx"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpIdx:Ljava/io/File;

    .line 167
    :try_start_36
    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpPack:Ljava/io/File;

    const-string v2, "rw"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    .line 169
    invoke-super {p0, p1, p2}, Lorg/eclipse/jgit/transport/PackParser;->parse(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;

    .line 171
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packEnd:J

    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 172
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->packHash:[B

    invoke-virtual {p1, p2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 173
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 174
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->close()V

    .line 176
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->writeIdx()V

    .line 178
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpPack:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->setReadOnly()Z

    .line 179
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->tmpIdx:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->setReadOnly()Z

    .line 181
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->getLockMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->renameAndOpenPack(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/PackLock;

    move-result-object p1
    :try_end_76
    .catchall {:try_start_36 .. :try_end_76} :catchall_94

    .line 183
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->def:Ljava/util/zip/Deflater;

    if-eqz p2, :cond_7d

    .line 184
    invoke-virtual {p2}, Ljava/util/zip/Deflater;->end()V

    .line 186
    :cond_7d
    :try_start_7d
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    if-eqz p2, :cond_90

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->isOpen()Z

    move-result p2

    if-eqz p2, :cond_90

    .line 187
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_7d .. :try_end_90} :catch_90

    .line 191
    :catch_90
    :cond_90
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->cleanupTemporaryFiles()V

    return-object p1

    :catchall_94
    move-exception p1

    .line 183
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->def:Ljava/util/zip/Deflater;

    if-eqz p2, :cond_9c

    .line 184
    invoke-virtual {p2}, Ljava/util/zip/Deflater;->end()V

    .line 186
    :cond_9c
    :try_start_9c
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    if-eqz p2, :cond_af

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/channels/FileChannel;->isOpen()Z

    move-result p2

    if-eqz p2, :cond_af

    .line 187
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_af
    .catch Ljava/io/IOException; {:try_start_9c .. :try_end_af} :catch_af

    .line 191
    :catch_af
    :cond_af
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->cleanupTemporaryFiles()V

    .line 192
    throw p1
.end method

.method protected readDatabase([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 294
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result p1

    return p1
.end method

.method protected seekDatabase(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 277
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->getOffset()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 278
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    .line 279
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->readObjectHeader(Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    move-result-object p1

    return-object p1
.end method

.method protected seekDatabase(Lorg/eclipse/jgit/transport/PackedObjectInfo;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 286
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 287
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    .line 288
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->readObjectHeader(Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    move-result-object p1

    return-object p1
.end method

.method public setIndexVersion(I)V
    .registers 2

    .line 115
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->indexVersion:I

    return-void
.end method

.method public setKeepEmpty(Z)V
    .registers 2

    .line 129
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;->keepEmpty:Z

    return-void
.end method
