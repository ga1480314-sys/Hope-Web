###### Class org.eclipse.jgit.storage.pack.PackConfig (org.eclipse.jgit.storage.pack.PackConfig)
.class public Lorg/eclipse/jgit/storage/pack/PackConfig;
.super Ljava/lang/Object;
.source "PackConfig.java"


# static fields
.field public static final DEFAULT_BIG_FILE_THRESHOLD:I = 0x3200000

.field public static final DEFAULT_BITMAP_CONTIGUOUS_COMMIT_COUNT:I = 0x64

.field public static final DEFAULT_BITMAP_DISTANT_COMMIT_SPAN:I = 0x1388

.field public static final DEFAULT_BITMAP_EXCESSIVE_BRANCH_COUNT:I = 0x64

.field public static final DEFAULT_BITMAP_INACTIVE_BRANCH_AGE_IN_DAYS:I = 0x5a

.field public static final DEFAULT_BITMAP_RECENT_COMMIT_COUNT:I = 0x4e20

.field public static final DEFAULT_BITMAP_RECENT_COMMIT_SPAN:I = 0x64

.field public static final DEFAULT_BUILD_BITMAPS:Z = true

.field public static final DEFAULT_DELTA_BASE_AS_OFFSET:Z = false

.field public static final DEFAULT_DELTA_CACHE_LIMIT:I = 0x64

.field public static final DEFAULT_DELTA_CACHE_SIZE:J = 0x3200000L

.field public static final DEFAULT_DELTA_COMPRESS:Z = true

.field public static final DEFAULT_DELTA_SEARCH_WINDOW_SIZE:I = 0xa

.field public static final DEFAULT_INDEX_VERSION:I = 0x2

.field public static final DEFAULT_MAX_DELTA_DEPTH:I = 0x32

.field public static final DEFAULT_MINSIZE_PREVENT_RACY_PACK:J = 0x6400000L

.field public static final DEFAULT_PRESERVE_OLD_PACKS:Z = false

.field public static final DEFAULT_PRUNE_PRESERVED:Z = false

.field public static final DEFAULT_REUSE_DELTAS:Z = true

.field public static final DEFAULT_REUSE_OBJECTS:Z = true

.field public static final DEFAULT_SEARCH_FOR_REUSE_TIMEOUT:Ljava/time/Duration;

.field public static final DEFAULT_WAIT_PREVENT_RACY_PACK:Z = false

.field private static final MB:I = 0x100000


# instance fields
.field private bigFileThreshold:I

.field private bitmapContiguousCommitCount:I

.field private bitmapDistantCommitSpan:I

.field private bitmapExcessiveBranchCount:I

.field private bitmapInactiveBranchAgeInDays:I

.field private bitmapRecentCommitCount:I

.field private bitmapRecentCommitSpan:I

.field private buildBitmaps:Z

.field private compressionLevel:I

.field private cutDeltaChains:Z

.field private deltaBaseAsOffset:Z

.field private deltaCacheLimit:I

.field private deltaCacheSize:J

.field private deltaCompress:Z

.field private deltaSearchMemoryLimit:J

.field private deltaSearchWindowSize:I

.field private executor:Ljava/util/concurrent/Executor;

.field private indexVersion:I

.field private maxDeltaDepth:I

.field private minSizePreventRacyPack:J

.field private preserveOldPacks:Z

.field private prunePreserved:Z

.field private reuseDeltas:Z

.field private reuseObjects:Z

.field private searchForReuseTimeout:Ljava/time/Duration;

.field private singlePack:Z

.field private threads:I

.field private waitPreventRacyPack:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide/32 v0, 0x7fffffff

    .line 236
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    .line 235
    sput-object v0, Lorg/eclipse/jgit/storage/pack/PackConfig;->DEFAULT_SEARCH_FOR_REUSE_TIMEOUT:Ljava/time/Duration;

    return-void
.end method

