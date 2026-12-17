###### Class org.eclipse.jgit.internal.storage.file.FileSnapshot (org.eclipse.jgit.internal.storage.file.FileSnapshot)
.class public Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
.super Ljava/lang/Object;
.source "FileSnapshot.java"


# static fields
.field public static final DIRTY:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

.field private static final LOG:Lorg/slf4j/Logger;

.field public static final MISSING_FILE:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

.field private static final MISSING_FILEKEY:Ljava/lang/Object;

.field public static final UNKNOWN_SIZE:J = -0x1L

.field private static final UNKNOWN_TIME:Ljava/time/Instant;

.field private static final dateFmt:Ljava/time/format/DateTimeFormatter;


# instance fields
.field private cannotBeRacilyClean:Z

.field private delta:J

.field private final file:Ljava/io/File;

.field private final fileKey:Ljava/lang/Object;

.field private fileKeyChanged:Z

.field private fileStoreAttributeCache:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

.field private final lastModified:Ljava/time/Instant;

.field private lastModifiedChanged:Z

.field private volatile lastRead:Ljava/time/Instant;

.field private racyThreshold:J

.field private final size:J

.field private sizeChanged:Z

.field private useConfig:Z

.field private wasRacyClean:Z


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 52
    const-class v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 51
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    const-wide/16 v0, -0x1

    .line 60
    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v4

    sput-object v4, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->UNKNOWN_TIME:Ljava/time/Instant;

    .line 62
    new-instance v11, Ljava/lang/Object;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    sput-object v11, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILEKEY:Ljava/lang/Object;

    const-string v0, "yyyy-MM-dd HH:mm:ss.nnnnnnnnn"

    .line 65
    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    .line 66
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/format/DateTimeFormatter;->withLocale(Ljava/util/Locale;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/format/DateTimeFormatter;->withZone(Ljava/time/ZoneId;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    .line 64
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->dateFmt:Ljava/time/format/DateTimeFormatter;

    .line 75
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    const-wide/16 v5, -0x1

    .line 76
    sget-object v7, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    move-object v2, v0

    move-object v3, v4

    move-object v8, v11

    .line 75
    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;-><init>(Ljava/time/Instant;Ljava/time/Instant;JLjava/time/Duration;Ljava/lang/Object;)V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->DIRTY:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 85
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot$1;

    .line 86
    sget-object v6, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    sget-object v7, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v8, 0x0

    sget-object v10, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    move-object v5, v0

    .line 85
    invoke-direct/range {v5 .. v11}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot$1;-><init>(Ljava/time/Instant;Ljava/time/Instant;JLjava/time/Duration;Ljava/lang/Object;)V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILE:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-void
.end method

.method protected constructor <init>(Ljava/io/File;)V
    .registers 3

    const/4 v0, 0x1

    .line 213
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;-><init>(Ljava/io/File;Z)V

    return-void
.end method

.method protected constructor <init>(Ljava/io/File;Z)V
    .registers 10

    .line 228
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 229
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->file:Ljava/io/File;

    .line 230
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastRead:Ljava/time/Instant;

    .line 231
    iput-boolean p2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->useConfig:Z

    const-wide/16 v0, 0x0

    .line 234
    :try_start_f
    sget-object p2, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/util/FS;->fileAttributes(Ljava/io/File;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object p2
    :try_end_15
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_f .. :try_end_15} :catch_74
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_15} :catch_5f

    .line 247
    invoke-interface {p2}, Ljava/nio/file/attribute/BasicFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    .line 248
    invoke-interface {p2}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    .line 249
    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->getFileKey(Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKey:Ljava/lang/Object;

    .line 250
    sget-object v3, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v3}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v4

    if-eqz v4, :cond_5e

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    .line 252
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->dateFmt:Ljava/time/format/DateTimeFormatter;

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastRead:Ljava/time/Instant;

    invoke-virtual {p1, v5}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const/4 v5, 0x2

    .line 253
    invoke-virtual {p1, v0}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v5

    const/4 p1, 0x3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, p1

    const/4 p1, 0x4

    .line 254
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v4, p1

    const-string p1, "file={}, create new FileSnapshot: lastRead={}, lastModified={}, size={}, fileKey={}"

    .line 251
    invoke-interface {v3, p1, v4}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5e
    return-void

    :catch_5f
    move-exception p1

    .line 241
    sget-object p2, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 242
    sget-object p1, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    .line 243
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    .line 244
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILEKEY:Ljava/lang/Object;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKey:Ljava/lang/Object;

    return-void

    .line 236
    :catch_74
    sget-object p1, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    .line 237
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    .line 238
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILEKEY:Ljava/lang/Object;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKey:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Ljava/time/Instant;Ljava/time/Instant;JLjava/time/Duration;Ljava/lang/Object;)V
    .registers 8

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 272
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->file:Ljava/io/File;

    .line 273
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastRead:Ljava/time/Instant;

    .line 274
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    .line 275
    new-instance p1, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    .line 276
    invoke-direct {p1, p5}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;-><init>(Ljava/time/Duration;)V

    .line 275
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileStoreAttributeCache:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    .line 277
    iput-wide p3, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    .line 278
    iput-object p6, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKey:Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Ljava/time/Instant;Ljava/time/Instant;JLjava/time/Duration;Ljava/lang/Object;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)V
    .registers 8

    .line 270
    invoke-direct/range {p0 .. p6}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;-><init>(Ljava/time/Instant;Ljava/time/Instant;JLjava/time/Duration;Ljava/lang/Object;)V

    return-void
