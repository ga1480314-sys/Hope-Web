###### Class org.eclipse.jgit.internal.storage.file.Pack (org.eclipse.jgit.internal.storage.file.Pack)
.class public Lorg/eclipse/jgit/internal/storage/file/Pack;
.super Ljava/lang/Object;
.source "Pack.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final LOG:Lorg/slf4j/Logger;

.field public static final SORT:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private activeCopyRawData:I

.field private activeWindows:I

.field private bitmapIdx:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

.field private bitmapIdxFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end field

.field private volatile corruptObjects:Lorg/eclipse/jgit/util/LongList;

.field private fd:Ljava/io/RandomAccessFile;

.field private fileSnapshot:Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;

.field final hash:I

.field private volatile invalid:Z

.field private volatile invalidatingCause:Ljava/lang/Exception;

.field private keepFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

.field length:J

.field private volatile loadedIdx:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

.field private packChecksum:[B

.field private final packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

.field packLastModified:Ljava/time/Instant;

.field private final readLock:Ljava/lang/Object;

.field private reverseIdx:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

.field private transientErrorCount:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 72
    const-class v0, Lorg/eclipse/jgit/internal/storage/file/Pack;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/Pack;->LOG:Lorg/slf4j/Logger;

    .line 77
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/Pack$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/Pack$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/Pack;->SORT:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/internal/storage/file/PackFile;)V
    .registers 4
    .param p2    # Lorg/eclipse/jgit/internal/storage/file/PackFile;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->readLock:Ljava/lang/Object;

    .line 108
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->transientErrorCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 136
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    .line 137
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fileSnapshot:Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;

    .line 138
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->lastModifiedInstant()Ljava/time/Instant;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packLastModified:Ljava/time/Instant;

    .line 139
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->bitmapIdxFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    .line 144
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    mul-int/lit8 p1, p1, 0x1f

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->hash:I

    const-wide p1, 0x7fffffffffffffffL

    .line 145
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->length:J

    return-void
.end method