.method public constructor <init>()V
    .registers 6

    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 238
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->compressionLevel:I

    const/4 v0, 0x1

    .line 240
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseDeltas:Z

    .line 242
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseObjects:Z

    const/4 v1, 0x0

    .line 244
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->preserveOldPacks:Z

    .line 246
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->prunePreserved:Z

    .line 248
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaBaseAsOffset:Z

    .line 250
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCompress:Z

    const/16 v2, 0x32

    .line 252
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->maxDeltaDepth:I

    const/16 v2, 0xa

    .line 254
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchWindowSize:I

    const-wide/32 v2, 0x3200000

    .line 258
    iput-wide v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheSize:J

    const/16 v2, 0x64

    .line 260
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheLimit:I

    const/high16 v3, 0x3200000

    .line 262
    iput v3, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bigFileThreshold:I

    .line 264
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->waitPreventRacyPack:Z

    const-wide/32 v3, 0x6400000

    .line 266
    iput-wide v3, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->minSizePreventRacyPack:J

    const/4 v1, 0x2

    .line 272
    iput v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->indexVersion:I

    .line 274
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->buildBitmaps:Z

    .line 276
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapContiguousCommitCount:I

    const/16 v0, 0x4e20

    .line 278
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitCount:I

    .line 280
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitSpan:I

    const/16 v0, 0x1388

    .line 282
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapDistantCommitSpan:I

    .line 284
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapExcessiveBranchCount:I

    const/16 v0, 0x5a

    .line 286
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapInactiveBranchAgeInDays:I

    .line 288
    sget-object v0, Lorg/eclipse/jgit/storage/pack/PackConfig;->DEFAULT_SEARCH_FOR_REUSE_TIMEOUT:Ljava/time/Duration;

    iput-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->searchForReuseTimeout:Ljava/time/Duration;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 7

    .line 322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 238
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->compressionLevel:I

    const/4 v0, 0x1

    .line 240
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseDeltas:Z

    .line 242
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseObjects:Z

    const/4 v1, 0x0

    .line 244
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->preserveOldPacks:Z

    .line 246
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->prunePreserved:Z

    .line 248
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaBaseAsOffset:Z

    .line 250
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCompress:Z

    const/16 v2, 0x32

    .line 252
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->maxDeltaDepth:I

    const/16 v2, 0xa

    .line 254
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchWindowSize:I

    const-wide/32 v2, 0x3200000

    .line 258
    iput-wide v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheSize:J

    const/16 v2, 0x64

    .line 260
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheLimit:I

    const/high16 v3, 0x3200000

    .line 262
    iput v3, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bigFileThreshold:I

    .line 264
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->waitPreventRacyPack:Z

    const-wide/32 v3, 0x6400000

    .line 266
    iput-wide v3, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->minSizePreventRacyPack:J

    const/4 v1, 0x2

    .line 272
    iput v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->indexVersion:I

    .line 274
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->buildBitmaps:Z

    .line 276
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapContiguousCommitCount:I

    const/16 v0, 0x4e20

    .line 278
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitCount:I

    .line 280
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitSpan:I

    const/16 v0, 0x1388

    .line 282
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapDistantCommitSpan:I

    .line 284
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapExcessiveBranchCount:I

    const/16 v0, 0x5a

    .line 286
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapInactiveBranchAgeInDays:I

    .line 288
    sget-object v0, Lorg/eclipse/jgit/storage/pack/PackConfig;->DEFAULT_SEARCH_FOR_REUSE_TIMEOUT:Ljava/time/Duration;

    iput-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->searchForReuseTimeout:Ljava/time/Duration;

    .line 323
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->fromConfig(Lorg/eclipse/jgit/lib/Config;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 7

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 238
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->compressionLevel:I

    const/4 v0, 0x1

    .line 240
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseDeltas:Z

    .line 242
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseObjects:Z

    const/4 v1, 0x0

    .line 244
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->preserveOldPacks:Z

    .line 246
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->prunePreserved:Z

    .line 248
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaBaseAsOffset:Z

    .line 250
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCompress:Z

    const/16 v2, 0x32

    .line 252
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->maxDeltaDepth:I

    const/16 v2, 0xa

    .line 254
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchWindowSize:I

    const-wide/32 v2, 0x3200000

    .line 258
    iput-wide v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheSize:J

    const/16 v2, 0x64

    .line 260
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheLimit:I

    const/high16 v3, 0x3200000

    .line 262
    iput v3, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bigFileThreshold:I

    .line 264
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->waitPreventRacyPack:Z

    const-wide/32 v3, 0x6400000

    .line 266
    iput-wide v3, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->minSizePreventRacyPack:J

    const/4 v1, 0x2

    .line 272
    iput v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->indexVersion:I

    .line 274
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->buildBitmaps:Z

    .line 276
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapContiguousCommitCount:I

    const/16 v0, 0x4e20

    .line 278
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitCount:I

    .line 280
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitSpan:I

    const/16 v0, 0x1388

    .line 282
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapDistantCommitSpan:I

    .line 284
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapExcessiveBranchCount:I

    const/16 v0, 0x5a

    .line 286
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapInactiveBranchAgeInDays:I

    .line 288
    sget-object v0, Lorg/eclipse/jgit/storage/pack/PackConfig;->DEFAULT_SEARCH_FOR_REUSE_TIMEOUT:Ljava/time/Duration;

    iput-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->searchForReuseTimeout:Ljava/time/Duration;

    .line 310
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->fromConfig(Lorg/eclipse/jgit/lib/Config;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/storage/pack/PackConfig;)V
    .registers 7

    .line 332
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 238
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->compressionLevel:I

    const/4 v0, 0x1

    .line 240
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseDeltas:Z

    .line 242
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseObjects:Z

    const/4 v1, 0x0

    .line 244
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->preserveOldPacks:Z

    .line 246
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->prunePreserved:Z

    .line 248
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaBaseAsOffset:Z

    .line 250
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCompress:Z

    const/16 v2, 0x32

    .line 252
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->maxDeltaDepth:I

    const/16 v2, 0xa

    .line 254
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchWindowSize:I

    const-wide/32 v2, 0x3200000

    .line 258
    iput-wide v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheSize:J

    const/16 v2, 0x64

    .line 260
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheLimit:I

    const/high16 v3, 0x3200000

    .line 262
    iput v3, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bigFileThreshold:I

    .line 264
    iput-boolean v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->waitPreventRacyPack:Z

    const-wide/32 v3, 0x6400000

    .line 266
    iput-wide v3, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->minSizePreventRacyPack:J

    const/4 v1, 0x2

    .line 272
    iput v1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->indexVersion:I

    .line 274
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->buildBitmaps:Z

    .line 276
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapContiguousCommitCount:I

    const/16 v0, 0x4e20

    .line 278
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitCount:I

    .line 280
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitSpan:I

    const/16 v0, 0x1388

    .line 282
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapDistantCommitSpan:I

    .line 284
    iput v2, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapExcessiveBranchCount:I

    const/16 v0, 0x5a

    .line 286
    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapInactiveBranchAgeInDays:I

    .line 288
    sget-object v0, Lorg/eclipse/jgit/storage/pack/PackConfig;->DEFAULT_SEARCH_FOR_REUSE_TIMEOUT:Ljava/time/Duration;

    iput-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->searchForReuseTimeout:Ljava/time/Duration;

    .line 333
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->compressionLevel:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->compressionLevel:I

    .line 334
    iget-boolean v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseDeltas:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseDeltas:Z

    .line 335
    iget-boolean v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseObjects:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseObjects:Z

    .line 336
    iget-boolean v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->preserveOldPacks:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->preserveOldPacks:Z

    .line 337
    iget-boolean v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->prunePreserved:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->prunePreserved:Z

    .line 338
    iget-boolean v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaBaseAsOffset:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaBaseAsOffset:Z

    .line 339
    iget-boolean v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCompress:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCompress:Z

    .line 340
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->maxDeltaDepth:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->maxDeltaDepth:I

    .line 341
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchWindowSize:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchWindowSize:I

    .line 342
    iget-wide v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchMemoryLimit:J

    iput-wide v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchMemoryLimit:J

    .line 343
    iget-wide v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheSize:J

    iput-wide v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheSize:J

    .line 344
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheLimit:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheLimit:I

    .line 345
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->bigFileThreshold:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bigFileThreshold:I

    .line 346
    iget-boolean v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->waitPreventRacyPack:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->waitPreventRacyPack:Z

    .line 347
    iget-wide v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->minSizePreventRacyPack:J

    iput-wide v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->minSizePreventRacyPack:J

    .line 348
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->threads:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->threads:I

    .line 349
    iget-object v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->executor:Ljava/util/concurrent/Executor;

    iput-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->executor:Ljava/util/concurrent/Executor;

    .line 350
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->indexVersion:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->indexVersion:I

    .line 351
    iget-boolean v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->buildBitmaps:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->buildBitmaps:Z

    .line 352
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapContiguousCommitCount:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapContiguousCommitCount:I

    .line 353
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitCount:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitCount:I

    .line 354
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitSpan:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitSpan:I

    .line 355
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapDistantCommitSpan:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapDistantCommitSpan:I

    .line 356
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapExcessiveBranchCount:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapExcessiveBranchCount:I

    .line 357
    iget v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapInactiveBranchAgeInDays:I

    iput v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapInactiveBranchAgeInDays:I

    .line 358
    iget-boolean v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->cutDeltaChains:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->cutDeltaChains:Z

    .line 359
    iget-boolean v0, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->singlePack:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->singlePack:Z

    .line 360
    iget-object p1, p1, Lorg/eclipse/jgit/storage/pack/PackConfig;->searchForReuseTimeout:Ljava/time/Duration;

    iput-object p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->searchForReuseTimeout:Ljava/time/Duration;

    return-void
.end method


# virtual methods
.method public doWaitPreventRacyPack(J)Z
    .registers 5

    .line 797
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isWaitPreventRacyPack()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 798
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getMinSizePreventRacyPack()J

    move-result-wide v0

    cmp-long p1, p1, v0

    if-lez p1, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public fromConfig(Lorg/eclipse/jgit/lib/Config;)V
    .registers 12

    const-string v0, "depth"

    .line 1171
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getMaxDeltaDepth()I

    move-result v1

    const-string v2, "pack"

    .line 1170
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setMaxDeltaDepth(I)V

    const-string v0, "window"

    .line 1173
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaSearchWindowSize()I

    move-result v1

    .line 1172
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setDeltaSearchWindowSize(I)V

    const-string v0, "windowmemory"

    .line 1175
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaSearchMemoryLimit()J

    move-result-wide v3

    .line 1174
    invoke-virtual {p1, v2, v0, v3, v4}, Lorg/eclipse/jgit/lib/Config;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setDeltaSearchMemoryLimit(J)V

    const-string v0, "deltacachesize"

    .line 1177
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaCacheSize()J

    move-result-wide v3

    .line 1176
    invoke-virtual {p1, v2, v0, v3, v4}, Lorg/eclipse/jgit/lib/Config;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setDeltaCacheSize(J)V

    const-string v0, "deltacachelimit"

    .line 1179
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaCacheLimit()I

    move-result v1

    .line 1178
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setDeltaCacheLimit(I)V

    .line 1182
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getCompressionLevel()I

    move-result v0

    const-string v1, "core"

    const-string v3, "compression"

    .line 1181
    invoke-virtual {p1, v1, v3, v0}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 1180
    invoke-virtual {p1, v2, v3, v0}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setCompressionLevel(I)V

    const-string v0, "indexversion"

    .line 1185
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getIndexVersion()I

    move-result v3

    .line 1183
    invoke-virtual {p1, v2, v0, v3}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setIndexVersion(I)V

    const-string v0, "bigfilethreshold"

    .line 1187
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBigFileThreshold()I

    move-result v3

    .line 1186
    invoke-virtual {p1, v1, v0, v3}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setBigFileThreshold(I)V

    const-string v0, "threads"

    .line 1189
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getThreads()I

    move-result v1

    .line 1188
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setThreads(I)V

    const-string v0, "reusedeltas"

    .line 1193
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isReuseDeltas()Z

    move-result v1

    .line 1192
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setReuseDeltas(Z)V

    const-string v0, "reuseobjects"

    .line 1195
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isReuseObjects()Z

    move-result v1

    .line 1194
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setReuseObjects(Z)V

    const-string v0, "deltacompression"

    .line 1197
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isDeltaCompress()Z

    move-result v1

    .line 1196
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setDeltaCompress(Z)V

    const-string v0, "cutdeltachains"

    .line 1199
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getCutDeltaChains()Z

    move-result v1

    .line 1198
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setCutDeltaChains(Z)V

    const-string v0, "singlepack"

    .line 1202
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getSinglePack()Z

    move-result v1

    .line 1200
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setSinglePack(Z)V

    const-string v0, "buildbitmaps"

    .line 1204
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isBuildBitmaps()Z

    move-result v1

    .line 1203
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setBuildBitmaps(Z)V

    const-string v0, "bitmapcontiguouscommitcount"

    .line 1207
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapContiguousCommitCount()I

    move-result v1

    .line 1205
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setBitmapContiguousCommitCount(I)V

    .line 1210
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapRecentCommitCount()I

    move-result v0

    const-string v1, "bitmaprecentcommitspan"

    .line 1208
    invoke-virtual {p1, v2, v1, v0}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setBitmapRecentCommitCount(I)V

    .line 1213
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapRecentCommitSpan()I

    move-result v0

    .line 1211
    invoke-virtual {p1, v2, v1, v0}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setBitmapRecentCommitSpan(I)V

    const-string v0, "bitmapdistantcommitspan"

    .line 1216
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapDistantCommitSpan()I

    move-result v1

    .line 1214
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setBitmapDistantCommitSpan(I)V

    const-string v0, "bitmapexcessivebranchcount"

    .line 1219
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapExcessiveBranchCount()I

    move-result v1

    .line 1217
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setBitmapExcessiveBranchCount(I)V

    const-string v0, "bitmapinactivebranchageindays"

    .line 1222
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapInactiveBranchAgeInDays()I

    move-result v1

    .line 1220
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setBitmapInactiveBranchAgeInDays(I)V

    const-string v4, "pack"

    const/4 v5, 0x0

    const-string v6, "searchforreusetimeout"

    .line 1226
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getSearchForReuseTimeout()Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->getSeconds()J

    move-result-wide v7

    sget-object v9, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v3, p1

    .line 1223
    invoke-virtual/range {v3 .. v9}, Lorg/eclipse/jgit/lib/Config;->getTimeUnit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setSearchForReuseTimeout(Ljava/time/Duration;)V

    const-string v0, "waitpreventracypack"

    .line 1228
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isWaitPreventRacyPack()Z

    move-result v1

    .line 1227
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setWaitPreventRacyPack(Z)V

    const-string v0, "minsizepreventracypack"

    .line 1231
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getMinSizePreventRacyPack()J

    move-result-wide v3

    .line 1229
    invoke-virtual {p1, v2, v0, v3, v4}, Lorg/eclipse/jgit/lib/Config;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setMinSizePreventRacyPack(J)V

    return-void
.end method

.method public getBigFileThreshold()I
    .registers 2

    .line 756
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bigFileThreshold:I

    return v0
.end method

.method public getBitmapContiguousCommitCount()I
    .registers 2

    .line 988
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapContiguousCommitCount:I

    return v0
.end method

.method public getBitmapDistantCommitSpan()I
    .registers 2

    .line 1065
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapDistantCommitSpan:I

    return v0
.end method

.method public getBitmapExcessiveBranchCount()I
    .registers 2

    .line 1092
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapExcessiveBranchCount:I

    return v0
.end method

.method public getBitmapInactiveBranchAgeInDays()I
    .registers 2

    .line 1119
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapInactiveBranchAgeInDays:I

    return v0
.end method

.method public getBitmapRecentCommitCount()I
    .registers 2

    .line 1014
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitCount:I

    return v0
.end method

.method public getBitmapRecentCommitSpan()I
    .registers 2

    .line 1040
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitSpan:I

    return v0
.end method

.method public getCompressionLevel()I
    .registers 2

    .line 849
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->compressionLevel:I

    return v0
.end method

.method public getCutDeltaChains()Z
    .registers 2

    .line 578
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->cutDeltaChains:Z

    return v0
.end method

.method public getDeltaCacheLimit()I
    .registers 2

    .line 725
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheLimit:I

    return v0
.end method

.method public getDeltaCacheSize()J
    .registers 3

    .line 696
    iget-wide v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheSize:J

    return-wide v0
.end method

.method public getDeltaSearchMemoryLimit()J
    .registers 3

    .line 666
    iget-wide v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchMemoryLimit:J

    return-wide v0
.end method

.method public getDeltaSearchWindowSize()I
    .registers 2

    .line 635
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchWindowSize:I

    return v0
.end method

.method public getExecutor()Ljava/util/concurrent/Executor;
    .registers 2

    .line 904
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->executor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public getIndexVersion()I
    .registers 2

    .line 933
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->indexVersion:I

    return v0
.end method

.method public getMaxDeltaDepth()I
    .registers 2

    .line 550
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->maxDeltaDepth:I

    return v0
.end method

.method public getMinSizePreventRacyPack()J
    .registers 3

    .line 824
    iget-wide v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->minSizePreventRacyPack:J

    return-wide v0
.end method

.method public getSearchForReuseTimeout()Ljava/time/Duration;
    .registers 2

    .line 1131
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->searchForReuseTimeout:Ljava/time/Duration;

    return-object v0
.end method

.method public getSinglePack()Z
    .registers 2

    .line 607
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->singlePack:Z

    return v0
.end method

.method public getThreads()I
    .registers 2

    .line 874
    iget v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->threads:I

    return v0
.end method

.method public isBuildBitmaps()Z
    .registers 2

    .line 960
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->buildBitmaps:Z

    return v0
.end method

.method public isDeltaBaseAsOffset()Z
    .registers 2

    .line 493
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaBaseAsOffset:Z

    return v0
.end method

.method public isDeltaCompress()Z
    .registers 2

    .line 523
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCompress:Z

    return v0
.end method

.method public isPreserveOldPacks()Z
    .registers 2

    .line 433
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->preserveOldPacks:Z

    return v0
.end method

.method public isPrunePreserved()Z
    .registers 2

    .line 461
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->prunePreserved:Z

    return v0
.end method

.method public isReuseDeltas()Z
    .registers 2

    .line 371
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseDeltas:Z

    return v0
.end method

.method public isReuseObjects()Z
    .registers 2

    .line 404
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseObjects:Z

    return v0
.end method

.method public isWaitPreventRacyPack()Z
    .registers 2

    .line 780
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->waitPreventRacyPack:Z

    return v0
.end method

.method public setBigFileThreshold(I)V
    .registers 2

    .line 768
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bigFileThreshold:I

    return-void
.end method

.method public setBitmapContiguousCommitCount(I)V
    .registers 2

    .line 1001
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapContiguousCommitCount:I

    return-void
.end method

.method public setBitmapDistantCommitSpan(I)V
    .registers 2

    .line 1078
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapDistantCommitSpan:I

    return-void
.end method

.method public setBitmapExcessiveBranchCount(I)V
    .registers 2

    .line 1107
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapExcessiveBranchCount:I

    return-void
.end method

.method public setBitmapInactiveBranchAgeInDays(I)V
    .registers 2

    .line 1144
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapInactiveBranchAgeInDays:I

    return-void
.end method

.method public setBitmapRecentCommitCount(I)V
    .registers 2

    .line 1028
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitCount:I

    return-void
.end method

.method public setBitmapRecentCommitSpan(I)V
    .registers 2

    .line 1053
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->bitmapRecentCommitSpan:I

    return-void
.end method

.method public setBuildBitmaps(Z)V
    .registers 2

    .line 976
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->buildBitmaps:Z

    return-void
.end method

.method public setCompressionLevel(I)V
    .registers 2

    .line 862
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->compressionLevel:I

    return-void
.end method

.method public setCutDeltaChains(Z)V
    .registers 2

    .line 595
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->cutDeltaChains:Z

    return-void
.end method

.method public setDeltaBaseAsOffset(Z)V
    .registers 2

    .line 510
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaBaseAsOffset:Z

    return-void
.end method

.method public setDeltaCacheLimit(I)V
    .registers 2

    .line 741
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheLimit:I

    return-void
.end method

.method public setDeltaCacheSize(J)V
    .registers 3

    .line 714
    iput-wide p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCacheSize:J

    return-void
.end method

.method public setDeltaCompress(Z)V
    .registers 2

    .line 537
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaCompress:Z

    return-void
.end method

.method public setDeltaSearchMemoryLimit(J)V
    .registers 3

    .line 680
    iput-wide p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchMemoryLimit:J

    return-void
.end method

.method public setDeltaSearchWindowSize(I)V
    .registers 3

    const/4 v0, 0x2

    if-gt p1, v0, :cond_8

    const/4 p1, 0x0

    .line 648
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setDeltaCompress(Z)V

    goto :goto_a

    .line 650
    :cond_8
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->deltaSearchWindowSize:I

    :goto_a
    return-void
.end method

.method public setExecutor(Ljava/util/concurrent/Executor;)V
    .registers 2

    .line 920
    iput-object p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->executor:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public setIndexVersion(I)V
    .registers 2

    .line 947
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->indexVersion:I

    return-void
.end method

.method public setMaxDeltaDepth(I)V
    .registers 2

    .line 565
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->maxDeltaDepth:I

    return-void
.end method

.method public setMinSizePreventRacyPack(J)V
    .registers 3

    .line 838
    iput-wide p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->minSizePreventRacyPack:J

    return-void
.end method

.method public setPreserveOldPacks(Z)V
    .registers 2

    .line 449
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->preserveOldPacks:Z

    return-void
.end method

.method public setPrunePreserved(Z)V
    .registers 2

    .line 476
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->prunePreserved:Z

    return-void
.end method

.method public setReuseDeltas(Z)V
    .registers 2

    .line 392
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseDeltas:Z

    return-void
.end method

.method public setReuseObjects(Z)V
    .registers 2

    .line 421
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->reuseObjects:Z

    return-void
.end method

.method public setSearchForReuseTimeout(Ljava/time/Duration;)V
    .registers 2

    .line 1157
    iput-object p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->searchForReuseTimeout:Ljava/time/Duration;

    return-void
.end method

.method public setSinglePack(Z)V
    .registers 2

    .line 621
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->singlePack:Z

    return-void
.end method

.method public setThreads(I)V
    .registers 2

    .line 895
    iput p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->threads:I

    return-void
.end method

.method public setWaitPreventRacyPack(Z)V
    .registers 2

    .line 811
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/pack/PackConfig;->waitPreventRacyPack:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 1237
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "maxDeltaDepth="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1238
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getMaxDeltaDepth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", deltaSearchWindowSize="

    .line 1239
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaSearchWindowSize()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", deltaSearchMemoryLimit="

    .line 1240
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1241
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaSearchMemoryLimit()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", deltaCacheSize="

    .line 1242
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaCacheSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", deltaCacheLimit="

    .line 1243
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaCacheLimit()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", compressionLevel="

    .line 1244
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getCompressionLevel()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", indexVersion="

    .line 1245
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getIndexVersion()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bigFileThreshold="

    .line 1246
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBigFileThreshold()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", threads="

    .line 1247
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getThreads()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reuseDeltas="

    .line 1248
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isReuseDeltas()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", reuseObjects="

    .line 1249
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isReuseObjects()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", deltaCompress="

    .line 1250
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isDeltaCompress()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", buildBitmaps="

    .line 1251
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isBuildBitmaps()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", bitmapContiguousCommitCount="

    .line 1252
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1253
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapContiguousCommitCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bitmapRecentCommitCount="

    .line 1254
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1255
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapRecentCommitCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bitmapRecentCommitSpan="

    .line 1256
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1257
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapRecentCommitSpan()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bitmapDistantCommitSpan="

    .line 1258
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1259
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapDistantCommitSpan()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bitmapExcessiveBranchCount="

    .line 1260
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1261
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapExcessiveBranchCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bitmapInactiveBranchAge="

    .line 1262
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1263
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapInactiveBranchAgeInDays()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", searchForReuseTimeout"

    .line 1264
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1265
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getSearchForReuseTimeout()Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", singlePack="

    .line 1266
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getSinglePack()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1267
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