.end method

.method private fileStoreAttributeCache()Lorg/eclipse/jgit/util/FS$FileStoreAttributes;
    .registers 2

    .line 572
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileStoreAttributeCache:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    if-nez v0, :cond_1b

    .line 573
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->useConfig:Z

    if-eqz v0, :cond_17

    .line 574
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-interface {v0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/util/FS;->getFileStoreAttributes(Ljava/nio/file/Path;)Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    move-result-object v0

    goto :goto_19

    .line 575
    :cond_17
    sget-object v0, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_FILESTORE_ATTRIBUTES:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    .line 573
    :goto_19
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileStoreAttributeCache:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    .line 577
    :cond_1b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileStoreAttributeCache:Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    return-object v0
.end method

.method private getEffectiveRacyThreshold()J
    .registers 6

    .line 507
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileStoreAttributeCache()Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    move-result-object v0

    .line 508
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getFsTimestampResolution()Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toNanos()J

    move-result-wide v0

    .line 509
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileStoreAttributeCache()Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    move-result-object v2

    .line 510
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getMinimalRacyInterval()Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Duration;->toNanos()J

    move-result-wide v2

    .line 511
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/32 v2, 0x5f5e100

    cmp-long v2, v0, v2

    const-wide/16 v3, 0x5

    mul-long/2addr v0, v3

    if-gez v2, :cond_29

    const-wide/16 v2, 0x2

    goto :goto_2b

    :cond_29
    const-wide/16 v2, 0x4

    .line 513
    :goto_2b
    div-long/2addr v0, v2

    return-wide v0
.end method

.method private static getFileKey(Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/lang/Object;
    .registers 1

    .line 124
    invoke-interface {p0}, Ljava/nio/file/attribute/BasicFileAttributes;->fileKey()Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_8

    .line 125
    sget-object p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILEKEY:Ljava/lang/Object;

    :cond_8
    return-object p0
.end method

.method private isFileKeyChanged(Ljava/lang/Object;)Z
    .registers 8

    .line 553
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILEKEY:Ljava/lang/Object;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p1, v0, :cond_10

    .line 554
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKey:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    move v0, v1

    goto :goto_11

    :cond_10
    move v0, v2

    :goto_11
    if-eqz v0, :cond_28

    .line 556
    sget-object v3, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    .line 557
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->file:Ljava/io/File;

    aput-object v5, v4, v2

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKey:Ljava/lang/Object;

    aput-object v2, v4, v1

    const/4 v1, 0x2

    aput-object p1, v4, v1

    const-string p1, "file={}, FileKey changed from {} to {}"

    .line 556
    invoke-interface {v3, p1, v4}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_28
    return v0
.end method

.method private isModified(Ljava/time/Instant;)Z
    .registers 7

    .line 519
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    invoke-virtual {v0, p1}, Ljava/time/Instant;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModifiedChanged:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_33

    .line 521
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v3

    if-eqz v3, :cond_32

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    .line 524
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->file:Ljava/io/File;

    aput-object v4, v3, v2

    sget-object v2, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->dateFmt:Ljava/time/format/DateTimeFormatter;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    invoke-virtual {v2, v4}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    const/4 v4, 0x2

    .line 525
    invoke-virtual {v2, p1}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    const-string p1, "file={}, lastModified changed from {} to {}"

    .line 522
    invoke-interface {v0, p1, v3}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_32
    return v1

    .line 533
    :cond_33
    iget-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->cannotBeRacilyClean:Z

    if-eqz p1, :cond_41

    .line 534
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    const-string v0, "file={}, cannot be racily clean"

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->file:Ljava/io/File;

    invoke-interface {p1, v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    return v2

    .line 537
    :cond_41
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastRead:Ljava/time/Instant;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isRacyClean(Ljava/time/Instant;)Z

    move-result p1

    if-nez p1, :cond_53

    .line 541
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    const-string v0, "file={}, is unmodified"

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->file:Ljava/io/File;

    invoke-interface {p1, v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    return v2

    .line 548
    :cond_53
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    const-string v0, "file={}, is racily clean"

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->file:Ljava/io/File;

    invoke-interface {p1, v0, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    return v1
.end method

.method private isRacyClean(Ljava/time/Instant;)Z
    .registers 7

    .line 493
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->getEffectiveRacyThreshold()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->racyThreshold:J

    .line 494
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    invoke-static {v0, p1}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toNanos()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->delta:J

    .line 495
    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->racyThreshold:J

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gtz v0, :cond_1c

    move v0, v1

    goto :goto_1d

    :cond_1c
    move v0, v2

    :goto_1d
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->wasRacyClean:Z

    .line 496
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v3

    if-eqz v3, :cond_5f

    const/4 v3, 0x6

    new-array v3, v3, [Ljava/lang/Object;

    .line 499
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->file:Ljava/io/File;

    aput-object v4, v3, v2

    iget-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->wasRacyClean:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v3, v1

    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->dateFmt:Ljava/time/format/DateTimeFormatter;

    invoke-virtual {v1, p1}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x2

    aput-object p1, v3, v2

    .line 500
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    invoke-virtual {v1, p1}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x3

    aput-object p1, v3, v1

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->delta:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v1, 0x4

    aput-object p1, v3, v1

    .line 501
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->racyThreshold:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v1, 0x5

    aput-object p1, v3, v1

    const-string p1, "file={}, isRacyClean={}, read={}, lastModified={}, delta={} ns, racy<={} ns"

    .line 497
    invoke-interface {v0, p1, v3}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 503
    :cond_5f
    iget-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->wasRacyClean:Z

    return p1
.end method

.method private isSizeChanged(J)Z
    .registers 10

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    .line 563
    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    cmp-long v0, p1, v3

    if-eqz v0, :cond_10

    move v0, v1

    goto :goto_11

    :cond_10
    move v0, v2

    :goto_11
    if-eqz v0, :cond_30

    .line 565
    sget-object v3, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    .line 566
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->file:Ljava/io/File;

    aput-object v5, v4, v2

    iget-wide v5, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v4, v1

    const/4 v1, 0x2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v4, v1

    const-string p1, "file={}, size changed from {} to {} bytes"

    .line 565
    invoke-interface {v3, p1, v4}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_30
    return v0
.end method

.method public static save(J)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
    .registers 10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 146
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    .line 147
    new-instance v7, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v2

    const-wide/16 v3, -0x1

    .line 148
    sget-object v5, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_TIMESTAMP_RESOLUTION:Ljava/time/Duration;

    sget-object v6, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILEKEY:Ljava/lang/Object;

    move-object v0, v7

    .line 147
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;-><init>(Ljava/time/Instant;Ljava/time/Instant;JLjava/time/Duration;Ljava/lang/Object;)V

    return-object v7
.end method

.method public static save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
    .registers 2

    .line 104
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public static save(Ljava/time/Instant;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
    .registers 9

    .line 167
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    .line 168
    new-instance v7, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    const-wide/16 v3, -0x1

    .line 169
    sget-object v5, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->FALLBACK_TIMESTAMP_RESOLUTION:Ljava/time/Duration;

    sget-object v6, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILEKEY:Ljava/lang/Object;

    move-object v0, v7

    move-object v2, p0

    .line 168
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;-><init>(Ljava/time/Instant;Ljava/time/Instant;JLjava/time/Duration;Ljava/lang/Object;)V

    return-object v7
.end method

.method public static saveNoConfig(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
    .registers 3

    .line 120
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;-><init>(Ljava/io/File;Z)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 416
    :cond_8
    instance-of v1, p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    if-nez v1, :cond_d

    return v0

    .line 419
    :cond_d
    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 420
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->equals(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)Z

    move-result p1

    return p1
.end method

.method public equals(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)Z
    .registers 11

    .line 402
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_16

    iget-wide v7, p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    cmp-long v2, v7, v2

    if-eqz v2, :cond_16

    cmp-long v0, v0, v7

    if-eqz v0, :cond_16

    move v0, v5

    goto :goto_17

    :cond_16
    move v0, v6

    .line 403
    :goto_17
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    iget-object v2, p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    invoke-virtual {v1, v2}, Ljava/time/Instant;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    if-eqz v0, :cond_2e

    .line 404
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKey:Ljava/lang/Object;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKey:Ljava/lang/Object;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    return v6

    :cond_2e
    return v5
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 426
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    aput-object v2, v0, v1

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKey:Ljava/lang/Object;

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isModified(Ljava/io/File;)Z
    .registers 7

    const-wide/16 v0, 0x0

    .line 320
    :try_start_2
    sget-object v2, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/util/FS;->fileAttributes(Ljava/io/File;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object p1

    .line 321
    invoke-interface {p1}, Ljava/nio/file/attribute/BasicFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v2

    .line 322
    invoke-interface {p1}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v3

    .line 323
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->getFileKey(Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/lang/Object;

    move-result-object p1
    :try_end_18
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_2 .. :try_end_18} :catch_29
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_18} :catch_1a

    move-wide v0, v3

    goto :goto_2d

    :catch_1a
    move-exception p1

    .line 329
    sget-object v2, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 330
    sget-object v2, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    .line 332
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILEKEY:Ljava/lang/Object;

    goto :goto_2d

    .line 325
    :catch_29
    sget-object v2, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    .line 327
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILEKEY:Ljava/lang/Object;

    .line 334
    :goto_2d
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isSizeChanged(J)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->sizeChanged:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_37

    return v1

    .line 338
    :cond_37
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isFileKeyChanged(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKeyChanged:Z

    if-eqz p1, :cond_40

    return v1

    .line 342
    :cond_40
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/time/Instant;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModifiedChanged:Z

    if-eqz p1, :cond_49

    return v1

    :cond_49
    const/4 p1, 0x0

    return p1
.end method

.method public lastDelta()J
    .registers 3

    .line 466
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->delta:J

    return-wide v0
.end method

.method public lastModified()J
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 289
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    return-wide v0
.end method

.method public lastModifiedInstant()Ljava/time/Instant;
    .registers 2

    .line 298
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    return-object v0
.end method

.method public lastRacyThreshold()J
    .registers 3

    .line 474
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->racyThreshold:J

    return-wide v0
.end method

.method public setClean(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)V
    .registers 3

    .line 372
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastRead:Ljava/time/Instant;

    .line 373
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isRacyClean(Ljava/time/Instant;)Z

    move-result v0

    if-nez v0, :cond_b

    const/4 v0, 0x1

    .line 374
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->cannotBeRacilyClean:Z

    .line 376
    :cond_b
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastRead:Ljava/time/Instant;

    return-void
.end method

.method public size()J
    .registers 3

    .line 305
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 481
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->DIRTY:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    if-ne p0, v0, :cond_7

    const-string v0, "DIRTY"

    return-object v0

    .line 484
    :cond_7
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILE:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    if-ne p0, v0, :cond_e

    const-string v0, "MISSING_FILE"

    return-object v0

    .line 487
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FileSnapshot[modified: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->dateFmt:Ljava/time/format/DateTimeFormatter;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModified:Ljava/time/Instant;

    invoke-virtual {v1, v2}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", read: "

    .line 488
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastRead:Ljava/time/Instant;

    invoke-virtual {v1, v2}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fileKey: "

    .line 489
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKey:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 487
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public waitUntilNotRacy()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 386
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileStoreAttributeCache()Lorg/eclipse/jgit/util/FS$FileStoreAttributes;

    move-result-object v0

    .line 387
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS$FileStoreAttributes;->getFsTimestampResolution()Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toNanos()J

    move-result-wide v0

    .line 388
    :goto_c
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isRacyClean(Ljava/time/Instant;)Z

    move-result v2

    if-nez v2, :cond_17

    return-void

    .line 389
    :cond_17
    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    goto :goto_c
.end method

.method wasFileKeyChanged()Z
    .registers 2

    .line 442
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->fileKeyChanged:Z

    return v0
.end method

.method wasLastModifiedChanged()Z
    .registers 2

    .line 450
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->lastModifiedChanged:Z

    return v0
.end method

.method wasLastModifiedRacilyClean()Z
    .registers 2

    .line 458
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->wasRacyClean:Z

    return v0
.end method

.method wasSizeChanged()Z
    .registers 2

    .line 434
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->sizeChanged:Z

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileSnapshot.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.FileSnapshot$1)
.class Lorg/eclipse/jgit/internal/storage/file/FileSnapshot$1;
.super Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
.source "FileSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/time/Instant;Ljava/time/Instant;JLjava/time/Duration;Ljava/lang/Object;)V
    .registers 15

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    .line 85
    invoke-direct/range {v0 .. v7}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;-><init>(Ljava/time/Instant;Ljava/time/Instant;JLjava/time/Duration;Ljava/lang/Object;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)V

    return-void
.end method


# virtual methods
.method public isModified(Ljava/io/File;)Z
    .registers 3

    .line 89
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/FS;->exists(Ljava/io/File;)Z

    move-result p1

    return p1
.end method
