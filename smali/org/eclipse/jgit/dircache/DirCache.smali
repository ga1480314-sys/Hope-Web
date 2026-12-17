###### Class org.eclipse.jgit.dircache.DirCache (org.eclipse.jgit.dircache.DirCache)
.class public Lorg/eclipse/jgit/dircache/DirCache;
.super Ljava/lang/Object;
.source "DirCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/dircache/DirCache$DirCacheConfig;,
        Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$dircache$DirCache$DirCacheVersion:[I = null

.field static final ENT_CMP:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/dircache/DirCacheEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static final EXT_TREE:I = 0x54524545

.field private static final NO_CHECKSUM:[B

.field private static final NO_ENTRIES:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

.field private static final SIG_DIRC:[B


# instance fields
.field private entryCnt:I

.field private indexChangedListener:Lorg/eclipse/jgit/events/IndexChangedListener;

.field private final liveFile:Ljava/io/File;

.field private myLock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

.field private readIndexChecksum:[B

.field private repository:Lorg/eclipse/jgit/lib/Repository;

.field private snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

.field private sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

.field private tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

.field private version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

.field private writeIndexChecksum:[B


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$dircache$DirCache$DirCacheVersion()[I
    .registers 3

    .line 76
    sget-object v0, Lorg/eclipse/jgit/dircache/DirCache;->$SWITCH_TABLE$org$eclipse$jgit$dircache$DirCache$DirCacheVersion:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->values()[Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_EXTENDED:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_MINIMUM:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_PATHCOMPRESS:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/dircache/DirCache;->$SWITCH_TABLE$org$eclipse$jgit$dircache$DirCache$DirCacheVersion:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 77
    fill-array-data v0, :array_1a

    sput-object v0, Lorg/eclipse/jgit/dircache/DirCache;->SIG_DIRC:[B

    const/4 v0, 0x0

    new-array v1, v0, [Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 81
    sput-object v1, Lorg/eclipse/jgit/dircache/DirCache;->NO_ENTRIES:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    new-array v0, v0, [B

    .line 83
    sput-object v0, Lorg/eclipse/jgit/dircache/DirCache;->NO_CHECKSUM:[B

    .line 85
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCache$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/dircache/DirCache$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/dircache/DirCache;->ENT_CMP:Ljava/util/Comparator;

    return-void

    nop

    :array_1a
    .array-data 1
        0x44t
        0x49t
        0x52t
        0x43t
    .end array-data
.end method

.method public constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V
    .registers 3

    .line 342
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 343
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    .line 344
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCache;->clear()V

    return-void
.end method

.method static cmp(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/dircache/DirCacheEntry;)I
    .registers 3

    .line 94
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    iget-object p0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p0, p0

    invoke-static {v0, p0, p1}, Lorg/eclipse/jgit/dircache/DirCache;->cmp([BILorg/eclipse/jgit/dircache/DirCacheEntry;)I

    move-result p0

    return p0
.end method

.method static cmp([BILorg/eclipse/jgit/dircache/DirCacheEntry;)I
    .registers 4

    .line 98
    iget-object v0, p2, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    iget-object p2, p2, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p2, p2

    invoke-static {p0, p1, v0, p2}, Lorg/eclipse/jgit/dircache/DirCache;->cmp([BI[BI)I

    move-result p0

    return p0
.end method

.method static cmp([BI[BI)I
    .registers 7

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p1, :cond_15

    if-lt v0, p3, :cond_6

    goto :goto_15

    .line 104
    :cond_6
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    aget-byte v2, p2, v0

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v1, v2

    if-eqz v1, :cond_12

    return v1

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    :goto_15
    sub-int/2addr p1, p3

    return p1
.end method

.method private static formatExtensionName([B)Ljava/lang/String;
    .registers 7

    .line 569
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x4

    sget-object v4, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    const/4 v5, 0x0

    invoke-direct {v2, p0, v5, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static is_DIRC([B)Z
    .registers 5

    .line 573
    array-length v0, p0

    sget-object v1, Lorg/eclipse/jgit/dircache/DirCache;->SIG_DIRC:[B

    array-length v1, v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_8

    return v2

    :cond_8
    move v0, v2

    .line 575
    :goto_9
    sget-object v1, Lorg/eclipse/jgit/dircache/DirCache;->SIG_DIRC:[B

    array-length v3, v1

    if-lt v0, v3, :cond_10

    const/4 p0, 0x1

    return p0

    .line 576
    :cond_10
    aget-byte v3, p0, v0

    aget-byte v1, v1, v0

    if-eq v3, v1, :cond_17

    return v2

    :cond_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_9
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/dircache/DirCacheEntry;)I
    .registers 3

    .line 87
    invoke-static {p0, p1}, Lorg/eclipse/jgit/dircache/DirCache;->cmp(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/dircache/DirCacheEntry;)I

    move-result v0

    if-eqz v0, :cond_7

    return v0

    .line 90
    :cond_7
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result p0

    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result p1

    sub-int/2addr p0, p1

    return p0
.end method

.method public static lock(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/dircache/DirCache;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 219
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCache;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/dircache/DirCache;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    .line 220
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->lock()Z

    move-result p1

    if-eqz p1, :cond_18

    .line 224
    :try_start_b
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->read()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_e} :catch_13
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_e} :catch_11
    .catch Ljava/lang/Error; {:try_start_b .. :try_end_e} :catch_f

    return-object v0

    :catch_f
    move-exception p0

    goto :goto_14

    :catch_11
    move-exception p0

    goto :goto_14

    :catch_13
    move-exception p0

    .line 226
    :goto_14
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 227
    throw p0

    .line 221
    :cond_18
    new-instance p1, Lorg/eclipse/jgit/errors/LockFailedException;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/errors/LockFailedException;-><init>(Ljava/io/File;)V

    throw p1
.end method

.method public static lock(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/events/IndexChangedListener;)Lorg/eclipse/jgit/dircache/DirCache;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 292
    invoke-static {p0, p1}, Lorg/eclipse/jgit/dircache/DirCache;->lock(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object p0

    .line 293
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/dircache/DirCache;->registerIndexChangedListener(Lorg/eclipse/jgit/events/IndexChangedListener;)V

    return-object p0
.end method

.method public static lock(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/events/IndexChangedListener;)Lorg/eclipse/jgit/dircache/DirCache;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 258
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getIndexFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/dircache/DirCache;->lock(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/events/IndexChangedListener;)Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object p1

    .line 260
    iput-object p0, p1, Lorg/eclipse/jgit/dircache/DirCache;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-object p1
.end method

.method public static newInCore()Lorg/eclipse/jgit/dircache/DirCache;
    .registers 2

    .line 119
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCache;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lorg/eclipse/jgit/dircache/DirCache;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-object v0
.end method

.method public static read(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/dircache/DirCache;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCache;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/dircache/DirCache;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    .line 191
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->read()V

    return-object v0
.end method

.method public static read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/dircache/DirCache;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache;->newInCore()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    .line 138
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 139
    invoke-virtual {v1, v2, v3, p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->addTree([BILorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 140
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->finish()V

    return-object v0
.end method

.method public static read(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/dircache/DirCache;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getIndexFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/dircache/DirCache;->read(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    .line 164
    iput-object p0, v0, Lorg/eclipse/jgit/dircache/DirCache;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method private readFrom(Ljava/io/InputStream;)V
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    move-object/from16 v6, p0

    .line 448
    new-instance v15, Ljava/io/BufferedInputStream;

    move-object/from16 v0, p1

    invoke-direct {v15, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 449
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v14

    const/16 v13, 0x14

    new-array v12, v13, [B

    const/4 v11, 0x0

    const/16 v0, 0xc

    .line 454
    invoke-static {v15, v12, v11, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 455
    invoke-virtual {v14, v12, v11, v0}, Ljava/security/MessageDigest;->update([BII)V

    .line 456
    invoke-static {v12}, Lorg/eclipse/jgit/dircache/DirCache;->is_DIRC([B)Z

    move-result v0

    if-eqz v0, :cond_1a3

    const/4 v10, 0x4

    .line 458
    invoke-static {v12, v10}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    .line 459
    invoke-static {v0}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->fromInt(I)Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    move-result-object v1

    const/4 v9, 0x1

    if-eqz v1, :cond_188

    .line 466
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache;->$SWITCH_TABLE$org$eclipse$jgit$dircache$DirCache$DirCacheVersion()[I

    move-result-object v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v8, 0x2

    if-eq v0, v9, :cond_55

    if-eq v0, v8, :cond_53

    const/4 v2, 0x3

    if-ne v0, v2, :cond_3f

    goto :goto_53

    .line 474
    :cond_3f
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 475
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unknownDIRCVersion:Ljava/lang/String;

    new-array v3, v9, [Ljava/lang/Object;

    aput-object v1, v3, v11

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 474
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_53
    :goto_53
    move v0, v9

    goto :goto_56

    :cond_55
    move v0, v11

    .line 477
    :goto_56
    iput-object v1, v6, Lorg/eclipse/jgit/dircache/DirCache;->version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    const/16 v7, 0x8

    .line 478
    invoke-static {v12, v7}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v1

    iput v1, v6, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    if-ltz v1, :cond_17c

    .line 482
    iget-object v1, v6, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v1

    iput-object v1, v6, Lorg/eclipse/jgit/dircache/DirCache;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 483
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModifiedInstant()Ljava/time/Instant;

    move-result-object v1

    .line 487
    invoke-static {v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getMaximumInfoLength(Z)I

    move-result v0

    .line 488
    iget v2, v6, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    mul-int/2addr v0, v2

    new-array v0, v0, [B

    .line 489
    new-array v2, v2, [Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iput-object v2, v6, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 491
    new-instance v2, Lorg/eclipse/jgit/util/MutableInteger;

    invoke-direct {v2}, Lorg/eclipse/jgit/util/MutableInteger;-><init>()V

    move v3, v11

    .line 492
    :goto_81
    iget v4, v6, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    const/4 v5, 0x0

    if-lt v3, v4, :cond_139

    :goto_86
    const/16 v0, 0x15

    .line 500
    invoke-virtual {v15, v0}, Ljava/io/BufferedInputStream;->mark(I)V

    .line 501
    invoke-static {v15, v12, v11, v13}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 502
    invoke-virtual {v15}, Ljava/io/BufferedInputStream;->read()I

    move-result v0

    if-gez v0, :cond_ad

    .line 545
    invoke-virtual {v14}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    iput-object v0, v6, Lorg/eclipse/jgit/dircache/DirCache;->readIndexChecksum:[B

    .line 546
    invoke-static {v0, v12}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_a1

    return-void

    .line 547
    :cond_a1
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->DIRCChecksumMismatch:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 508
    :cond_ad
    invoke-virtual {v15}, Ljava/io/BufferedInputStream;->reset()V

    .line 509
    invoke-virtual {v14, v12, v11, v7}, Ljava/security/MessageDigest;->update([BII)V

    const-wide/16 v0, 0x8

    .line 510
    invoke-static {v15, v0, v1}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V

    .line 512
    invoke-static {v12, v10}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v3

    .line 513
    invoke-static {v12, v11}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    const v1, 0x54524545

    if-eq v0, v1, :cond_f5

    aget-byte v0, v12, v11

    const/16 v1, 0x41

    if-lt v0, v1, :cond_dd

    const/16 v1, 0x5a

    if-gt v0, v1, :cond_dd

    move-object/from16 v0, p0

    move-object v1, v15

    move-object v2, v14

    move-wide/from16 v16, v3

    move-object v3, v12

    move-object v7, v5

    move-wide/from16 v4, v16

    .line 533
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/dircache/DirCache;->skipOptionalExtension(Ljava/io/InputStream;Ljava/security/MessageDigest;[BJ)V

    goto :goto_116

    .line 539
    :cond_dd
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->DIRCExtensionNotSupportedByThisVersion:Ljava/lang/String;

    new-array v2, v9, [Ljava/lang/Object;

    .line 540
    invoke-static {v12}, Lorg/eclipse/jgit/dircache/DirCache;->formatExtensionName([B)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v11

    .line 539
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f5
    move-wide/from16 v16, v3

    move-object v7, v5

    const-wide/32 v0, 0x7fffffff

    move-wide/from16 v2, v16

    cmp-long v0, v0, v2

    if-ltz v0, :cond_11b

    long-to-int v0, v2

    .line 520
    new-array v1, v0, [B

    .line 521
    invoke-static {v15, v1, v11, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 522
    invoke-virtual {v14, v1, v11, v0}, Ljava/security/MessageDigest;->update([BII)V

    .line 523
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheTree;

    new-instance v2, Lorg/eclipse/jgit/util/MutableInteger;

    invoke-direct {v2}, Lorg/eclipse/jgit/util/MutableInteger;-><init>()V

    invoke-direct {v0, v1, v2, v7}, Lorg/eclipse/jgit/dircache/DirCacheTree;-><init>([BLorg/eclipse/jgit/util/MutableInteger;Lorg/eclipse/jgit/dircache/DirCacheTree;)V

    iput-object v0, v6, Lorg/eclipse/jgit/dircache/DirCache;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    :goto_116
    move-object v5, v7

    const/16 v7, 0x8

    goto/16 :goto_86

    .line 516
    :cond_11b
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 517
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->DIRCExtensionIsTooLargeAt:Ljava/lang/String;

    new-array v4, v8, [Ljava/lang/Object;

    .line 518
    invoke-static {v12}, Lorg/eclipse/jgit/dircache/DirCache;->formatExtensionName([B)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v11

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v4, v9

    .line 516
    invoke-static {v1, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_139
    move-object v7, v5

    .line 493
    iget-object v4, v6, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    new-instance v5, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 494
    iget-object v13, v6, Lorg/eclipse/jgit/dircache/DirCache;->version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    if-nez v3, :cond_143

    goto :goto_149

    :cond_143
    iget-object v7, v6, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    add-int/lit8 v17, v3, -0x1

    aget-object v7, v7, v17

    :goto_149
    move-object/from16 v17, v7

    const/16 v18, 0x8

    move-object v7, v5

    move/from16 v19, v8

    move-object v8, v0

    move v6, v9

    move-object v9, v2

    move/from16 v20, v10

    move-object v10, v15

    move/from16 v21, v11

    move-object v11, v14

    move-object/from16 v22, v12

    move-object v12, v1

    const/16 v16, 0x14

    move-object/from16 v23, v14

    move-object/from16 v14, v17

    invoke-direct/range {v7 .. v14}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([BLorg/eclipse/jgit/util/MutableInteger;Ljava/io/InputStream;Ljava/security/MessageDigest;Ljava/time/Instant;Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 493
    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    move v9, v6

    move/from16 v13, v16

    move/from16 v7, v18

    move/from16 v8, v19

    move/from16 v10, v20

    move/from16 v11, v21

    move-object/from16 v12, v22

    move-object/from16 v14, v23

    move-object/from16 v6, p0

    goto/16 :goto_81

    .line 480
    :cond_17c
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->DIRCHasTooManyEntries:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_188
    move v6, v9

    move/from16 v21, v11

    .line 461
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 462
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unknownDIRCVersion:Ljava/lang/String;

    new-array v3, v6, [Ljava/lang/Object;

    .line 463
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v21

    .line 462
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 461
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 457
    :cond_1a3
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->notADIRCFile:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private registerIndexChangedListener(Lorg/eclipse/jgit/events/IndexChangedListener;)V
    .registers 2

    .line 978
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->indexChangedListener:Lorg/eclipse/jgit/events/IndexChangedListener;

    return-void
.end method

.method private requireLocked(Lorg/eclipse/jgit/internal/storage/file/LockFile;)V
    .registers 6

    .line 737
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    if-eqz v0, :cond_23

    if-eqz p1, :cond_7

    return-void

    .line 740
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->dirCacheFileIsNotLocked:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 741
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 740
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 738
    :cond_23
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->dirCacheIsNotLocked:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private skipOptionalExtension(Ljava/io/InputStream;Ljava/security/MessageDigest;[BJ)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1000

    new-array v1, v0, [B

    :goto_4
    const-wide/16 v2, 0x0

    cmp-long v2, v2, p4

    if-ltz v2, :cond_b

    return-void

    :cond_b
    int-to-long v2, v0

    .line 556
    invoke-static {v2, v3, p4, p5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-ltz v2, :cond_1e

    .line 563
    invoke-virtual {p2, v1, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    int-to-long v2, v2

    sub-long/2addr p4, v2

    goto :goto_4

    .line 558
    :cond_1e
    new-instance p1, Ljava/io/EOFException;

    .line 560
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->shortReadOfOptionalDIRCExtensionExpectedAnotherBytes:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 561
    invoke-static {p3}, Lorg/eclipse/jgit/dircache/DirCache;->formatExtensionName([B)Ljava/lang/String;

    move-result-object p3

    aput-object p3, v0, v3

    const/4 p3, 0x1

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    aput-object p4, v0, p3

    .line 559
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 558
    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private updateSmudgedEntries()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 987
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 988
    :try_start_8
    new-instance v2, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCache;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_a2

    .line 989
    :try_start_f
    sget-object v3, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setOperationType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)V

    const/4 v3, 0x0

    move v4, v3

    .line 990
    :goto_16
    iget v5, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    if-lt v4, v5, :cond_83

    .line 993
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4
    :try_end_1e
    .catchall {:try_start_f .. :try_end_1e} :catchall_9c

    if-eqz v4, :cond_24

    .line 1016
    :try_start_20
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_a2

    return-void

    .line 995
    :cond_24
    :try_start_24
    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 997
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    .line 998
    new-instance v4, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCache;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 999
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 1000
    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 1001
    invoke-virtual {v4, v2, v3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    const/4 v0, 0x1

    .line 1002
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 1003
    :cond_44
    :goto_44
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v4
    :try_end_48
    .catchall {:try_start_24 .. :try_end_48} :catchall_9c

    if-nez v4, :cond_4e

    .line 1016
    :try_start_4a
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_a2

    return-void

    .line 1004
    :cond_4e
    :try_start_4e
    const-class v4, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    if-nez v4, :cond_59

    goto :goto_44

    .line 1007
    :cond_59
    const-class v5, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-virtual {v2, v0, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    if-nez v5, :cond_64

    goto :goto_44

    .line 1010
    :cond_64
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v6

    .line 1011
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isSmudged()Z

    move-result v7

    if-eqz v7, :cond_44

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v4

    if-eqz v4, :cond_44

    .line 1012
    invoke-virtual {v5}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryLength()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(J)V

    .line 1013
    invoke-virtual {v5}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryLastModifiedInstant()Ljava/time/Instant;

    move-result-object v4

    invoke-virtual {v6, v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    goto :goto_44

    .line 991
    :cond_83
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isSmudged()Z

    move-result v5

    if-eqz v5, :cond_98

    .line 992
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_98
    .catchall {:try_start_4e .. :try_end_98} :catchall_9c

    :cond_98
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_16

    :catchall_9c
    move-exception v0

    move-object v1, v0

    .line 1016
    :try_start_9e
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v1
    :try_end_a2
    .catchall {:try_start_9e .. :try_end_a2} :catchall_a2

    :catchall_a2
    move-exception v0

    if-eqz v1, :cond_ab

    if-eq v1, v0, :cond_aa

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_aa
    move-object v0, v1

    :cond_ab
    throw v0
.end method


# virtual methods
.method public builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;
    .registers 3

    .line 357
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    add-int/lit8 v1, v1, 0x10

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;-><init>(Lorg/eclipse/jgit/dircache/DirCache;I)V

    return-object v0
.end method

.method public clear()V
    .registers 3

    const/4 v0, 0x0

    .line 439
    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 440
    sget-object v1, Lorg/eclipse/jgit/dircache/DirCache;->NO_ENTRIES:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iput-object v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    const/4 v1, 0x0

    .line 441
    iput v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    .line 442
    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 443
    sget-object v0, Lorg/eclipse/jgit/dircache/DirCache;->NO_CHECKSUM:[B

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->readIndexChecksum:[B

    return-void
.end method

.method public commit()Z
    .registers 4

    .line 722
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->myLock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 723
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCache;->requireLocked(Lorg/eclipse/jgit/internal/storage/file/LockFile;)V

    const/4 v1, 0x0

    .line 724
    iput-object v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->myLock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 725
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z

    move-result v1

    if-nez v1, :cond_10

    const/4 v0, 0x0

    return v0

    .line 728
    :cond_10
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getCommitSnapshot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 729
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->indexChangedListener:Lorg/eclipse/jgit/events/IndexChangedListener;

    const/4 v1, 0x1

    if-eqz v0, :cond_2f

    .line 730
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->readIndexChecksum:[B

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->writeIndexChecksum:[B

    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_2f

    .line 731
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->indexChangedListener:Lorg/eclipse/jgit/events/IndexChangedListener;

    new-instance v2, Lorg/eclipse/jgit/events/IndexChangedEvent;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/events/IndexChangedEvent;-><init>(Z)V

    invoke-interface {v0, v2}, Lorg/eclipse/jgit/events/IndexChangedListener;->onIndexChanged(Lorg/eclipse/jgit/events/IndexChangedEvent;)V

    :cond_2f
    return v1
.end method

.method public editor()Lorg/eclipse/jgit/dircache/DirCacheEditor;
    .registers 3

    .line 370
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheEditor;

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    add-int/lit8 v1, v1, 0x10

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/dircache/DirCacheEditor;-><init>(Lorg/eclipse/jgit/dircache/DirCache;I)V

    return-object v0
.end method

.method findEntry(I[BI)I
    .registers 7

    .line 796
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    :goto_2
    if-lt p1, v0, :cond_8

    add-int/lit8 p1, p1, 0x1

    neg-int p1, p1

    return p1

    :cond_8
    add-int v1, p1, v0

    ushr-int/lit8 v1, v1, 0x1

    .line 799
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v2, v2, v1

    invoke-static {p2, p3, v2}, Lorg/eclipse/jgit/dircache/DirCache;->cmp([BILorg/eclipse/jgit/dircache/DirCacheEntry;)I

    move-result v2

    if-gez v2, :cond_18

    move v0, v1

    goto :goto_2

    :cond_18
    if-nez v2, :cond_2d

    :goto_1a
    if-lez v1, :cond_2c

    .line 803
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    add-int/lit8 v0, v1, -0x1

    aget-object p1, p1, v0

    invoke-static {p2, p3, p1}, Lorg/eclipse/jgit/dircache/DirCache;->cmp([BILorg/eclipse/jgit/dircache/DirCacheEntry;)I

    move-result p1

    if-eqz p1, :cond_29

    goto :goto_2c

    :cond_29
    add-int/lit8 v1, v1, -0x1

    goto :goto_1a

    :cond_2c
    :goto_2c
    return v1

    :cond_2d
    add-int/lit8 p1, v1, 0x1

    goto :goto_2
.end method

.method public findEntry(Ljava/lang/String;)I
    .registers 3

    .line 768
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    .line 769
    array-length v0, p1

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/dircache/DirCache;->findEntry([BI)I

    move-result p1

    return p1
.end method

.method public findEntry([BI)I
    .registers 4

    const/4 v0, 0x0

    .line 792
    invoke-virtual {p0, v0, p1, p2}, Lorg/eclipse/jgit/dircache/DirCache;->findEntry(I[BI)I

    move-result p1

    return p1
.end method

.method public getCacheTree(Z)Lorg/eclipse/jgit/dircache/DirCacheTree;
    .registers 5

    if-eqz p1, :cond_17

    .line 932
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-nez p1, :cond_d

    .line 933
    new-instance p1, Lorg/eclipse/jgit/dircache/DirCacheTree;

    invoke-direct {p1}, Lorg/eclipse/jgit/dircache/DirCacheTree;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 934
    :cond_d
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2, v2}, Lorg/eclipse/jgit/dircache/DirCacheTree;->validate([Lorg/eclipse/jgit/dircache/DirCacheEntry;III)V

    .line 936
    :cond_17
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    return-object p1
.end method

.method public getEntriesWithin(Ljava/lang/String;)[Lorg/eclipse/jgit/dircache/DirCacheEntry;
    .registers 6

    .line 894
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_11

    .line 895
    iget p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    new-array v0, p1, [Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 896
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-static {v2, v1, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0

    :cond_11
    const-string v0, "/"

    .line 899
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2a

    .line 900
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 901
    :cond_2a
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    .line 902
    array-length v0, p1

    .line 904
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/dircache/DirCache;->findEntry([BI)I

    move-result v2

    if-gez v2, :cond_38

    add-int/lit8 v2, v2, 0x1

    neg-int v2, v2

    .line 907
    :cond_38
    invoke-virtual {p0, p1, v0, v2}, Lorg/eclipse/jgit/dircache/DirCache;->nextEntry([BII)I

    move-result p1

    sub-int/2addr p1, v2

    .line 908
    new-array v0, p1, [Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 909
    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-static {v3, v2, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method public getEntry(I)Lorg/eclipse/jgit/dircache/DirCacheEntry;
    .registers 3

    .line 871
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getEntry(Ljava/lang/String;)Lorg/eclipse/jgit/dircache/DirCacheEntry;
    .registers 3

    .line 882
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/dircache/DirCache;->findEntry(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_8

    const/4 p1, 0x0

    goto :goto_c

    .line 883
    :cond_8
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object p1, v0, p1

    :goto_c
    return-object p1
.end method

.method public getEntryCount()I
    .registers 2

    .line 860
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    return v0
.end method

.method getVersion()Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;
    .registers 2

    .line 374
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    return-object v0
.end method

.method public hasUnmergedPaths()Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 969
    :goto_2
    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    if-lt v1, v2, :cond_7

    return v0

    .line 970
    :cond_7
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v2

    if-lez v2, :cond_13

    const/4 v0, 0x1

    return v0

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method public isOutdated()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 430
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_1b

    .line 432
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    if-eqz v0, :cond_19

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_19

    return v1

    :cond_19
    const/4 v0, 0x1

    return v0

    :cond_1b
    :goto_1b
    return v1
.end method

.method public lock()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 591
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    if-eqz v0, :cond_1a

    .line 593
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 594
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v1

    if-eqz v1, :cond_18

    const/4 v1, 0x1

    .line 595
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->setNeedStatInformation(Z)V

    .line 596
    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->myLock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    return v1

    :cond_18
    const/4 v0, 0x0

    return v0

    .line 592
    :cond_1a
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->dirCacheDoesNotHaveABackingFile:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public nextEntry(I)I
    .registers 4

    .line 824
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v0, v0, p1

    add-int/lit8 p1, p1, 0x1

    .line 826
    :goto_6
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    if-lt p1, v1, :cond_b

    goto :goto_15

    .line 827
    :cond_b
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v1, v1, p1

    .line 828
    invoke-static {v0, v1}, Lorg/eclipse/jgit/dircache/DirCache;->cmp(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/dircache/DirCacheEntry;)I

    move-result v0

    if-eqz v0, :cond_16

    :goto_15
    return p1

    :cond_16
    add-int/lit8 p1, p1, 0x1

    move-object v0, v1

    goto :goto_6
.end method

.method nextEntry([BII)I
    .registers 5

    .line 837
    :goto_0
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    if-lt p3, v0, :cond_5

    goto :goto_11

    .line 838
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v0, v0, p3

    .line 839
    iget-object v0, v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    invoke-static {p1, v0, p2}, Lorg/eclipse/jgit/dircache/DirCacheTree;->peq([B[BI)Z

    move-result v0

    if-nez v0, :cond_12

    :goto_11
    return p3

    :cond_12
    add-int/lit8 p3, p3, 0x1

    goto :goto_0
.end method

.method public read()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 398
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    if-eqz v0, :cond_70

    .line 400
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_e

    .line 401
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCache;->clear()V

    goto :goto_50

    .line 402
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    if-eqz v0, :cond_1a

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_50

    :cond_1a
    const/4 v0, 0x0

    .line 403
    :try_start_1b
    new-instance v1, Lorg/eclipse/jgit/util/io/SilentFileInputStream;

    .line 404
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    .line 403
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;-><init>(Ljava/io/File;)V
    :try_end_22
    .catchall {:try_start_1b .. :try_end_22} :catchall_31

    .line 405
    :try_start_22
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCache;->clear()V

    .line 406
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/dircache/DirCache;->readFrom(Ljava/io/InputStream;)V
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_2c

    .line 407
    :try_start_28
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V

    goto :goto_48

    :catchall_2c
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V

    throw v0
    :try_end_31
    .catchall {:try_start_28 .. :try_end_31} :catchall_31

    :catchall_31
    move-exception v1

    if-eqz v0, :cond_3a

    if-eq v0, v1, :cond_3b

    :try_start_36
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3b

    :cond_3a
    move-object v0, v1

    :cond_3b
    :goto_3b
    throw v0
    :try_end_3c
    .catch Ljava/io/FileNotFoundException; {:try_start_36 .. :try_end_3c} :catch_3c

    :catch_3c
    move-exception v0

    .line 408
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_51

    .line 417
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCache;->clear()V

    .line 419
    :goto_48
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    :cond_50
    :goto_50
    return-void

    .line 410
    :cond_51
    new-instance v1, Lorg/eclipse/jgit/errors/IndexReadException;

    .line 411
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotReadIndex:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 412
    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/4 v4, 0x1

    aput-object v0, v3, v4

    .line 411
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 410
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/errors/IndexReadException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 399
    :cond_70
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->dirCacheDoesNotHaveABackingFile:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method replace([Lorg/eclipse/jgit/dircache/DirCacheEntry;I)V
    .registers 3

    .line 378
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 379
    iput p2, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    const/4 p1, 0x0

    .line 380
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    return-void
.end method

.method toArray(I[Lorg/eclipse/jgit/dircache/DirCacheEntry;II)V
    .registers 6

    .line 915
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-static {v0, p1, p2, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public unlock()V
    .registers 3

    .line 750
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->myLock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    if-eqz v0, :cond_a

    const/4 v1, 0x0

    .line 752
    iput-object v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->myLock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 753
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    :cond_a
    return-void
.end method

.method public write()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 618
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache;->myLock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 619
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCache;->requireLocked(Lorg/eclipse/jgit/internal/storage/file/LockFile;)V

    const/4 v1, 0x0

    .line 620
    :try_start_6
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_36

    .line 621
    :try_start_a
    new-instance v3, Ljava/io/BufferedOutputStream;

    invoke-direct {v3, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_26

    .line 622
    :try_start_f
    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCache;->liveFile:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {p0, v4, v3}, Lorg/eclipse/jgit/dircache/DirCache;->writeTo(Ljava/io/File;Ljava/io/OutputStream;)V
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_21

    .line 623
    :try_start_18
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_26

    if-eqz v2, :cond_20

    :try_start_1d
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_36

    :cond_20
    return-void

    :catchall_21
    move-exception v1

    :try_start_22
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    throw v1
    :try_end_26
    .catchall {:try_start_22 .. :try_end_26} :catchall_26

    :catchall_26
    move-exception v3

    if-nez v1, :cond_2b

    move-object v1, v3

    goto :goto_30

    :cond_2b
    if-eq v1, v3, :cond_30

    :try_start_2d
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_30
    :goto_30
    if-eqz v2, :cond_35

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    :cond_35
    throw v1
    :try_end_36
    .catchall {:try_start_2d .. :try_end_36} :catchall_36

    :catchall_36
    move-exception v2

    if-eqz v1, :cond_3f

    if-eq v1, v2, :cond_40

    :try_start_3b
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_40

    :cond_3f
    move-object v1, v2

    :cond_40
    :goto_40
    throw v1
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_41} :catch_45
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_41} :catch_43
    .catch Ljava/lang/Error; {:try_start_3b .. :try_end_41} :catch_41

    :catch_41
    move-exception v1

    goto :goto_46

    :catch_43
    move-exception v1

    goto :goto_46

    :catch_45
    move-exception v1

    .line 624
    :goto_46
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 625
    throw v1
.end method

.method writeTo(Ljava/io/File;Ljava/io/OutputStream;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 630
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v0

    .line 631
    new-instance v1, Ljava/security/DigestOutputStream;

    invoke-direct {v1, p2, v0}, Ljava/security/DigestOutputStream;-><init>(Ljava/io/OutputStream;Ljava/security/MessageDigest;)V

    .line 633
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    if-nez v2, :cond_26

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->repository:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v2, :cond_26

    .line 635
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v2

    .line 636
    new-instance v3, Lorg/eclipse/jgit/dircache/DirCache$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lorg/eclipse/jgit/dircache/DirCache$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/dircache/DirCache$DirCacheConfig;

    .line 637
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheConfig;->getIndexVersion()Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    .line 639
    :cond_26
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    const/4 v3, 0x0

    if-eqz v2, :cond_2f

    .line 640
    sget-object v4, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_MINIMUM:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    if-ne v2, v4, :cond_47

    .line 641
    :cond_2f
    sget-object v2, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_MINIMUM:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    iput-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    move v2, v3

    .line 642
    :goto_34
    iget v4, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    if-lt v2, v4, :cond_39

    goto :goto_47

    .line 643
    :cond_39
    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isExtended()Z

    move-result v4

    if-eqz v4, :cond_f0

    .line 644
    sget-object v2, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_EXTENDED:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    iput-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    :cond_47
    :goto_47
    const/16 v2, 0x80

    new-array v4, v2, [B

    .line 653
    sget-object v2, Lorg/eclipse/jgit/dircache/DirCache;->SIG_DIRC:[B

    array-length v5, v2

    invoke-static {v2, v3, v4, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 654
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->getVersionCode()I

    move-result v2

    const/4 v5, 0x4

    invoke-static {v4, v5, v2}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 655
    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    const/16 v6, 0x8

    invoke-static {v4, v6, v2}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    const/16 v2, 0xc

    .line 656
    invoke-virtual {v1, v4, v3, v2}, Ljava/security/DigestOutputStream;->write([BII)V

    .line 661
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->myLock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    if-eqz v2, :cond_7b

    .line 666
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->createCommitSnapshot()V

    .line 667
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->myLock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getCommitSnapshot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 668
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModifiedInstant()Ljava/time/Instant;

    move-result-object v2

    goto :goto_7d

    .line 671
    :cond_7b
    sget-object v2, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    :goto_7d
    move-object v7, v2

    .line 676
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-eqz v2, :cond_85

    const/4 v2, 0x1

    move v8, v2

    goto :goto_86

    :cond_85
    move v8, v3

    .line 678
    :goto_86
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->repository:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v2, :cond_91

    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    if-lez v2, :cond_91

    .line 679
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCache;->updateSmudgedEntries()V

    :cond_91
    move v2, v3

    .line 681
    :goto_92
    iget v9, p0, Lorg/eclipse/jgit/dircache/DirCache;->entryCnt:I

    const/4 v10, 0x0

    if-lt v2, v9, :cond_d2

    if-eqz v8, :cond_c5

    .line 692
    new-instance v2, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;

    const/high16 v7, 0x500000

    invoke-direct {v2, p1, v7}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;-><init>(Ljava/io/File;I)V

    .line 694
    :try_start_a0
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    invoke-virtual {p1, v4, v2}, Lorg/eclipse/jgit/dircache/DirCacheTree;->write([BLjava/io/OutputStream;)V

    .line 695
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->close()V

    const p1, 0x54524545

    .line 697
    invoke-static {v4, v3, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 698
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->length()J

    move-result-wide v7

    long-to-int p1, v7

    invoke-static {v4, v5, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 699
    invoke-virtual {v1, v4, v3, v6}, Ljava/security/DigestOutputStream;->write([BII)V

    .line 700
    invoke-virtual {v2, v1, v10}, Lorg/eclipse/jgit/util/TemporaryBuffer;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_bc
    .catchall {:try_start_a0 .. :try_end_bc} :catchall_c0

    .line 702
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    goto :goto_c5

    :catchall_c0
    move-exception p1

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    .line 703
    throw p1

    .line 705
    :cond_c5
    :goto_c5
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache;->writeIndexChecksum:[B

    .line 706
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 707
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    return-void

    .line 682
    :cond_d2
    iget-object v9, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v9, v9, v2

    .line 683
    invoke-virtual {v9, v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->mightBeRacilyClean(Ljava/time/Instant;)Z

    move-result v11

    if-eqz v11, :cond_df

    .line 684
    invoke-virtual {v9}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->smudgeRacilyClean()V

    .line 686
    :cond_df
    iget-object v11, p0, Lorg/eclipse/jgit/dircache/DirCache;->version:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    if-nez v2, :cond_e4

    goto :goto_ea

    :cond_e4
    iget-object v10, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    add-int/lit8 v12, v2, -0x1

    aget-object v10, v10, v12

    :goto_ea
    invoke-virtual {v9, v1, v11, v10}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->write(Ljava/io/OutputStream;Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_92

    :cond_f0
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_34
.end method

.method public writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/UnmergedPathException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 958
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/dircache/DirCache;->getCacheTree(Z)Lorg/eclipse/jgit/dircache/DirCacheTree;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCache;->sortedEntries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, p1}, Lorg/eclipse/jgit/dircache/DirCacheTree;->writeTree([Lorg/eclipse/jgit/dircache/DirCacheEntry;IILorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.dircache.DirCache.DirCacheConfig (org.eclipse.jgit.dircache.DirCache$DirCacheConfig)
.class Lorg/eclipse/jgit/dircache/DirCache$DirCacheConfig;
.super Ljava/lang/Object;
.source "DirCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/dircache/DirCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DirCacheConfig"
.end annotation


# instance fields
.field private final indexVersion:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 9

    .line 1074
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "manyFiles"

    const/4 v1, 0x0

    const-string v2, "feature"

    .line 1075
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    .line 1078
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->values()[Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    move-result-object v2

    const-string v3, "index"

    const/4 v4, 0x0

    const-string v5, "version"

    if-eqz v0, :cond_1a

    .line 1081
    sget-object v0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_PATHCOMPRESS:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    goto :goto_1c

    .line 1082
    :cond_1a
    sget-object v0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_EXTENDED:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    :goto_1c
    move-object v6, v0

    move-object v1, p1

    .line 1078
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/lib/Config;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheConfig;->indexVersion:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    return-void
.end method


# virtual methods
.method public getIndexVersion()Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;
    .registers 2

    .line 1086
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheConfig;->indexVersion:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    return-object v0
.end method

###### Class org.eclipse.jgit.dircache.DirCache.DirCacheVersion (org.eclipse.jgit.dircache.DirCache$DirCacheVersion)
.class final enum Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;
.super Ljava/lang/Enum;
.source "DirCache.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$ConfigEnum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/dircache/DirCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "DirCacheVersion"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;",
        ">;",
        "Lorg/eclipse/jgit/lib/Config$ConfigEnum;"
    }
.end annotation


# static fields
.field public static final enum DIRC_VERSION_EXTENDED:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

.field public static final enum DIRC_VERSION_MINIMUM:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

.field public static final enum DIRC_VERSION_PATHCOMPRESS:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;


# instance fields
.field private final version:I


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 1021
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    const-string v1, "DIRC_VERSION_MINIMUM"

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 1022
    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_MINIMUM:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    .line 1023
    new-instance v1, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    const-string v4, "DIRC_VERSION_EXTENDED"

    const/4 v5, 0x1

    const/4 v6, 0x3

    .line 1024
    invoke-direct {v1, v4, v5, v6}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_EXTENDED:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    .line 1025
    new-instance v4, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    const-string v7, "DIRC_VERSION_PATHCOMPRESS"

    const/4 v8, 0x4

    .line 1034
    invoke-direct {v4, v7, v3, v8}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_PATHCOMPRESS:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    new-array v6, v6, [Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    aput-object v0, v6, v2

    aput-object v1, v6, v5

    aput-object v4, v6, v3

    .line 1019
    sput-object v6, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->ENUM$VALUES:[Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1038
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1039
    iput p3, p0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->version:I

    return-void
.end method

.method public static fromInt(I)Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;
    .registers 6

    .line 1061
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->values()[Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-lt v2, v1, :cond_a

    const/4 p0, 0x0

    return-object p0

    :cond_a
    aget-object v3, v0, v2

    .line 1062
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->getVersionCode()I

    move-result v4

    if-ne p0, v4, :cond_13

    return-object v3

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_6
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->ENUM$VALUES:[Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getVersionCode()I
    .registers 2

    .line 1043
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->version:I

    return v0
.end method

.method public matchConfigValue(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 1054
    :try_start_1
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->version:I

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_7} :catch_b

    if-ne v1, p1, :cond_b

    const/4 p1, 0x1

    return p1

    :catch_b
    :cond_b
    return v0
.end method

.method public toConfigValue()Ljava/lang/String;
    .registers 2

    .line 1048
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->version:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.dircache.DirCache$$ExternalSyntheticLambda0 (org.eclipse.jgit.dircache.DirCache$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/dircache/DirCache$$ExternalSyntheticLambda0;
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

    check-cast p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    check-cast p2, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/dircache/DirCache;->lambda$0(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/dircache/DirCacheEntry;)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.dircache.DirCache$$ExternalSyntheticLambda1 (org.eclipse.jgit.dircache.DirCache$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/dircache/DirCache$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$SectionParser;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/eclipse/jgit/dircache/DirCache$DirCacheConfig;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/dircache/DirCache$DirCacheConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method