.method private declared-synchronized beginCopyAsIs(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;
        }
    .end annotation

    monitor-enter p0

    .line 610
    :try_start_1
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeCopyRawData:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeCopyRawData:I

    if-ne v0, v1, :cond_18

    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeWindows:I
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_1a

    if-nez v0, :cond_18

    .line 612
    :try_start_d
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->doOpen()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_10} :catch_11
    .catchall {:try_start_d .. :try_end_10} :catchall_1a

    goto :goto_18

    :catch_11
    move-exception v0

    .line 614
    :try_start_12
    new-instance v1, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;-><init>(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Ljava/lang/Throwable;)V

    throw v1
    :try_end_18
    .catchall {:try_start_12 .. :try_end_18} :catchall_1a

    .line 618
    :cond_18
    :goto_18
    monitor-exit p0

    return-void

    :catchall_1a
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private copyAsIs2(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;ZLorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    .registers 40
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    move-object/from16 v9, p2

    const/4 v1, 0x0

    if-eqz p3, :cond_10

    .line 398
    new-instance v2, Ljava/util/zip/CRC32;

    invoke-direct {v2}, Ljava/util/zip/CRC32;-><init>()V

    move-object v10, v2

    goto :goto_11

    :cond_10
    move-object v10, v1

    :goto_11
    if-eqz p3, :cond_18

    .line 399
    new-instance v1, Ljava/util/zip/CRC32;

    invoke-direct {v1}, Ljava/util/zip/CRC32;-><init>()V

    :cond_18
    move-object v11, v1

    .line 400
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->getCopyBuffer()[B

    move-result-object v12

    .line 404
    iget-wide v2, v9, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J

    const/4 v5, 0x0

    const/16 v6, 0x14

    move-object/from16 v1, p0

    move-object v4, v12

    move-object/from16 v7, p4

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    const/4 v13, 0x0

    .line 405
    aget-byte v1, v12, v13

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, v1, 0x4

    const/4 v3, 0x7

    and-int/2addr v2, v3

    and-int/lit8 v4, v1, 0xf

    int-to-long v4, v4

    const/4 v6, 0x4

    const/4 v15, 0x1

    move-wide/from16 v33, v4

    move v4, v6

    move-wide/from16 v6, v33

    :goto_3d
    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_2ee

    const/4 v1, 0x6

    if-ne v2, v1, :cond_5c

    :goto_44
    add-int/lit8 v1, v15, 0x1

    .line 418
    aget-byte v2, v12, v15

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_5a

    if-eqz p3, :cond_56

    .line 422
    invoke-virtual {v10, v12, v13, v1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 423
    invoke-virtual {v11, v12, v13, v1}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_56
    move v15, v1

    move-wide/from16 v17, v6

    goto :goto_91

    :cond_5a
    move v15, v1

    goto :goto_44

    :cond_5c
    if-ne v2, v3, :cond_87

    if-eqz p3, :cond_66

    .line 428
    invoke-virtual {v10, v12, v13, v15}, Ljava/util/zip/CRC32;->update([BII)V

    .line 429
    invoke-virtual {v11, v12, v13, v15}, Ljava/util/zip/CRC32;->update([BII)V

    .line 432
    :cond_66
    iget-wide v1, v9, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J

    int-to-long v3, v15

    add-long v2, v1, v3

    const/4 v5, 0x0

    const/16 v16, 0x14

    move-object/from16 v1, p0

    move-object v4, v12

    move-wide/from16 v17, v6

    move/from16 v6, v16

    move-object/from16 v7, p4

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    if-eqz p3, :cond_84

    const/16 v1, 0x14

    .line 435
    invoke-virtual {v10, v12, v13, v1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 436
    invoke-virtual {v11, v12, v13, v1}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_84
    add-int/lit8 v15, v15, 0x14

    goto :goto_91

    :cond_87
    move-wide/from16 v17, v6

    if-eqz p3, :cond_91

    .line 441
    invoke-virtual {v10, v12, v13, v15}, Ljava/util/zip/CRC32;->update([BII)V

    .line 442
    invoke-virtual {v11, v12, v13, v15}, Ljava/util/zip/CRC32;->update([BII)V

    .line 445
    :cond_91
    :goto_91
    iget-wide v1, v9, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J

    int-to-long v3, v15

    add-long v5, v1, v3

    .line 446
    iget-wide v3, v9, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->length:J

    const/4 v15, 0x2

    move-object/from16 v1, p4

    move-object/from16 v2, p0

    move-wide/from16 v25, v3

    move-wide v3, v5

    move-wide v13, v5

    move-wide/from16 v5, v25

    .line 454
    :try_start_a3
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->quickCopy(Lorg/eclipse/jgit/internal/storage/file/Pack;JJ)Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;

    move-result-object v7
    :try_end_a7
    .catch Ljava/util/zip/DataFormatException; {:try_start_a3 .. :try_end_a7} :catch_2bd
    .catch Ljava/io/IOException; {:try_start_a3 .. :try_end_a7} :catch_2b5

    const-wide/16 v27, 0x0

    if-eqz p3, :cond_140

    .line 456
    :try_start_ab
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->hasCRC32Support()Z

    move-result v1

    if-eqz v1, :cond_140

    .line 460
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v1

    invoke-virtual {v1, v9}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findCRC32(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v19
    :try_end_bd
    .catch Ljava/util/zip/DataFormatException; {:try_start_ab .. :try_end_bd} :catch_13b
    .catch Ljava/io/IOException; {:try_start_ab .. :try_end_bd} :catch_136

    if-eqz v7, :cond_c6

    move-wide/from16 v5, v25

    long-to-int v1, v5

    .line 462
    :try_start_c2
    invoke-virtual {v7, v10, v13, v14, v1}, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->crc32(Ljava/util/zip/CRC32;JI)V

    goto :goto_cf

    :cond_c6
    move-wide/from16 v5, v25

    move-wide v2, v5

    move-wide/from16 v21, v13

    :goto_cb
    cmp-long v1, v2, v27

    if-gtz v1, :cond_108

    .line 474
    :goto_cf
    invoke-virtual {v10}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    cmp-long v1, v1, v19

    if-nez v1, :cond_e1

    move-wide/from16 v29, v5

    move-object v15, v7

    move-object v8, v9

    move-object/from16 v21, v11

    move-wide/from16 v31, v13

    goto/16 :goto_210

    .line 475
    :cond_e1
    iget-wide v0, v9, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J

    invoke-direct {v8, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->setCorrupt(J)V

    .line 476
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 477
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    new-array v2, v15, [Ljava/lang/Object;

    .line 478
    iget-wide v3, v9, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    .line 476
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_108
    .catch Ljava/util/zip/DataFormatException; {:try_start_c2 .. :try_end_108} :catch_2bd
    .catch Ljava/io/IOException; {:try_start_c2 .. :try_end_108} :catch_2b5

    .line 467
    :cond_108
    :try_start_108
    array-length v1, v12

    move-wide/from16 v25, v5

    int-to-long v4, v1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v6, v4

    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v23, v2

    move-wide/from16 v2, v21

    move-object v4, v12

    move-wide/from16 v8, v25

    move/from16 v25, v6

    move-object v15, v7

    move-object/from16 v7, p4

    .line 468
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    move/from16 v1, v25

    const/4 v2, 0x0

    .line 469
    invoke-virtual {v10, v12, v2, v1}, Ljava/util/zip/CRC32;->update([BII)V

    int-to-long v1, v1

    add-long v21, v21, v1

    sub-long v2, v23, v1

    move-wide v5, v8

    move-object v7, v15

    const/4 v15, 0x2

    move-object/from16 v8, p0

    move-object/from16 v9, p2

    goto :goto_cb

    :catch_136
    move-exception v0

    :goto_137
    move-object/from16 v8, p2

    goto/16 :goto_2b7

    :catch_13b
    move-exception v0

    :goto_13c
    move-object/from16 v8, p2

    goto/16 :goto_2bf

    :cond_140
    move-object v15, v7

    move-wide/from16 v8, v25

    if-eqz p3, :cond_206

    .line 485
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inflater()Ljava/util/zip/Inflater;

    move-result-object v7

    const/16 v6, 0x400

    new-array v5, v6, [B

    if-eqz v15, :cond_15e

    long-to-int v1, v8

    move-object/from16 v19, v15

    move-object/from16 v20, v7

    move-object/from16 v21, v5

    move-wide/from16 v22, v13

    move/from16 v24, v1

    .line 488
    invoke-virtual/range {v19 .. v24}, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->check(Ljava/util/zip/Inflater;[BJI)V
    :try_end_15d
    .catch Ljava/util/zip/DataFormatException; {:try_start_108 .. :try_end_15d} :catch_13b
    .catch Ljava/io/IOException; {:try_start_108 .. :try_end_15d} :catch_136

    goto :goto_165

    :cond_15e
    move-wide v2, v8

    move-wide/from16 v19, v13

    :goto_161
    cmp-long v1, v2, v27

    if-gtz v1, :cond_1b8

    .line 504
    :goto_165
    :try_start_165
    invoke-virtual {v7}, Ljava/util/zip/Inflater;->finished()Z

    move-result v1
    :try_end_169
    .catch Ljava/util/zip/DataFormatException; {:try_start_165 .. :try_end_169} :catch_1b4
    .catch Ljava/io/IOException; {:try_start_165 .. :try_end_169} :catch_1b0

    if-eqz v1, :cond_181

    :try_start_16b
    invoke-virtual {v7}, Ljava/util/zip/Inflater;->getBytesRead()J

    move-result-wide v1

    cmp-long v1, v1, v8

    if-nez v1, :cond_181

    .line 511
    invoke-virtual {v10}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v19
    :try_end_177
    .catch Ljava/util/zip/DataFormatException; {:try_start_16b .. :try_end_177} :catch_13b
    .catch Ljava/io/IOException; {:try_start_16b .. :try_end_177} :catch_136

    move-wide/from16 v29, v8

    move-object/from16 v21, v11

    move-wide/from16 v31, v13

    move-object/from16 v8, p2

    goto/16 :goto_210

    :cond_181
    move-object/from16 v8, p2

    .line 505
    :try_start_183
    iget-wide v0, v8, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J
    :try_end_185
    .catch Ljava/util/zip/DataFormatException; {:try_start_183 .. :try_end_185} :catch_1ab
    .catch Ljava/io/IOException; {:try_start_183 .. :try_end_185} :catch_1a6

    move-object/from16 v9, p0

    :try_start_187
    invoke-direct {v9, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->setCorrupt(J)V

    .line 506
    new-instance v0, Ljava/io/EOFException;

    .line 507
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->shortCompressedStreamAt:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    .line 508
    iget-wide v4, v8, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v3, v4

    .line 506
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_1a6
    move-exception v0

    move-object/from16 v9, p0

    goto/16 :goto_2b7

    :catch_1ab
    move-exception v0

    move-object/from16 v9, p0

    goto/16 :goto_2bf

    :catch_1b0
    move-exception v0

    move-object/from16 v9, p0

    goto :goto_137

    :catch_1b4
    move-exception v0

    move-object/from16 v9, p0

    goto :goto_13c

    :cond_1b8
    move-wide/from16 v29, v8

    move-object/from16 v9, p0

    move-object/from16 v8, p2

    .line 494
    array-length v1, v12

    move-object/from16 v22, v7

    int-to-long v6, v1

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v7, v6

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v23, v2

    move-wide/from16 v2, v19

    move-object v4, v12

    move-object v9, v5

    move v5, v6

    move v6, v7

    move-object/from16 v21, v11

    move-wide/from16 v31, v13

    move-object/from16 v11, v22

    move v13, v7

    move-object/from16 v7, p4

    .line 495
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    const/4 v1, 0x0

    .line 496
    invoke-virtual {v10, v12, v1, v13}, Ljava/util/zip/CRC32;->update([BII)V

    .line 497
    invoke-virtual {v11, v12, v1, v13}, Ljava/util/zip/Inflater;->setInput([BII)V

    :goto_1e5
    const/16 v2, 0x400

    .line 498
    invoke-virtual {v11, v9, v1, v2}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v3
    :try_end_1eb
    .catch Ljava/util/zip/DataFormatException; {:try_start_187 .. :try_end_1eb} :catch_203
    .catch Ljava/io/IOException; {:try_start_187 .. :try_end_1eb} :catch_200

    if-gtz v3, :cond_1fe

    int-to-long v3, v13

    add-long v19, v19, v3

    sub-long v3, v23, v3

    move v6, v2

    move-wide v2, v3

    move-object v5, v9

    move-object v7, v11

    move-object/from16 v11, v21

    move-wide/from16 v8, v29

    move-wide/from16 v13, v31

    goto/16 :goto_161

    :cond_1fe
    const/4 v1, 0x0

    goto :goto_1e5

    :catch_200
    move-exception v0

    goto/16 :goto_2b7

    :catch_203
    move-exception v0

    goto/16 :goto_2bf

    :cond_206
    move-wide/from16 v29, v8

    move-object/from16 v21, v11

    move-wide/from16 v31, v13

    move-object/from16 v8, p2

    const-wide/16 v19, -0x1

    :goto_210
    if-eqz v15, :cond_221

    move-wide/from16 v13, v17

    .line 536
    invoke-virtual {v0, v8, v13, v14}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeHeader(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;J)V

    move-wide/from16 v9, v29

    long-to-int v1, v9

    move-wide/from16 v2, v31

    .line 537
    invoke-virtual {v15, v0, v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->write(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;JI)V

    goto/16 :goto_291

    :cond_221
    move-wide/from16 v13, v17

    move-wide/from16 v9, v29

    move-wide/from16 v2, v31

    .line 539
    array-length v1, v12

    int-to-long v4, v1

    cmp-long v1, v9, v4

    if-gtz v1, :cond_25b

    if-nez p3, :cond_252

    move-wide/from16 v17, v2

    move-wide v6, v9

    :goto_232
    cmp-long v1, v6, v27

    if-gtz v1, :cond_237

    goto :goto_252

    .line 547
    :cond_237
    array-length v1, v12

    int-to-long v1, v1

    invoke-static {v6, v7, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v11, v1

    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v2, v17

    move-object v4, v12

    move-wide/from16 v19, v6

    move v6, v11

    move-object/from16 v7, p4

    .line 548
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    int-to-long v1, v11

    add-long v17, v17, v1

    sub-long v6, v19, v1

    goto :goto_232

    .line 553
    :cond_252
    :goto_252
    invoke-virtual {v0, v8, v13, v14}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeHeader(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;J)V

    long-to-int v1, v9

    const/4 v2, 0x0

    .line 554
    invoke-virtual {v0, v12, v2, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    goto :goto_291

    .line 560
    :cond_25b
    invoke-virtual {v0, v8, v13, v14}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeHeader(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;J)V

    move-wide v13, v2

    :goto_25f
    cmp-long v1, v9, v27

    if-gtz v1, :cond_292

    if-eqz p3, :cond_291

    .line 576
    invoke-virtual/range {v21 .. v21}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    cmp-long v0, v0, v19

    if-nez v0, :cond_26e

    goto :goto_291

    .line 577
    :cond_26e
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 578
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 579
    iget-wide v3, v8, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    .line 577
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_291
    :goto_291
    return-void

    .line 564
    :cond_292
    array-length v1, v12

    int-to-long v1, v1

    invoke-static {v9, v10, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v11, v1

    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-wide v2, v13

    move-object v4, v12

    move v6, v11

    move-object/from16 v7, p4

    .line 565
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    move-object/from16 v1, v21

    const/4 v2, 0x0

    if-eqz p3, :cond_2ac

    .line 568
    invoke-virtual {v1, v12, v2, v11}, Ljava/util/zip/CRC32;->update([BII)V

    .line 570
    :cond_2ac
    invoke-virtual {v0, v12, v2, v11}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    int-to-long v2, v11

    add-long/2addr v13, v2

    sub-long/2addr v9, v2

    move-object/from16 v21, v1

    goto :goto_25f

    :catch_2b5
    move-exception v0

    move-object v8, v9

    .line 528
    :goto_2b7
    new-instance v1, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;

    invoke-direct {v1, v8, v0}, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;-><init>(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Ljava/lang/Throwable;)V

    throw v1

    :catch_2bd
    move-exception v0

    move-object v8, v9

    .line 516
    :goto_2bf
    iget-wide v1, v8, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J

    move-object/from16 v5, p0

    invoke-direct {v5, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->setCorrupt(J)V

    .line 518
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 520
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 521
    iget-wide v6, v8, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v3, v6

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v4

    const/4 v7, 0x1

    aput-object v4, v3, v7

    .line 519
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 518
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 524
    new-instance v0, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;

    invoke-direct {v0, v8, v1}, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;-><init>(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Ljava/lang/Throwable;)V

    throw v0

    :cond_2ee
    move-object v5, v8

    move-object v8, v9

    move-object v1, v11

    move-wide/from16 v33, v6

    move v6, v13

    move-wide/from16 v13, v33

    const/4 v7, 0x1

    add-int/lit8 v9, v15, 0x1

    .line 411
    aget-byte v11, v12, v15

    and-int/lit16 v11, v11, 0xff

    and-int/lit8 v15, v11, 0x7f

    int-to-long v6, v15

    shl-long/2addr v6, v4

    add-long/2addr v6, v13

    add-int/2addr v4, v3

    move v15, v9

    const/4 v13, 0x0

    move-object v9, v8

    move-object v8, v5

    move/from16 v33, v11

    move-object v11, v1

    move/from16 v1, v33

    goto/16 :goto_3d
.end method

.method private final decompress(JILorg/eclipse/jgit/internal/storage/file/WindowCursor;)[B
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 358
    :try_start_0
    new-array v6, p3, [B
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_2} :catch_28

    const/4 v5, 0x0

    move-object v0, p4

    move-object v1, p0

    move-wide v2, p1

    move-object v4, v6

    .line 370
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inflate(Lorg/eclipse/jgit/internal/storage/file/Pack;J[BZ)I

    move-result p4

    if-ne p4, p3, :cond_e

    return-object v6

    .line 371
    :cond_e
    new-instance p3, Ljava/io/EOFException;

    .line 372
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->shortCompressedStreamAt:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 373
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v0, v1

    .line 371
    invoke-static {p4, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p3

    :catch_28
    const/4 p1, 0x0

    return-object p1
.end method

.method private doClose()V
    .registers 3

    .line 687
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 688
    :try_start_3
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_f

    if-eqz v1, :cond_d

    .line 690
    :try_start_7
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_a} :catch_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_f

    :catch_a
    const/4 v1, 0x0

    .line 696
    :try_start_b
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;

    .line 687
    :cond_d
    monitor-exit v0

    return-void

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_f

    throw v1
.end method

.method private doOpen()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 642
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalid:Z

    const/4 v1, 0x1

    if-nez v0, :cond_4f

    const/4 v0, 0x0

    .line 647
    :try_start_6
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->readLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_9
    .catch Ljava/io/InterruptedIOException; {:try_start_6 .. :try_end_9} :catch_4a
    .catch Ljava/io/FileNotFoundException; {:try_start_6 .. :try_end_9} :catch_3e
    .catch Ljava/io/EOFException; {:try_start_6 .. :try_end_9} :catch_39
    .catch Ljava/nio/file/AccessDeniedException; {:try_start_6 .. :try_end_9} :catch_37
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_6 .. :try_end_9} :catch_35
    .catch Lorg/eclipse/jgit/errors/CorruptObjectException; {:try_start_6 .. :try_end_9} :catch_33
    .catch Lorg/eclipse/jgit/errors/NoPackSignatureException; {:try_start_6 .. :try_end_9} :catch_31
    .catch Lorg/eclipse/jgit/errors/PackMismatchException; {:try_start_6 .. :try_end_9} :catch_2f
    .catch Lorg/eclipse/jgit/errors/UnpackException; {:try_start_6 .. :try_end_9} :catch_2d
    .catch Lorg/eclipse/jgit/errors/UnsupportedPackIndexVersionException; {:try_start_6 .. :try_end_9} :catch_2b
    .catch Lorg/eclipse/jgit/errors/UnsupportedPackVersionException; {:try_start_6 .. :try_end_9} :catch_29
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_9} :catch_24
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_9} :catch_22

    .line 648
    :try_start_9
    new-instance v3, Ljava/io/RandomAccessFile;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    const-string v5, "r"

    invoke-direct {v3, v4, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;

    .line 649
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    iput-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->length:J

    .line 650
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->onOpenPack()V

    .line 647
    monitor-exit v2

    return-void

    :catchall_1f
    move-exception v3

    monitor-exit v2
    :try_end_21
    .catchall {:try_start_9 .. :try_end_21} :catchall_1f

    :try_start_21
    throw v3
    :try_end_22
    .catch Ljava/io/InterruptedIOException; {:try_start_21 .. :try_end_22} :catch_4a
    .catch Ljava/io/FileNotFoundException; {:try_start_21 .. :try_end_22} :catch_3e
    .catch Ljava/io/EOFException; {:try_start_21 .. :try_end_22} :catch_39
    .catch Ljava/nio/file/AccessDeniedException; {:try_start_21 .. :try_end_22} :catch_37
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_21 .. :try_end_22} :catch_35
    .catch Lorg/eclipse/jgit/errors/CorruptObjectException; {:try_start_21 .. :try_end_22} :catch_33
    .catch Lorg/eclipse/jgit/errors/NoPackSignatureException; {:try_start_21 .. :try_end_22} :catch_31
    .catch Lorg/eclipse/jgit/errors/PackMismatchException; {:try_start_21 .. :try_end_22} :catch_2f
    .catch Lorg/eclipse/jgit/errors/UnpackException; {:try_start_21 .. :try_end_22} :catch_2d
    .catch Lorg/eclipse/jgit/errors/UnsupportedPackIndexVersionException; {:try_start_21 .. :try_end_22} :catch_2b
    .catch Lorg/eclipse/jgit/errors/UnsupportedPackVersionException; {:try_start_21 .. :try_end_22} :catch_29
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_22} :catch_24
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_22} :catch_22

    :catch_22
    move-exception v1

    goto :goto_25

    :catch_24
    move-exception v1

    .line 673
    :goto_25
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->openFail(ZLjava/lang/Exception;)V

    .line 674
    throw v1

    :catch_29
    move-exception v0

    goto :goto_3a

    :catch_2b
    move-exception v0

    goto :goto_3a

    :catch_2d
    move-exception v0

    goto :goto_3a

    :catch_2f
    move-exception v0

    goto :goto_3a

    :catch_31
    move-exception v0

    goto :goto_3a

    :catch_33
    move-exception v0

    goto :goto_3a

    :catch_35
    move-exception v0

    goto :goto_3a

    :catch_37
    move-exception v0

    goto :goto_3a

    :catch_39
    move-exception v0

    .line 668
    :goto_3a
    invoke-direct {p0, v1, v0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->openFail(ZLjava/lang/Exception;)V

    .line 669
    throw v0

    :catch_3e
    move-exception v0

    .line 660
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->exists()Z

    move-result v2

    xor-int/2addr v1, v2

    invoke-direct {p0, v1, v0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->openFail(ZLjava/lang/Exception;)V

    .line 661
    throw v0

    :catch_4a
    move-exception v1

    .line 654
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->openFail(ZLjava/lang/Exception;)V

    .line 655
    throw v1

    .line 643
    :cond_4f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalidatingCause:Ljava/lang/Exception;

    invoke-direct {p0, v1, v0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->openFail(ZLjava/lang/Exception;)V

    .line 644
    new-instance v0, Lorg/eclipse/jgit/errors/PackInvalidException;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalidatingCause:Ljava/lang/Exception;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/PackInvalidException;-><init>(Ljava/io/File;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private declared-synchronized endCopyAsIs()V
    .registers 2

    monitor-enter p0

    .line 621
    :try_start_1
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeCopyRawData:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeCopyRawData:I

    if-nez v0, :cond_10

    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeWindows:I

    if-nez v0, :cond_10

    .line 622
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->doClose()V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 623
    :cond_10
    monitor-exit p0

    return-void

    :catchall_12
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private findDeltaBase(Lorg/eclipse/jgit/lib/ObjectId;)J
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    .line 923
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_f

    return-wide v0

    .line 925
    :cond_f
    new-instance v0, Lorg/eclipse/jgit/errors/MissingObjectException;

    .line 926
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->missingDeltaBase:Ljava/lang/String;

    .line 925
    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0
.end method

.method private findEndOffset(J)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 1120
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->length:J

    const-wide/16 v2, 0x14

    sub-long/2addr v0, v2

    .line 1121
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getReverseIdx()Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    move-result-object v2

    invoke-virtual {v2, p1, p2, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->findNextOffset(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method private declared-synchronized getReverseIdx()Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 1152
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->reverseIdx:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    if-nez v0, :cond_10

    .line 1153
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->reverseIdx:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    .line 1154
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->reverseIdx:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    monitor-exit p0

    return-object v0

    :catchall_14
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->loadedIdx:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    if-nez v0, :cond_ba

    .line 151
    monitor-enter p0

    .line 152
    :try_start_5
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->loadedIdx:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    if-nez v0, :cond_b5

    .line 154
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalid:Z
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_b7

    if-nez v0, :cond_ab

    const/4 v0, 0x1

    .line 159
    :try_start_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 160
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v3

    .line 161
    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->open(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v4

    .line 162
    sget-object v5, Lorg/eclipse/jgit/internal/storage/file/Pack;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v5}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v6

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x3

    if-eqz v6, :cond_53

    const-string v6, "Opening pack index %s, size %.3f MB took %d ms"

    new-array v10, v9, [Ljava/lang/Object;

    .line 165
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v8

    .line 166
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->length()J

    move-result-wide v11

    long-to-float v3, v11

    const/high16 v11, 0x49800000    # 1048576.0f

    div-float/2addr v3, v11

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v10, v0

    .line 168
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v1

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v10, v7

    .line 163
    invoke-static {v6, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 172
    :cond_53
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packChecksum:[B

    if-nez v1, :cond_65

    .line 173
    iget-object v1, v4, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->packChecksum:[B

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packChecksum:[B

    .line 174
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fileSnapshot:Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;

    .line 175
    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 174
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->setChecksum(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_6d

    .line 177
    :cond_65
    iget-object v2, v4, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->packChecksum:[B

    .line 176
    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_71

    .line 186
    :goto_6d
    iput-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->loadedIdx:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-object v0, v4

    goto :goto_b5

    .line 178
    :cond_71
    new-instance v1, Lorg/eclipse/jgit/errors/PackMismatchException;

    .line 179
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->packChecksumMismatch:Ljava/lang/String;

    new-array v3, v9, [Ljava/lang/Object;

    .line 180
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPath()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v8

    .line 181
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packChecksum:[B

    invoke-static {v5}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 182
    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v0

    .line 183
    iget-object v4, v4, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->packChecksum:[B

    invoke-static {v4}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 184
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    .line 179
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 178
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/errors/PackMismatchException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_a3
    .catch Ljava/io/InterruptedIOException; {:try_start_e .. :try_end_a3} :catch_a9
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_a3} :catch_a3
    .catchall {:try_start_e .. :try_end_a3} :catchall_b7

    :catch_a3
    move-exception v1

    .line 192
    :try_start_a4
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalid:Z

    .line 193
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalidatingCause:Ljava/lang/Exception;

    .line 194
    throw v1

    :catch_a9
    move-exception v0

    .line 190
    throw v0

    .line 155
    :cond_ab
    new-instance v0, Lorg/eclipse/jgit/errors/PackInvalidException;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    .line 156
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalidatingCause:Ljava/lang/Exception;

    .line 155
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/PackInvalidException;-><init>(Ljava/io/File;Ljava/lang/Throwable;)V

    throw v0

    .line 151
    :cond_b5
    :goto_b5
    monitor-exit p0

    goto :goto_ba

    :catchall_b7
    move-exception v0

    monitor-exit p0
    :try_end_b9
    .catchall {:try_start_a4 .. :try_end_b9} :catchall_b7

    throw v0

    :cond_ba
    :goto_ba
    return-object v0
.end method

.method private isCorrupt(J)Z
    .registers 4

    .line 1158
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->corruptObjects:Lorg/eclipse/jgit/util/LongList;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    .line 1161
    :cond_6
    monitor-enter v0

    .line 1162
    :try_start_7
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/util/LongList;->contains(J)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_d
    move-exception p1

    .line 1161
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_d

    throw p1
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/internal/storage/file/Pack;Lorg/eclipse/jgit/internal/storage/file/Pack;)I
    .registers 2

    .line 77
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/Pack;->packLastModified:Ljava/time/Instant;

    .line 78
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packLastModified:Ljava/time/Instant;

    invoke-virtual {p1, p0}, Ljava/time/Instant;->compareTo(Ljava/time/Instant;)I

    move-result p0

    return p0
.end method

.method private onOpenPack()V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 745
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    const/16 v1, 0x14

    new-array v2, v1, [B

    .line 748
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;

    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 749
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;

    const/16 v4, 0xc

    const/4 v5, 0x0

    invoke-virtual {v3, v2, v5, v4}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 750
    sget-object v3, Lorg/eclipse/jgit/lib/Constants;->PACK_SIGNATURE:[B

    invoke-static {v2, v5, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_b6

    .line 753
    invoke-static {v2, v4}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v3

    const/16 v6, 0x8

    .line 754
    invoke-static {v2, v6}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v6

    const-wide/16 v8, 0x2

    cmp-long v8, v3, v8

    if-eqz v8, :cond_3d

    const-wide/16 v8, 0x3

    cmp-long v8, v3, v8

    if-nez v8, :cond_37

    goto :goto_3d

    .line 756
    :cond_37
    new-instance v0, Lorg/eclipse/jgit/errors/UnsupportedPackVersionException;

    invoke-direct {v0, v3, v4}, Lorg/eclipse/jgit/errors/UnsupportedPackVersionException;-><init>(J)V

    throw v0

    .line 759
    :cond_3d
    :goto_3d
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v3

    cmp-long v3, v6, v3

    const/4 v4, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x3

    if-nez v3, :cond_8e

    .line 766
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;

    iget-wide v6, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->length:J

    const-wide/16 v10, 0x14

    sub-long/2addr v6, v10

    invoke-virtual {v3, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 767
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;

    invoke-virtual {v3, v2, v5, v1}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 768
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packChecksum:[B

    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_60

    return-void

    .line 769
    :cond_60
    new-instance v1, Lorg/eclipse/jgit/errors/PackMismatchException;

    .line 770
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->packChecksumMismatch:Ljava/lang/String;

    new-array v6, v9, [Ljava/lang/Object;

    .line 771
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v7

    aput-object v7, v6, v5

    .line 772
    invoke-static {v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v6, v8

    .line 773
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->packChecksum:[B

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v4

    .line 769
    invoke-static {v3, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/errors/PackMismatchException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 760
    :cond_8e
    new-instance v1, Lorg/eclipse/jgit/errors/PackMismatchException;

    .line 761
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->packObjectCountMismatch:Ljava/lang/String;

    new-array v3, v9, [Ljava/lang/Object;

    .line 762
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v3, v5

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v3, v8

    .line 763
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v0

    aput-object v0, v3, v4

    .line 760
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/errors/PackMismatchException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 751
    :cond_b6
    new-instance v0, Lorg/eclipse/jgit/errors/NoPackSignatureException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->notAPACKFile:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/NoPackSignatureException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private openFail(ZLjava/lang/Exception;)V
    .registers 4

    const/4 v0, 0x0

    .line 679
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeWindows:I

    .line 680
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeCopyRawData:I

    .line 681
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalid:Z

    .line 682
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalidatingCause:Ljava/lang/Exception;

    .line 683
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->doClose()V

    return-void
.end method

.method private readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p6

    move-object v1, p0

    move-wide v2, p1

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 604
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->copy(Lorg/eclipse/jgit/internal/storage/file/Pack;J[BII)I

    move-result p1

    if-ne p1, p5, :cond_d

    return-void

    .line 605
    :cond_d
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method private setCorrupt(J)V
    .registers 5

    .line 1167
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->corruptObjects:Lorg/eclipse/jgit/util/LongList;

    if-nez v0, :cond_17

    .line 1169
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->readLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1170
    :try_start_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->corruptObjects:Lorg/eclipse/jgit/util/LongList;

    if-nez v0, :cond_12

    .line 1172
    new-instance v0, Lorg/eclipse/jgit/util/LongList;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/LongList;-><init>()V

    .line 1173
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->corruptObjects:Lorg/eclipse/jgit/util/LongList;

    .line 1169
    :cond_12
    monitor-exit v1

    goto :goto_17

    :catchall_14
    move-exception p1

    monitor-exit v1
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw p1

    .line 1177
    :cond_17
    :goto_17
    monitor-enter v0

    .line 1178
    :try_start_18
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/util/LongList;->add(J)V

    .line 1177
    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p1

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_1d

    throw p1
.end method


# virtual methods
.method declared-synchronized beginWindowCache()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 626
    :try_start_1
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeWindows:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeWindows:I

    if-ne v0, v1, :cond_12

    .line 627
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeCopyRawData:I

    if-nez v0, :cond_10

    .line 628
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->doOpen()V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_15

    .line 629
    :cond_10
    monitor-exit p0

    return v1

    .line 631
    :cond_12
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :catchall_15
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public close()V
    .registers 2

    .line 286
    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->purge(Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    .line 287
    monitor-enter p0

    const/4 v0, 0x0

    .line 288
    :try_start_5
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->loadedIdx:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    .line 289
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->reverseIdx:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    .line 287
    monitor-exit p0

    return-void

    :catchall_b
    move-exception v0

    monitor-exit p0
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_b

    throw v0
.end method

.method final copyAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;ZLorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;
        }
    .end annotation

    .line 387
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->beginCopyAsIs(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    .line 389
    :try_start_3
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/file/Pack;->copyAsIs2(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;ZLorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_a

    .line 391
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->endCopyAsIs()V

    return-void

    :catchall_a
    move-exception p1

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->endCopyAsIs()V

    .line 392
    throw p1
.end method

.method copyPackAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 380
    invoke-virtual {p2, p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->pin(Lorg/eclipse/jgit/internal/storage/file/Pack;J)V

    .line 381
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->length:J

    invoke-virtual {p2, p0, v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->copyPackAsIs(Lorg/eclipse/jgit/internal/storage/file/Pack;JLorg/eclipse/jgit/internal/storage/pack/PackOutputStream;)V

    return-void
.end method

.method declared-synchronized endWindowCache()Z
    .registers 3

    monitor-enter p0

    .line 635
    :try_start_1
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeWindows:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeWindows:I

    if-nez v0, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    if-eqz v1, :cond_14

    .line 636
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->activeCopyRawData:I

    if-nez v0, :cond_14

    .line 637
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->doClose()V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 638
    :cond_14
    monitor-exit p0

    return v1

    :catchall_16
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method findObjectForOffset(J)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getReverseIdx()Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->findObject(J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method get(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 273
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p2, v2, v0

    if-gez p2, :cond_19

    .line 274
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->isCorrupt(J)Z

    move-result p2

    if-nez p2, :cond_19

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->load(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;J)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    return-object p1
.end method

.method declared-synchronized getBitmapIndex()Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 1125
    :try_start_1
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalid:Z

    const/4 v1, 0x0

    if-nez v0, :cond_33

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->bitmapIdxFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    if-nez v0, :cond_b

    goto :goto_33

    .line 1128
    :cond_b
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->bitmapIdx:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_35

    if-nez v2, :cond_2f

    .line 1131
    :try_start_f
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v2

    .line 1132
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getReverseIdx()Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    move-result-object v3

    .line 1131
    invoke-static {v0, v2, v3}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->open(Ljava/io/File;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    move-result-object v0
    :try_end_1b
    .catch Ljava/io/FileNotFoundException; {:try_start_f .. :try_end_1b} :catch_2b
    .catchall {:try_start_f .. :try_end_1b} :catchall_35

    .line 1142
    :try_start_1b
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packChecksum:[B

    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->packChecksum:[B

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 1143
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->bitmapIdx:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    goto :goto_2f

    .line 1145
    :cond_28
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->bitmapIdxFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    goto :goto_2f

    .line 1137
    :catch_2b
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->bitmapIdxFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;
    :try_end_2d
    .catchall {:try_start_1b .. :try_end_2d} :catchall_35

    .line 1138
    monitor-exit p0

    return-object v1

    .line 1148
    :cond_2f
    :goto_2f
    :try_start_2f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->bitmapIdx:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;
    :try_end_31
    .catchall {:try_start_2f .. :try_end_31} :catchall_35

    monitor-exit p0

    return-object v0

    .line 1126
    :cond_33
    :goto_33
    monitor-exit p0

    return-object v1

    :catchall_35
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method getDeltaHeader(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;J)[B
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    const/16 v0, 0x12

    new-array v0, v0, [B

    const/4 v6, 0x1

    move-object v1, p1

    move-object v2, p0

    move-wide v3, p2

    move-object v5, v0

    .line 963
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inflate(Lorg/eclipse/jgit/internal/storage/file/Pack;J[BZ)I

    return-object v0
.end method

.method getFileSnapshot()Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;
    .registers 2

    .line 347
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fileSnapshot:Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;

    return-object v0
.end method

.method public getIndex()Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    return-object v0
.end method

.method getObjectCount()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 323
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v0

    return-wide v0
.end method

.method getObjectSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;J)J
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    .line 1022
    iget-object v8, v0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->tempId:[B

    const/4 v5, 0x0

    const/16 v6, 0x14

    move-object/from16 v1, p0

    move-wide/from16 v2, p2

    move-object v4, v8

    move-object/from16 v7, p1

    .line 1023
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    const/4 v1, 0x0

    .line 1024
    aget-byte v2, v8, v1

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, v2, 0x4

    const/4 v4, 0x7

    and-int/2addr v3, v4

    and-int/lit8 v5, v2, 0xf

    int-to-long v5, v5

    const/4 v7, 0x4

    const/4 v9, 0x1

    move v11, v7

    move v10, v9

    :goto_21
    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_9a

    if-eq v3, v9, :cond_97

    const/4 v2, 0x2

    if-eq v3, v2, :cond_97

    const/4 v11, 0x3

    if-eq v3, v11, :cond_97

    if-eq v3, v7, :cond_97

    const/4 v5, 0x6

    if-eq v3, v5, :cond_55

    if-ne v3, v4, :cond_3d

    int-to-long v3, v10

    add-long v3, p2, v3

    const-wide/16 v5, 0x14

    add-long/2addr v3, v5

    :goto_3a
    move-object/from16 v12, p0

    goto :goto_63

    .line 1055
    :cond_3d
    new-instance v0, Ljava/io/IOException;

    .line 1056
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v4, v9, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v1

    .line 1055
    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_55
    add-int/lit8 v3, v10, 0x1

    .line 1044
    aget-byte v4, v8, v10

    and-int/lit16 v4, v4, 0xff

    :goto_5b
    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_8b

    int-to-long v3, v3

    add-long v3, p2, v3

    goto :goto_3a

    .line 1060
    :goto_63
    :try_start_63
    invoke-virtual {v12, v0, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getDeltaHeader(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;J)[B

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;->getResultSize([B)J

    move-result-wide v0
    :try_end_6b
    .catch Ljava/util/zip/DataFormatException; {:try_start_63 .. :try_end_6b} :catch_6c

    return-wide v0

    :catch_6c
    move-exception v0

    .line 1062
    new-instance v3, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 1063
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static/range {p2 .. p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v2, v1

    .line 1064
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v1

    aput-object v1, v2, v9

    .line 1062
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :cond_8b
    move-object/from16 v12, p0

    add-int/lit8 v4, v3, 0x1

    .line 1046
    aget-byte v3, v8, v3

    and-int/lit16 v3, v3, 0xff

    move v15, v4

    move v4, v3

    move v3, v15

    goto :goto_5b

    :cond_97
    move-object/from16 v12, p0

    return-wide v5

    :cond_9a
    move-object/from16 v12, p0

    add-int/lit8 v2, v10, 0x1

    .line 1030
    aget-byte v10, v8, v10

    and-int/lit16 v10, v10, 0xff

    and-int/lit8 v13, v10, 0x7f

    int-to-long v13, v13

    shl-long/2addr v13, v11

    add-long/2addr v5, v13

    add-int/2addr v11, v4

    move v15, v10

    move v10, v2

    move v2, v15

    goto/16 :goto_21
.end method

.method getObjectSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1016
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p2, v2, v0

    if-gez p2, :cond_13

    .line 1017
    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getObjectSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;J)J

    move-result-wide p1

    goto :goto_15

    :cond_13
    const-wide/16 p1, -0x1

    :goto_15
    return-wide p1
.end method

.method getObjectType(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;J)I
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 968
    iget-object v7, p1, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->tempId:[B

    :goto_2
    const/4 v4, 0x0

    const/16 v5, 0x14

    move-object v0, p0

    move-wide v1, p2

    move-object v3, v7

    move-object v6, p1

    .line 970
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    const/4 v0, 0x0

    .line 971
    aget-byte v1, v7, v0

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, v1, 0x4

    const/4 v3, 0x7

    and-int/2addr v2, v3

    const/4 v4, 0x1

    if-eq v2, v4, :cond_8c

    const/4 v5, 0x2

    if-eq v2, v5, :cond_8c

    const/4 v5, 0x3

    if-eq v2, v5, :cond_8c

    const/4 v5, 0x4

    if-eq v2, v5, :cond_8c

    const/4 v5, 0x6

    if-eq v2, v5, :cond_5f

    if-ne v2, v3, :cond_47

    :goto_26
    and-int/lit16 v0, v1, 0x80

    if-nez v0, :cond_3f

    int-to-long v0, v4

    add-long v1, p2, v0

    const/4 v4, 0x0

    const/16 v5, 0x14

    move-object v0, p0

    move-object v3, v7

    move-object v6, p1

    .line 1001
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    .line 1002
    invoke-static {v7}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->findDeltaBase(Lorg/eclipse/jgit/lib/ObjectId;)J

    move-result-wide p2

    goto :goto_2

    :cond_3f
    add-int/lit8 v0, v4, 0x1

    .line 1000
    aget-byte v1, v7, v4

    and-int/lit16 v1, v1, 0xff

    move v4, v0

    goto :goto_26

    .line 1007
    :cond_47
    new-instance p1, Ljava/io/IOException;

    .line 1008
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array p3, v4, [Ljava/lang/Object;

    .line 1009
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p3, v0

    .line 1008
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 1007
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5f
    :goto_5f
    and-int/lit16 v0, v1, 0x80

    if-nez v0, :cond_84

    add-int/lit8 v0, v4, 0x1

    .line 985
    aget-byte v1, v7, v4

    and-int/lit16 v1, v1, 0xff

    and-int/lit8 v2, v1, 0x7f

    int-to-long v4, v2

    :goto_6c
    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_72

    sub-long/2addr p2, v4

    goto :goto_2

    :cond_72
    const-wide/16 v1, 0x1

    add-long/2addr v4, v1

    add-int/lit8 v1, v0, 0x1

    .line 989
    aget-byte v0, v7, v0

    and-int/lit16 v0, v0, 0xff

    shl-long/2addr v4, v3

    and-int/lit8 v2, v0, 0x7f

    int-to-long v8, v2

    add-long/2addr v4, v8

    move v10, v1

    move v1, v0

    move v0, v10

    goto :goto_6c

    :cond_84
    add-int/lit8 v0, v4, 0x1

    .line 984
    aget-byte v1, v7, v4

    and-int/lit16 v1, v1, 0xff

    move v4, v0

    goto :goto_5f

    :cond_8c
    return v2
.end method

.method getPackChecksum()Lorg/eclipse/jgit/lib/AnyObjectId;
    .registers 2

    .line 351
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packChecksum:[B

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;
    .registers 2

    .line 207
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    return-object v0
.end method

.method public getPackName()Ljava/lang/String;
    .registers 2

    .line 226
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hasObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 243
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v2, v0

    if-gez p1, :cond_16

    .line 244
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->isCorrupt(J)Z

    move-result p1

    if-nez p1, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method incrementTransientErrorCount()I
    .registers 2

    .line 594
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->transientErrorCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    return v0
.end method

.method invalid()Z
    .registers 2

    .line 586
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalid:Z

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;",
            ">;"
        }
    .end annotation

    .line 308
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->iterator()Ljava/util/Iterator;

    move-result-object v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v0

    .line 310
    :catch_9
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method load(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;J)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    move-object/from16 v10, p0

    move-object/from16 v0, p1

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x1

    .line 780
    :try_start_7
    iget-object v8, v0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->tempId:[B
    :try_end_9
    .catch Ljava/util/zip/DataFormatException; {:try_start_7 .. :try_end_9} :catch_19f

    move-wide/from16 v22, p2

    const/4 v15, 0x0

    :goto_c
    const/4 v5, 0x0

    const/16 v6, 0x14

    move-object/from16 v1, p0

    move-wide/from16 v2, v22

    move-object v4, v8

    move-object/from16 v7, p1

    .line 787
    :try_start_16
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    .line 788
    aget-byte v1, v8, v12

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, v1, 0x4

    const/4 v3, 0x7

    and-int/2addr v2, v3

    and-int/lit8 v4, v1, 0xf

    int-to-long v4, v4

    const/4 v6, 0x4

    move v7, v6

    move v14, v13

    :goto_27
    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_187

    if-eq v2, v13, :cond_e7

    if-eq v2, v11, :cond_e7

    const/4 v1, 0x3

    if-eq v2, v1, :cond_e7

    if-eq v2, v6, :cond_e7

    const/4 v1, 0x6

    const/16 v24, -0x1

    if-eq v2, v1, :cond_93

    if-ne v2, v3, :cond_7a

    int-to-long v1, v14

    add-long v2, v22, v1

    const/4 v6, 0x0

    const/16 v7, 0x14

    move-object/from16 v1, p0

    move-wide v11, v4

    move-object v4, v8

    move v5, v6

    move v6, v7

    move-object/from16 v7, p1

    .line 846
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    .line 847
    invoke-static {v8}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-direct {v10, v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->findDeltaBase(Lorg/eclipse/jgit/lib/ObjectId;)J

    move-result-wide v1

    .line 848
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;

    long-to-int v4, v11

    add-int/lit8 v19, v14, 0x14

    move-object v14, v3

    move-wide/from16 v16, v22

    move/from16 v18, v4

    move-wide/from16 v20, v1

    invoke-direct/range {v14 .. v21}, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;-><init>(Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;JIIJ)V

    .line 849
    iget v4, v3, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->deltaSize:I

    int-to-long v4, v4

    cmp-long v4, v11, v4

    if-eqz v4, :cond_6b

    goto :goto_b9

    .line 852
    :cond_6b
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->getDeltaBaseCache()Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;

    move-result-object v4

    invoke-virtual {v4, v10, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->get(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;

    move-result-object v4

    if-eqz v4, :cond_d1

    .line 854
    iget v2, v4, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;->type:I

    .line 855
    iget-object v9, v4, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;->data:[B

    goto :goto_cd

    .line 864
    :cond_7a
    new-instance v0, Ljava/io/IOException;

    .line 865
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v3, v13, [Ljava/lang/Object;

    .line 866
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v3, v4

    .line 864
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_93
    move-wide v11, v4

    add-int/lit8 v1, v14, 0x1

    .line 821
    aget-byte v2, v8, v14

    and-int/lit16 v2, v2, 0xff

    and-int/lit8 v4, v2, 0x7f

    int-to-long v4, v4

    :goto_9d
    move/from16 v19, v1

    and-int/lit16 v1, v2, 0x80

    if-nez v1, :cond_d8

    sub-long v1, v22, v4

    .line 830
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;

    long-to-int v4, v11

    move-object v14, v3

    move-wide/from16 v16, v22

    move/from16 v18, v4

    move-wide/from16 v20, v1

    invoke-direct/range {v14 .. v21}, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;-><init>(Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;JIIJ)V

    .line 831
    iget v4, v3, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->deltaSize:I

    int-to-long v4, v4

    cmp-long v4, v11, v4

    if-eqz v4, :cond_bf

    :goto_b9
    move-object v15, v3

    move/from16 v7, v24

    const/4 v4, 0x0

    const/4 v9, 0x0

    goto :goto_102

    .line 834
    :cond_bf
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->getDeltaBaseCache()Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;

    move-result-object v4

    invoke-virtual {v4, v10, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->get(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;

    move-result-object v4

    if-eqz v4, :cond_d1

    .line 836
    iget v2, v4, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;->type:I

    .line 837
    iget-object v9, v4, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;->data:[B

    :goto_cd
    move v7, v2

    move-object v15, v3

    move v4, v13

    goto :goto_102

    :cond_d1
    move-wide/from16 v22, v1

    move-object v15, v3

    const/4 v11, 0x2

    const/4 v12, 0x0

    goto/16 :goto_c

    :cond_d8
    const-wide/16 v1, 0x1

    add-long/2addr v4, v1

    add-int/lit8 v1, v19, 0x1

    .line 825
    aget-byte v2, v8, v19

    and-int/lit16 v2, v2, 0xff

    shl-long/2addr v4, v3

    and-int/lit8 v6, v2, 0x7f

    int-to-long v6, v6

    add-long/2addr v4, v6

    goto :goto_9d

    :cond_e7
    move-wide v11, v4

    if-nez v15, :cond_f6

    .line 804
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->getStreamFileThreshold()I

    move-result v1

    int-to-long v3, v1

    cmp-long v1, v11, v3

    if-gez v1, :cond_f4

    goto :goto_f6

    :cond_f4
    const/4 v9, 0x0

    goto :goto_fe

    :cond_f6
    :goto_f6
    int-to-long v3, v14

    add-long v3, v22, v3

    long-to-int v1, v11

    .line 805
    invoke-direct {v10, v3, v4, v1, v0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->decompress(JILorg/eclipse/jgit/internal/storage/file/WindowCursor;)[B

    move-result-object v9

    :goto_fe
    if-eqz v15, :cond_170

    move v7, v2

    const/4 v4, 0x0

    :goto_102
    if-eqz v9, :cond_164

    move v8, v4

    :goto_105
    if-eqz v8, :cond_109

    const/4 v8, 0x0

    goto :goto_11a

    .line 881
    :cond_109
    iget-object v1, v15, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->next:Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;

    if-nez v1, :cond_11a

    .line 882
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->getDeltaBaseCache()Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;

    move-result-object v1

    iget-wide v3, v15, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->basePos:J

    move-object/from16 v2, p0

    move-object v5, v9

    move v6, v7

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->store(Lorg/eclipse/jgit/internal/storage/file/Pack;J[BI)V

    .line 884
    :cond_11a
    :goto_11a
    iget-wide v1, v15, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->deltaPos:J
    :try_end_11c
    .catch Ljava/util/zip/DataFormatException; {:try_start_16 .. :try_end_11c} :catch_19d

    .line 886
    :try_start_11c
    iget v3, v15, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->hdrLen:I

    int-to-long v3, v3

    add-long/2addr v3, v1

    .line 887
    iget v5, v15, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->deltaSize:I

    .line 886
    invoke-direct {v10, v3, v4, v5, v0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->decompress(JILorg/eclipse/jgit/internal/storage/file/WindowCursor;)[B

    move-result-object v3

    if-eqz v3, :cond_155

    .line 893
    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;->getResultSize([B)J

    move-result-wide v4
    :try_end_12c
    .catch Ljava/util/zip/DataFormatException; {:try_start_11c .. :try_end_12c} :catch_160

    const-wide/32 v11, 0x7fffffff

    cmp-long v6, v11, v4

    if-lez v6, :cond_14f

    long-to-int v4, v4

    .line 899
    :try_start_134
    new-array v4, v4, [B
    :try_end_136
    .catch Ljava/lang/OutOfMemoryError; {:try_start_134 .. :try_end_136} :catch_147
    .catch Ljava/util/zip/DataFormatException; {:try_start_134 .. :try_end_136} :catch_160

    .line 905
    :try_start_136
    invoke-static {v9, v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;->apply([B[B[B)[B

    .line 907
    iget-object v15, v15, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->next:Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;

    if-nez v15, :cond_143

    .line 910
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;

    invoke-direct {v0, v7, v4}, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;-><init>(I[B)V

    return-object v0

    :cond_143
    move-wide/from16 v22, v1

    move-object v9, v4

    goto :goto_105

    :catch_147
    move-exception v0

    move-object v3, v0

    .line 902
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;

    invoke-direct {v0, v3}, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;-><init>(Ljava/lang/OutOfMemoryError;)V

    throw v0

    .line 895
    :cond_14f
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;-><init>()V

    throw v0

    .line 890
    :cond_155
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;

    new-instance v3, Ljava/lang/OutOfMemoryError;

    invoke-direct {v3}, Ljava/lang/OutOfMemoryError;-><init>()V

    invoke-direct {v0, v3}, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;-><init>(Ljava/lang/OutOfMemoryError;)V

    throw v0
    :try_end_160
    .catch Ljava/util/zip/DataFormatException; {:try_start_136 .. :try_end_160} :catch_160

    :catch_160
    move-exception v0

    move-wide/from16 v22, v1

    goto :goto_1a2

    .line 874
    :cond_164
    :try_start_164
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->inMemoryBufferLimitExceeded:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_170
    if-eqz v9, :cond_178

    .line 814
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;

    invoke-direct {v0, v2, v9}, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;-><init>(I[B)V

    return-object v0

    .line 816
    :cond_178
    new-instance v15, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;

    .line 817
    iget-object v9, v0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    move-object v1, v15

    move-wide v3, v11

    move-wide/from16 v5, v22

    move v7, v14

    move-object/from16 v8, p0

    .line 816
    invoke-direct/range {v1 .. v9}, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;-><init>(IJJILorg/eclipse/jgit/internal/storage/file/Pack;Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;)V

    return-object v15

    :cond_187
    move-wide v11, v4

    add-int/lit8 v1, v14, 0x1

    .line 794
    aget-byte v4, v8, v14
    :try_end_18c
    .catch Ljava/util/zip/DataFormatException; {:try_start_164 .. :try_end_18c} :catch_19d

    and-int/lit16 v4, v4, 0xff

    and-int/lit8 v5, v4, 0x7f

    int-to-long v9, v5

    shl-long/2addr v9, v7

    add-long/2addr v9, v11

    add-int/2addr v7, v3

    move v14, v1

    move v1, v4

    move-wide v4, v9

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v10, p0

    goto/16 :goto_27

    :catch_19d
    move-exception v0

    goto :goto_1a2

    :catch_19f
    move-exception v0

    move-wide/from16 v22, p2

    .line 913
    :goto_1a2
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 915
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 916
    invoke-static/range {v22 .. v23}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v4

    aput-object v4, v3, v13

    .line 914
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 913
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method mmap(JI)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 721
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 722
    :try_start_3
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->length:J
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_48

    int-to-long v3, p3

    add-long/2addr v3, p1

    cmp-long v3, v1, v3

    if-gez v3, :cond_d

    sub-long/2addr v1, p1

    long-to-int p3, v1

    .line 727
    :cond_d
    :try_start_d
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    sget-object v3, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    int-to-long v6, p3

    move-wide v4, p1

    invoke-virtual/range {v2 .. v7}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p3
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_1b} :catch_1c
    .catchall {:try_start_d .. :try_end_1b} :catchall_48

    goto :goto_30

    .line 733
    :catch_1c
    :try_start_1c
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 734
    invoke-static {}, Ljava/lang/System;->runFinalization()V

    .line 735
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    sget-object v3, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    int-to-long v6, p3

    move-wide v4, p1

    invoke-virtual/range {v2 .. v7}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p3

    .line 738
    :goto_30
    invoke-virtual {p3}, Ljava/nio/MappedByteBuffer;->hasArray()Z

    move-result v1

    if-eqz v1, :cond_41

    .line 739
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;

    invoke-virtual {p3}, Ljava/nio/MappedByteBuffer;->array()[B

    move-result-object p3

    invoke-direct {v1, p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;-><init>(Lorg/eclipse/jgit/internal/storage/file/Pack;J[B)V

    monitor-exit v0

    return-object v1

    .line 740
    :cond_41
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/ByteBufferWindow;

    invoke-direct {v1, p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ByteBufferWindow;-><init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JLjava/nio/ByteBuffer;)V

    monitor-exit v0

    return-object v1

    :catchall_48
    move-exception p1

    .line 721
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_1c .. :try_end_4a} :catchall_48

    throw p1
.end method

.method read(JI)Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 702
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 703
    :try_start_3
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalid:Z

    if-nez v1, :cond_27

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;

    if-eqz v1, :cond_27

    .line 711
    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->length:J

    int-to-long v4, p3

    add-long/2addr v4, p1

    cmp-long v4, v2, v4

    if-gez v4, :cond_15

    sub-long/2addr v2, p1

    long-to-int p3, v2

    .line 713
    :cond_15
    new-array v2, p3, [B

    .line 714
    invoke-virtual {v1, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 715
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->fd:Ljava/io/RandomAccessFile;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, p3}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 716
    new-instance p3, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;

    invoke-direct {p3, p0, p1, p2, v2}, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;-><init>(Lorg/eclipse/jgit/internal/storage/file/Pack;J[B)V

    monitor-exit v0

    return-object p3

    .line 709
    :cond_27
    new-instance p1, Lorg/eclipse/jgit/errors/PackInvalidException;

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalidatingCause:Ljava/lang/Exception;

    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/errors/PackInvalidException;-><init>(Ljava/io/File;Ljava/lang/Throwable;)V

    throw p1

    :catchall_31
    move-exception p1

    .line 702
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_31

    throw p1
.end method

.method representation(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1070
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v8

    const-wide/16 v0, 0x0

    cmp-long p2, v8, v0

    if-gez p2, :cond_10

    const/4 p1, 0x0

    return-object p1

    .line 1074
    :cond_10
    iget-object p2, p1, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->tempId:[B

    const/4 v5, 0x0

    const/16 v6, 0x14

    move-object v1, p0

    move-wide v2, v8

    move-object v4, p2

    move-object v7, p1

    .line 1075
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    const/4 v0, 0x0

    .line 1076
    aget-byte v1, p2, v0

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, v1, 0x4

    const/4 v3, 0x7

    and-int/2addr v2, v3

    const/4 v4, 0x1

    move v5, v4

    :goto_27
    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_a8

    .line 1082
    invoke-direct {p0, v8, v9}, Lorg/eclipse/jgit/internal/storage/file/Pack;->findEndOffset(J)J

    move-result-wide v6

    sub-long/2addr v6, v8

    if-eq v2, v4, :cond_a1

    const/4 v1, 0x2

    if-eq v2, v1, :cond_a1

    const/4 v1, 0x3

    if-eq v2, v1, :cond_a1

    const/4 v1, 0x4

    if-eq v2, v1, :cond_a1

    const/4 v1, 0x6

    if-eq v2, v1, :cond_75

    if-ne v2, v3, :cond_5d

    int-to-long v0, v5

    sub-long/2addr v6, v0

    const-wide/16 v2, 0x14

    sub-long v10, v6, v2

    add-long v1, v8, v0

    const/4 v4, 0x0

    const/16 v5, 0x14

    move-object v0, p0

    move-object v3, p2

    move-object v6, p1

    .line 1106
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/file/Pack;->readFully(J[BIILorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    .line 1107
    invoke-static {p2}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    move-object v1, p0

    move-wide v2, v8

    move-wide v4, v10

    .line 1108
    invoke-static/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->newDelta(Lorg/eclipse/jgit/internal/storage/file/Pack;JJLorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;

    move-result-object p1

    return-object p1

    .line 1112
    :cond_5d
    new-instance p1, Ljava/io/IOException;

    .line 1113
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/Object;

    .line 1114
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1113
    invoke-static {p2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 1112
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_75
    add-int/lit8 p1, v5, 0x1

    .line 1091
    aget-byte v0, p2, v5

    and-int/lit16 v0, v0, 0xff

    and-int/lit8 v1, v0, 0x7f

    int-to-long v1, v1

    :goto_7e
    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_8f

    sub-long v10, v8, v1

    int-to-long p1, p1

    sub-long v4, v6, p1

    move-object v1, p0

    move-wide v2, v8

    move-wide v6, v10

    .line 1100
    invoke-static/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->newDelta(Lorg/eclipse/jgit/internal/storage/file/Pack;JJJ)Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;

    move-result-object p1

    return-object p1

    :cond_8f
    const-wide/16 v4, 0x1

    add-long/2addr v1, v4

    add-int/lit8 v0, p1, 0x1

    .line 1095
    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    shl-long/2addr v1, v3

    and-int/lit8 v4, p1, 0x7f

    int-to-long v4, v4

    add-long/2addr v1, v4

    move v12, v0

    move v0, p1

    move p1, v12

    goto :goto_7e

    :cond_a1
    int-to-long p1, v5

    sub-long/2addr v6, p1

    .line 1088
    invoke-static {p0, v8, v9, v6, v7}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->newWhole(Lorg/eclipse/jgit/internal/storage/file/Pack;JJ)Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;

    move-result-object p1

    return-object p1

    :cond_a8
    add-int/lit8 v1, v5, 0x1

    .line 1080
    aget-byte v5, p2, v5

    and-int/lit16 v5, v5, 0xff

    move v12, v5

    move v5, v1

    move v1, v12

    goto/16 :goto_27
.end method

.method resetTransientErrorCount()V
    .registers 3

    .line 598
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->transientErrorCount:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->idx()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)V

    return-void
.end method

.method setInvalid()V
    .registers 2

    const/4 v0, 0x1

    .line 590
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->invalid:Z

    return-void
.end method

.method public shouldBeKept()Z
    .registers 3

    .line 253
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->keepFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    if-nez v0, :cond_e

    .line 254
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->KEEP:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->keepFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    .line 256
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->keepFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->exists()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1185
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Pack [packFileName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", length="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1186
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packFile:Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", packChecksum="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1187
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack;->packChecksum:[B

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1185
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.Pack.Delta (org.eclipse.jgit.internal.storage.file.Pack$Delta)
.class Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;
.super Ljava/lang/Object;
.source "Pack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/Pack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Delta"
.end annotation


# instance fields
.field final basePos:J

.field final deltaPos:J

.field final deltaSize:I

.field final hdrLen:I

.field final next:Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;JIIJ)V
    .registers 8

    .line 946
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 947
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->next:Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;

    .line 948
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->deltaPos:J

    .line 949
    iput p4, p0, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->deltaSize:I

    .line 950
    iput p5, p0, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->hdrLen:I

    .line 951
    iput-wide p6, p0, Lorg/eclipse/jgit/internal/storage/file/Pack$Delta;->basePos:J

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.Pack$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.Pack$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/Pack$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/Pack;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/file/Pack;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->lambda$0(Lorg/eclipse/jgit/internal/storage/file/Pack;Lorg/eclipse/jgit/internal/storage/file/Pack;)I

    move-result p1

    return p1
.end method
