###### Class org.eclipse.jgit.internal.storage.pack.PackWriter (org.eclipse.jgit.internal.storage.pack.PackWriter)
.class public Lorg/eclipse/jgit/internal/storage/pack/PackWriter;
.super Ljava/lang/Object;
.source "PackWriter.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/pack/PackWriter$DepthAwareVisitationPolicy;,
        Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;,
        Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;,
        Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;,
        Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$internal$storage$pack$PackWriter$PackingPhase:[I = null

.field public static final NONE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private static final PACK_VERSION_GENERATED:I = 0x2

.field private static final instances:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/ref/WeakReference<",
            "Lorg/eclipse/jgit/internal/storage/pack/PackWriter;",
            ">;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final instancesIterable:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/internal/storage/pack/PackWriter;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private cachedPacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPack;",
            ">;"
        }
    .end annotation
.end field

.field private callback:Lorg/eclipse/jgit/transport/ObjectCountCallback;

.field private canBuildBitmaps:Z

.field private checkSearchForReuseTimeout:Z

.field final config:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field private crc32:Ljava/util/zip/CRC32;

.field private deltaBaseAsOffset:Z

.field private depth:I

.field private edgeObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;"
        }
    .end annotation
.end field

.field private excludeFromBitmapSelection:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private excludeInPackLast:Lorg/eclipse/jgit/lib/ObjectIdSet;

.field private excludeInPacks:[Lorg/eclipse/jgit/lib/ObjectIdSet;

.field private filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

.field private haveObjects:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

.field private ignoreMissingUninteresting:Z

.field private indexDisabled:Z

.field private myDeflater:Ljava/util/zip/Deflater;

.field objectsLists:[Lorg/eclipse/jgit/util/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lorg/eclipse/jgit/util/BlockList<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;"
        }
    .end annotation
.end field

.field private objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;"
        }
    .end annotation
.end field

.field private packcsum:[B

.field private packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

.field private pruneCurrentObjectList:Z

.field private final reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private reuseDeltaCommits:Z

.field private reuseDeltas:Z

.field private final reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

.field private reuseValidate:Z

.field private searchForReuseStartTimeEpoc:J

.field private final searchForReuseTimeout:Ljava/time/Duration;

.field private final selfRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/eclipse/jgit/internal/storage/pack/PackWriter;",
            ">;"
        }
    .end annotation
.end field

.field private shallowPack:Z

.field private sortedByName:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;"
        }
    .end annotation
.end field

.field private final state:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;

.field private final stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

.field private tagTargets:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private thin:Z

.field private typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

.field private unshallowObjects:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private useBitmaps:Z

.field private useCachedPacks:Z

.field private writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$internal$storage$pack$PackWriter$PackingPhase()[I
    .registers 3

    .line 138
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$pack$PackWriter$PackingPhase:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->values()[Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->BUILDING_BITMAPS:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->COMPRESSING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->COUNTING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->FINDING_SOURCES:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->GETTING_SIZES:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    :try_start_39
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->WRITING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_42
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_42} :catch_42

    :catch_42
    sput-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$pack$PackWriter$PackingPhase:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 142
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    .line 145
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 144
    sput-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->instances:Ljava/util/Map;

    .line 147
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->instancesIterable:Ljava/lang/Iterable;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 3

    .line 310
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-direct {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>()V

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 297
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 4

    .line 325
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-direct {p0, v0, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 4

    const/4 v0, 0x0

    .line 340
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;)V
    .registers 9
    .param p3    # Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 356
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    new-array v0, v0, [Lorg/eclipse/jgit/util/BlockList;

    .line 196
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    .line 198
    new-instance v1, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 199
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    new-instance v1, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    const/4 v3, 0x2

    aput-object v1, v0, v3

    .line 200
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    new-instance v1, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    const/4 v4, 0x3

    aput-object v1, v0, v4

    .line 201
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    new-instance v1, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    const/4 v4, 0x4

    aput-object v1, v0, v4

    .line 204
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 207
    new-instance v0, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->edgeObjects:Ljava/util/List;

    .line 212
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    .line 214
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->tagTargets:Ljava/util/Set;

    .line 216
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeFromBitmapSelection:Ljava/util/Set;

    .line 257
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->ignoreMissingUninteresting:Z

    const/4 v0, 0x0

    .line 267
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->checkSearchForReuseTimeout:Z

    .line 283
    sget-object v0, Lorg/eclipse/jgit/transport/FilterSpec;->NO_FILTER:Lorg/eclipse/jgit/transport/FilterSpec;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    .line 358
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    .line 359
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 360
    instance-of v0, p2, Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    if-eqz v0, :cond_5f

    .line 361
    check-cast p2, Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    goto :goto_62

    :cond_5f
    const/4 p2, 0x0

    .line 363
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    .line 365
    :goto_62
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isDeltaBaseAsOffset()Z

    move-result p2

    iput-boolean p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->deltaBaseAsOffset:Z

    .line 366
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isReuseDeltas()Z

    move-result p2

    iput-boolean p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltas:Z

    .line 367
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getSearchForReuseTimeout()Ljava/time/Duration;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuseTimeout:Ljava/time/Duration;

    .line 368
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseValidate:Z

    if-eqz p3, :cond_79

    goto :goto_7e

    .line 370
    :cond_79
    new-instance p3, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-direct {p3}, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;-><init>()V

    .line 369
    :goto_7e
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    .line 371
    new-instance p1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;-><init>(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->state:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;

    .line 372
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->selfRef:Ljava/lang/ref/WeakReference;

    .line 373
    sget-object p2, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->instances:Ljava/util/Map;

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$0()Ljava/util/Map;
    .registers 1

    .line 144
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->instances:Ljava/util/Map;

    return-object v0
.end method

.method private addObject(Lorg/eclipse/jgit/lib/AnyObjectId;II)V
    .registers 5

    .line 2195
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    if-eqz v0, :cond_9

    .line 2196
    invoke-interface {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;->newObjectToPack(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    move-result-object p1

    goto :goto_f

    .line 2198
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V

    move-object p1, v0

    .line 2199
    :goto_f
    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setPathHash(I)V

    .line 2200
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object p2, p3, p2

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z

    .line 2201
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    return-void
.end method

.method private addObject(Lorg/eclipse/jgit/revwalk/RevObject;I)V
    .registers 4

    .line 2189
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v0

    invoke-direct {p0, p1, v0, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/lib/AnyObjectId;II)V

    return-void
.end method

.method private beginPhase(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;Lorg/eclipse/jgit/lib/ProgressMonitor;J)V
    .registers 7

    .line 1136
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->state:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->access$0(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;)V

    .line 1138
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$pack$PackWriter$PackingPhase()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_56

    .line 1158
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 1159
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->illegalPackingPhase:Ljava/lang/String;

    const/4 p4, 0x1

    new-array p4, p4, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p4, v0

    invoke-static {p3, p4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1158
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1155
    :pswitch_28
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->buildingBitmaps:Ljava/lang/String;

    goto :goto_51

    .line 1152
    :pswitch_2f
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->writingObjects:Ljava/lang/String;

    goto :goto_51

    .line 1149
    :pswitch_36
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->compressingObjects:Ljava/lang/String;

    goto :goto_51

    .line 1146
    :pswitch_3d
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->searchForReuse:Ljava/lang/String;

    goto :goto_51

    .line 1143
    :pswitch_44
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->searchForSizes:Ljava/lang/String;

    goto :goto_51

    .line 1140
    :pswitch_4b
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->countingObjects:Ljava/lang/String;

    :goto_51
    long-to-int p3, p3

    .line 1161
    invoke-interface {p2, p1, p3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    return-void

    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_4b
        :pswitch_44
        :pswitch_3d
        :pswitch_36
        :pswitch_2f
        :pswitch_28
    .end packed-switch
.end method

.method private buffer(Lorg/eclipse/jgit/lib/AnyObjectId;)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1875
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->buffer(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)[B

    move-result-object p1

    return-object p1
.end method

.method static buffer(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1885
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBigFileThreshold()I

    move-result p0

    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object p0

    return-object p0
.end method

.method private cutDeltaChains(Lorg/eclipse/jgit/util/BlockList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/BlockList<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1394
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getMaxDeltaDepth()I

    move-result v0

    .line 1395
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_c
    if-gez v1, :cond_2c

    .line 1409
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isDeltaCompress()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1410
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_2b

    :cond_21
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 1411
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearChainLength()V

    goto :goto_1a

    :cond_2b
    :goto_2b
    return-void

    .line 1397
    :cond_2c
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/util/BlockList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaBase()Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    move-result-object v2

    const/4 v3, 0x0

    :goto_37
    if-nez v2, :cond_3a

    goto :goto_51

    .line 1399
    :cond_3a
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getChainLength()I

    move-result v4

    if-ge v3, v4, :cond_41

    goto :goto_51

    :cond_41
    add-int/lit8 v3, v3, 0x1

    .line 1401
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setChainLength(I)V

    if-lt v3, v0, :cond_54

    .line 1402
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDeltaRepresentation()Z

    move-result v4

    if-eqz v4, :cond_54

    .line 1403
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reselectNonDelta(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    :goto_51
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    .line 1406
    :cond_54
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaBase()Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    move-result-object v2

    goto :goto_37
.end method

.method private deflater()Ljava/util/zip/Deflater;
    .registers 3

    .line 1889
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->myDeflater:Ljava/util/zip/Deflater;

    if-nez v0, :cond_11

    .line 1890
    new-instance v0, Ljava/util/zip/Deflater;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getCompressionLevel()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->myDeflater:Ljava/util/zip/Deflater;

    .line 1891
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->myDeflater:Ljava/util/zip/Deflater;

    return-object v0
.end method

.method private delta(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1862
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaBaseId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->buffer(Lorg/eclipse/jgit/lib/AnyObjectId;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;-><init>([B)V

    .line 1863
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->buffer(Lorg/eclipse/jgit/lib/AnyObjectId;)[B

    move-result-object p1

    .line 1869
    new-instance v1, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    array-length v2, p1

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(I)V

    .line 1870
    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;->encode(Ljava/io/OutputStream;[B)V

    return-object v1
.end method

.method private depthSkip(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/revwalk/ObjectWalk;)Z
    .registers 10

    .line 2221
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->getTreeDepth()I

    move-result v0

    int-to-long v0, v0

    .line 2227
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result p1

    const/4 v2, 0x3

    const-wide/16 v3, 0x1

    if-ne p1, v2, :cond_10

    add-long/2addr v0, v3

    goto :goto_17

    .line 2230
    :cond_10
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v5, p1, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->treesTraversed:J

    add-long/2addr v5, v3

    iput-wide v5, p1, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->treesTraversed:J

    .line 2233
    :goto_17
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FilterSpec;->getTreeDepthLimit()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-ltz p1, :cond_33

    .line 2234
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FilterSpec;->getTreeDepthLimit()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-gtz p1, :cond_2e

    goto :goto_33

    .line 2238
    :cond_2e
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->skipTree()V

    const/4 p1, 0x1

    return p1

    :cond_33
    :goto_33
    const/4 p1, 0x0

    return p1
.end method

.method private endPhase(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 2

    .line 1165
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void
.end method

.method private exclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 9

    .line 2262
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPacks:[Lorg/eclipse/jgit/lib/ObjectIdSet;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 2264
    :cond_6
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPackLast:Lorg/eclipse/jgit/lib/ObjectIdSet;

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdSet;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    return v2

    .line 2266
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPacks:[Lorg/eclipse/jgit/lib/ObjectIdSet;

    array-length v3, v0

    move v4, v1

    :goto_14
    if-lt v4, v3, :cond_17

    return v1

    :cond_17
    aget-object v5, v0, v4

    .line 2267
    invoke-interface {v5, p1}, Lorg/eclipse/jgit/lib/ObjectIdSet;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v6

    if-eqz v6, :cond_22

    .line 2268
    iput-object v5, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPackLast:Lorg/eclipse/jgit/lib/ObjectIdSet;

    return v2

    :cond_22
    add-int/lit8 v4, v4, 0x1

    goto :goto_14
.end method

.method private filterAndAddObject(Lorg/eclipse/jgit/lib/AnyObjectId;IILjava/util/Set;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "II",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2251
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/transport/FilterSpec;->allowsType(I)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-interface {p4, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 2252
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FilterSpec;->getBlobLimit()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_36

    const/4 v0, 0x3

    if-ne p2, v0, :cond_36

    .line 2254
    invoke-interface {p4, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_36

    .line 2255
    iget-object p4, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p4, p1, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->getObjectSize(Lorg/eclipse/jgit/lib/AnyObjectId;I)J

    move-result-wide v0

    iget-object p4, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {p4}, Lorg/eclipse/jgit/transport/FilterSpec;->getBlobLimit()J

    move-result-wide v2

    cmp-long p4, v0, v2

    if-gtz p4, :cond_34

    goto :goto_36

    :cond_34
    const/4 p4, 0x1

    goto :goto_37

    :cond_36
    :goto_36
    const/4 p4, 0x0

    :goto_37
    if-nez p4, :cond_3c

    .line 2257
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/lib/AnyObjectId;II)V

    :cond_3c
    return-void
.end method

.method private findObjectsNeedingDelta([Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;II)I
    .registers 6

    .line 1551
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object p3, v0, p3

    invoke-virtual {p3}, Lorg/eclipse/jgit/util/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_8
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_f

    return p2

    :cond_f
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 1552
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDoNotDelta()Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_8

    .line 1554
    :cond_1c
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDeltaRepresentation()Z

    move-result v1

    if-eqz v1, :cond_23

    goto :goto_8

    :cond_23
    const/4 v1, 0x0

    .line 1556
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setWeight(I)V

    add-int/lit8 v1, p2, 0x1

    .line 1557
    aput-object v0, p1, p2

    move p2, v1

    goto :goto_8
.end method

.method private findObjectsToPack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/revwalk/ObjectWalk;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Lorg/eclipse/jgit/revwalk/ObjectWalk;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v2, p4

    .line 1903
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    .line 1904
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->COUNTING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    const-wide/16 v3, 0x0

    invoke-direct {v1, v0, v8, v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->beginPhase(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;Lorg/eclipse/jgit/lib/ProgressMonitor;J)V

    .line 1906
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, v10}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v3}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    iput-object v3, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->interestingObjects:Ljava/util/Set;

    .line 1907
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v3}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    iput-object v3, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->uninterestingObjects:Ljava/util/Set;

    move-object/from16 v0, p5

    .line 1908
    iput-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeFromBitmapSelection:Ljava/util/Set;

    .line 1910
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isBuildBitmaps()Z

    move-result v0

    const/4 v3, 0x0

    const/4 v13, 0x1

    if-eqz v0, :cond_50

    .line 1911
    iget-boolean v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->shallowPack:Z

    if-nez v0, :cond_50

    .line 1912
    invoke-interface/range {p4 .. p4}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_50

    .line 1913
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPacks:[Lorg/eclipse/jgit/lib/ObjectIdSet;

    if-eqz v0, :cond_4e

    array-length v0, v0

    if-nez v0, :cond_50

    :cond_4e
    move v0, v13

    goto :goto_51

    :cond_50
    move v0, v3

    .line 1910
    :goto_51
    iput-boolean v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->canBuildBitmaps:Z

    .line 1914
    iget-boolean v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->shallowPack:Z

    if-nez v0, :cond_80

    iget-boolean v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->useBitmaps:Z

    if-eqz v0, :cond_80

    .line 1915
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;

    move-result-object v0

    if-eqz v0, :cond_80

    .line 1917
    new-instance v3, Lorg/eclipse/jgit/revwalk/BitmapWalker;

    invoke-direct {v3, v9, v0, v8}, Lorg/eclipse/jgit/revwalk/BitmapWalker;-><init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/BitmapIndex;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 1919
    invoke-direct {v1, v3, v10, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->findObjectsToPackUsingBitmaps(Lorg/eclipse/jgit/revwalk/BitmapWalker;Ljava/util/Set;Ljava/util/Set;)V

    .line 1920
    invoke-direct/range {p0 .. p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->endPhase(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 1921
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v11

    iput-wide v4, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeCounting:J

    .line 1922
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/BitmapWalker;->getCountOfBitmapIndexMisses()J

    move-result-wide v2

    iput-wide v2, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->bitmapIndexMisses:J

    return-void

    .line 1927
    :cond_80
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface/range {p3 .. p3}, Ljava/util/Set;->size()I

    move-result v4

    invoke-interface/range {p4 .. p4}, Ljava/util/Set;->size()I

    move-result v5

    add-int/2addr v4, v5

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 1928
    invoke-interface {v0, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1929
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const-string v4, "include"

    .line 1931
    invoke-virtual {v9, v4}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v4

    const-string v5, "added"

    .line 1932
    invoke-virtual {v9, v5}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v5

    .line 1934
    invoke-virtual {v9, v4}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 1936
    invoke-interface/range {p4 .. p4}, Ljava/util/Set;->size()I

    move-result v6

    .line 1937
    invoke-interface/range {p4 .. p4}, Ljava/util/Set;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_b3

    .line 1938
    sget-object v7, Lorg/eclipse/jgit/revwalk/RevSort;->COMMIT_TIME_DESC:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v9, v7}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;)V

    goto :goto_c1

    .line 1940
    :cond_b3
    sget-object v7, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v9, v7}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;)V

    .line 1941
    iget-boolean v7, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->thin:Z

    if-eqz v7, :cond_c1

    .line 1942
    sget-object v7, Lorg/eclipse/jgit/revwalk/RevSort;->BOUNDARY:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v9, v7, v13}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;Z)V

    .line 1945
    :cond_c1
    :goto_c1
    new-instance v7, Ljava/util/ArrayList;

    invoke-interface/range {p3 .. p3}, Ljava/util/Set;->size()I

    move-result v14

    invoke-direct {v7, v14}, Ljava/util/ArrayList;-><init>(I)V

    .line 1946
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 1947
    new-instance v6, Ljava/util/ArrayList;

    invoke-interface/range {p3 .. p3}, Ljava/util/Set;->size()I

    move-result v15

    invoke-direct {v6, v15}, Ljava/util/ArrayList;-><init>(I)V

    .line 1951
    invoke-virtual {v9, v0, v13}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;

    move-result-object v15

    .line 1955
    :cond_dc
    :goto_dc
    :try_start_dc
    invoke-interface {v15}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->next()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0
    :try_end_e0
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_dc .. :try_end_e0} :catch_36c
    .catchall {:try_start_dc .. :try_end_e0} :catchall_36a

    if-nez v0, :cond_34b

    .line 1974
    invoke-interface {v15}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->release()V

    .line 1977
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_120

    .line 1978
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1979
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_112

    .line 1981
    invoke-virtual {v9, v0, v13}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;

    move-result-object v2

    .line 1983
    :cond_102
    :try_start_102
    invoke-interface {v2}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->next()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0
    :try_end_106
    .catchall {:try_start_102 .. :try_end_106} :catchall_10c

    if-nez v0, :cond_102

    .line 1987
    invoke-interface {v2}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->release()V

    goto :goto_120

    :catchall_10c
    move-exception v0

    move-object v3, v0

    invoke-interface {v2}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->release()V

    .line 1988
    throw v3

    .line 1979
    :cond_112
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/revwalk/RevTag;

    .line 1980
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevTag;->getObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f8

    .line 1991
    :cond_120
    :goto_120
    instance-of v0, v9, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;

    if-eqz v0, :cond_176

    .line 1992
    move-object v0, v9

    check-cast v0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;

    .line 1993
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_16c

    .line 2001
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_135
    :goto_135
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_158

    .line 2008
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->unshallowObjects:Ljava/util/Collection;

    if-eqz v2, :cond_180

    .line 2009
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_143
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_14a

    goto :goto_180

    :cond_14a
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/ObjectId;

    .line 2010
    invoke-virtual {v9, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v6

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->markUnshallow(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_143

    .line 2001
    :cond_158
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 2002
    instance-of v7, v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v7, :cond_135

    .line 2003
    check-cast v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v2

    .line 2004
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_135

    .line 1993
    :cond_16c
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 1994
    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->markRoot(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_12b

    .line 2014
    :cond_176
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_17a
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_340

    .line 2017
    :cond_180
    :goto_180
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_184
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_335

    .line 2020
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaSearchWindowSize()I

    move-result v2

    .line 2021
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 2022
    new-instance v7, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v7}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    .line 2023
    new-instance v14, Ljava/util/HashSet;

    invoke-direct {v14}, Ljava/util/HashSet;-><init>()V

    .line 2025
    :goto_19f
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_300

    .line 2040
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-static {v14}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iput-object v2, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->rootCommits:Ljava/util/Set;

    .line 2042
    iget-boolean v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->shallowPack:Z

    if-eqz v0, :cond_1c6

    .line 2043
    invoke-virtual {v7}, Lorg/eclipse/jgit/util/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1bc

    goto :goto_1d3

    :cond_1bc
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 2044
    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;I)V

    goto :goto_1b5

    .line 2049
    :cond_1c6
    invoke-virtual {v7}, Lorg/eclipse/jgit/util/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object v15

    move v0, v3

    move/from16 v16, v0

    :cond_1cd
    :goto_1cd
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_282

    .line 2083
    :goto_1d3
    iget-boolean v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->thin:Z

    if-eqz v0, :cond_229

    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_229

    .line 2084
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;

    .line 2085
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    iget-object v7, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->edgeObjects:Ljava/util/List;

    iget-object v14, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    move-object v2, v0

    move-object/from16 v3, p1

    move-object v4, v6

    move-object v6, v7

    move-object v7, v14

    .line 2084
    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;-><init>(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 2087
    :goto_1ee
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->nextObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    if-nez v2, :cond_1f5

    goto :goto_22f

    .line 2088
    :cond_1f5
    sget-object v3, Lorg/eclipse/jgit/revwalk/RevFlag;->UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v3

    if-eqz v3, :cond_1fe

    goto :goto_1ee

    .line 2090
    :cond_1fe
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->exclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_205

    goto :goto_1ee

    .line 2093
    :cond_205
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->getPathHashCode()I

    move-result v3

    .line 2094
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->getPathBuffer()[B

    move-result-object v4

    .line 2095
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->getPathLength()I

    move-result v5

    .line 2096
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v6

    invoke-virtual {v0, v6, v4, v5, v3}, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->addBase(I[BII)V

    .line 2097
    invoke-direct {v1, v2, v9}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->depthSkip(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/revwalk/ObjectWalk;)Z

    move-result v4

    if-nez v4, :cond_225

    .line 2098
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v4

    invoke-direct {v1, v2, v4, v3, v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterAndAddObject(Lorg/eclipse/jgit/lib/AnyObjectId;IILjava/util/Set;)V

    .line 2100
    :cond_225
    invoke-interface {v8, v13}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_1ee

    .line 2104
    :cond_229
    :goto_229
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->nextObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    if-nez v0, :cond_25d

    .line 2117
    :goto_22f
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_235
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_24e

    .line 2119
    invoke-direct/range {p0 .. p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->endPhase(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 2120
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v11

    iput-wide v2, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeCounting:J

    .line 2121
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    const-wide/16 v2, -0x1

    iput-wide v2, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->bitmapIndexMisses:J

    return-void

    .line 2117
    :cond_24e
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;

    .line 2118
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;->getObjectCount()J

    move-result-wide v3

    long-to-int v0, v3

    invoke-interface {v8, v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_235

    .line 2105
    :cond_25d
    sget-object v2, Lorg/eclipse/jgit/revwalk/RevFlag;->UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v2

    if-eqz v2, :cond_266

    goto :goto_229

    .line 2107
    :cond_266
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->exclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_26d

    goto :goto_229

    .line 2109
    :cond_26d
    invoke-direct {v1, v0, v9}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->depthSkip(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/revwalk/ObjectWalk;)Z

    move-result v2

    if-nez v2, :cond_27e

    .line 2110
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v2

    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->getPathHashCode()I

    move-result v3

    invoke-direct {v1, v0, v2, v3, v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterAndAddObject(Lorg/eclipse/jgit/lib/AnyObjectId;IILjava/util/Set;)V

    .line 2113
    :cond_27e
    invoke-interface {v8, v13}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_229

    .line 2049
    :cond_282
    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 2050
    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v7

    if-nez v7, :cond_296

    .line 2051
    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 2052
    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;I)V

    add-int/lit8 v0, v0, 0x1

    :cond_296
    move v7, v3

    .line 2056
    :goto_297
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v14

    if-lt v7, v14, :cond_2dc

    if-nez v16, :cond_1cd

    const/16 v2, 0x1000

    if-ge v2, v0, :cond_1cd

    .line 2067
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->tagTargets:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2a9
    :goto_2a9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_2b3

    move/from16 v16, v13

    goto/16 :goto_1cd

    :cond_2b3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/lib/ObjectId;

    .line 2068
    invoke-virtual {v9, v7}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->lookupOrNull(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    .line 2069
    instance-of v14, v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v14, :cond_2a9

    .line 2070
    invoke-virtual {v7, v4}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v14

    if-eqz v14, :cond_2a9

    .line 2071
    sget-object v14, Lorg/eclipse/jgit/revwalk/RevFlag;->UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v7, v14}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v14

    if-nez v14, :cond_2a9

    .line 2072
    invoke-virtual {v7, v5}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v14

    if-nez v14, :cond_2a9

    .line 2073
    invoke-virtual {v7, v5}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 2074
    invoke-direct {v1, v7, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;I)V

    goto :goto_2a9

    .line 2057
    :cond_2dc
    invoke-virtual {v2, v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v14

    .line 2058
    invoke-virtual {v14, v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v17

    if-nez v17, :cond_2fc

    sget-object v13, Lorg/eclipse/jgit/revwalk/RevFlag;->UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v14, v13}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v13

    if-nez v13, :cond_2fc

    .line 2059
    invoke-direct {v1, v14}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->exclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v13

    if-nez v13, :cond_2fc

    .line 2060
    invoke-virtual {v14, v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 2061
    invoke-direct {v1, v14, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;I)V

    add-int/lit8 v0, v0, 0x1

    :cond_2fc
    add-int/lit8 v7, v7, 0x1

    const/4 v13, 0x1

    goto :goto_297

    .line 2026
    :cond_300
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->exclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v13

    if-eqz v13, :cond_309

    :cond_306
    :goto_306
    const/4 v13, 0x1

    goto/16 :goto_19f

    .line 2028
    :cond_309
    sget-object v13, Lorg/eclipse/jgit/revwalk/RevFlag;->UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v13}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v13

    if-eqz v13, :cond_31f

    .line 2029
    invoke-interface {v6}, Ljava/util/Set;->size()I

    move-result v13

    if-gt v13, v2, :cond_306

    .line 2030
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_306

    .line 2034
    :cond_31f
    invoke-virtual {v7, v0}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z

    .line 2035
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v13

    if-nez v13, :cond_32f

    .line 2036
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_32f
    const/4 v13, 0x1

    .line 2038
    invoke-interface {v8, v13}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto/16 :goto_19f

    .line 2017
    :cond_335
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 2018
    invoke-virtual {v9, v2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto/16 :goto_184

    .line 2014
    :cond_340
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 2015
    invoke-virtual {v9, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto/16 :goto_17a

    .line 1958
    :cond_34b
    :try_start_34b
    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_354

    .line 1959
    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1960
    :cond_354
    invoke-interface {v10, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_dc

    .line 1961
    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 1962
    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1963
    instance-of v3, v0, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v3, :cond_37b

    .line 1964
    check-cast v0, Lorg/eclipse/jgit/revwalk/RevTag;

    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_369
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_34b .. :try_end_369} :catch_36c
    .catchall {:try_start_34b .. :try_end_369} :catchall_36a

    goto :goto_37b

    :catchall_36a
    move-exception v0

    goto :goto_37f

    :catch_36c
    move-exception v0

    .line 1967
    :try_start_36d
    iget-boolean v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->ignoreMissingUninteresting:Z

    if-eqz v3, :cond_37e

    .line 1968
    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/MissingObjectException;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37e

    :cond_37b
    :goto_37b
    const/4 v3, 0x0

    goto/16 :goto_dc

    .line 1970
    :cond_37e
    throw v0
    :try_end_37f
    .catchall {:try_start_36d .. :try_end_37f} :catchall_36a

    .line 1974
    :goto_37f
    invoke-interface {v15}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->release()V

    .line 1975
    throw v0
.end method

.method private findObjectsToPackUsingBitmaps(Lorg/eclipse/jgit/revwalk/BitmapWalker;Ljava/util/Set;Ljava/util/Set;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/BitmapWalker;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 2129
    invoke-virtual {p1, p3, v0, v1}, Lorg/eclipse/jgit/revwalk/BitmapWalker;->findObjects(Ljava/lang/Iterable;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Z)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p3

    const/4 v0, 0x0

    .line 2130
    invoke-virtual {p1, p2, p3, v0}, Lorg/eclipse/jgit/revwalk/BitmapWalker;->findObjects(Ljava/lang/Iterable;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Z)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p1

    .line 2132
    invoke-interface {p1, p3}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p1

    .line 2134
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->useCachedPacks:Z

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    if-eqz v1, :cond_2b

    iget-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseValidate:Z

    if-nez v2, :cond_2b

    .line 2135
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPacks:[Lorg/eclipse/jgit/lib/ObjectIdSet;

    if-eqz v2, :cond_22

    array-length v2, v2

    if-nez v2, :cond_2b

    .line 2136
    :cond_22
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    .line 2137
    invoke-interface {v1, p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;->getCachedPacksAndUpdate(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)Ljava/util/Collection;

    move-result-object v1

    .line 2136
    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2139
    :cond_2b
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3c

    .line 2148
    iget-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->thin:Z

    if-eqz p1, :cond_3b

    .line 2149
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->haveObjects:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    :cond_3b
    return-void

    .line 2139
    :cond_3c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/BitmapObject;

    .line 2140
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/BitmapObject;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 2141
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->exclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-eqz v4, :cond_50

    .line 2142
    invoke-interface {p1, v3}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->remove(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_2f

    .line 2145
    :cond_50
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/BitmapObject;->getType()I

    move-result v2

    invoke-direct {p0, v3, v2, v0, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterAndAddObject(Lorg/eclipse/jgit/lib/AnyObjectId;IILjava/util/Set;)V

    goto :goto_2f
.end method

.method public static getInstances()Ljava/lang/Iterable;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/internal/storage/pack/PackWriter;",
            ">;"
        }
    .end annotation

    .line 192
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->instancesIterable:Ljava/lang/Iterable;

    return-object v0
.end method

.method private getObjectWalk()Lorg/eclipse/jgit/revwalk/ObjectWalk;
    .registers 4

    .line 924
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->shallowPack:Z

    if-eqz v0, :cond_10

    new-instance v0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->depth:I

    add-int/lit8 v2, v2, -0x1

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;I)V

    goto :goto_17

    .line 925
    :cond_10
    new-instance v0, Lorg/eclipse/jgit/revwalk/ObjectWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    :goto_17
    return-object v0
.end method

.method private getUnoffloadedObjectCount()J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 699
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x0

    add-long/2addr v0, v2

    .line 700
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 701
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v3, 0x3

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 702
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v3, 0x4

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 704
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_34
    :goto_34
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_3b

    return-wide v0

    :cond_3b
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;

    .line 706
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->access$0(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;

    move-result-object v4

    .line 707
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    invoke-static {v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->access$1(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)Ljava/util/Collection;

    move-result-object v5

    .line 706
    invoke-interface {v4, v3, v5}, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;->getInfo(Lorg/eclipse/jgit/internal/storage/pack/CachedPack;Ljava/util/Collection;)Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;

    move-result-object v4

    if-nez v4, :cond_34

    .line 709
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;->getObjectCount()J

    move-result-wide v3

    add-long/2addr v0, v3

    goto :goto_34
.end method

.method private final have(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3

    if-eqz p1, :cond_8

    .line 2341
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result p1

    if-nez p1, :cond_13

    .line 2342
    :cond_8
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->haveObjects:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    if-eqz p1, :cond_15

    invoke-interface {p1, p2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-nez p1, :cond_13

    goto :goto_15

    :cond_13
    const/4 p1, 0x1

    return p1

    :cond_15
    :goto_15
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic lambda$0()Ljava/util/Iterator;
    .registers 1

    .line 147
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;-><init>()V

    return-object v0
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)I
    .registers 4

    .line 1502
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDoNotDelta()Z

    move-result v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDoNotDelta()Z

    move-result v1

    sub-int/2addr v0, v1

    if-eqz v0, :cond_c

    return v0

    .line 1507
    :cond_c
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getType()I

    move-result v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getType()I

    move-result v1

    sub-int/2addr v0, v1

    if-eqz v0, :cond_18

    return v0

    .line 1512
    :cond_18
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v0

    ushr-int/lit8 v0, v0, 0x1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v1

    ushr-int/lit8 v1, v1, 0x1

    sub-int/2addr v0, v1

    if-eqz v0, :cond_28

    return v0

    .line 1517
    :cond_28
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v0

    and-int/lit8 v0, v0, 0x1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v1

    and-int/lit8 v1, v1, 0x1

    sub-int/2addr v0, v1

    if-eqz v0, :cond_38

    return v0

    .line 1522
    :cond_38
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    sub-int/2addr v0, v1

    if-eqz v0, :cond_48

    return v0

    .line 1527
    :cond_48
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getWeight()I

    move-result p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getWeight()I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method static synthetic lambda$2(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;Ljava/util/List;)V
    .registers 2

    .line 1658
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->call()Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception p0

    .line 1660
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_8
    return-void
.end method

.method private parallelDeltaSearch(Lorg/eclipse/jgit/lib/ProgressMonitor;[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;II)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1611
    new-instance v4, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-direct {v4, v0}, Lorg/eclipse/jgit/internal/storage/pack/ThreadSafeDeltaCache;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;)V

    .line 1612
    new-instance v9, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;

    invoke-direct {v9, p1}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;-><init>(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 1613
    new-instance v10, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    .line 1614
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 v7, 0x0

    move-object v0, v10

    move v1, p4

    move-object v5, v9

    move-object v6, p2

    move v8, p3

    .line 1613
    invoke-direct/range {v0 .. v8}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;-><init>(ILorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;II)V

    .line 1616
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->partitionTasks()V

    .line 1617
    sget-object p2, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->COMPRESSING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->cost()I

    move-result p3

    int-to-long v0, p3

    invoke-direct {p0, p2, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->beginPhase(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;Lorg/eclipse/jgit/lib/ProgressMonitor;J)V

    .line 1618
    iget-object p2, v10, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->tasks:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {v9, p2}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->startWorkers(I)V

    .line 1620
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {p2}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object p2

    .line 1622
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {p3}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p3

    .line 1623
    instance-of v0, p2, Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_4a

    .line 1625
    check-cast p2, Ljava/util/concurrent/ExecutorService;

    invoke-static {p2, v9, v10, p3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->runTasks(Ljava/util/concurrent/ExecutorService;Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;Ljava/util/List;)V

    goto :goto_b5

    :cond_4a
    if-nez p2, :cond_a6

    .line 1629
    invoke-static {p4}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    const-wide/16 v0, 0x3c

    .line 1632
    :try_start_52
    invoke-static {p2, v9, v10, p3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->runTasks(Ljava/util/concurrent/ExecutorService;Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;Ljava/util/List;)V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_55} :catch_89
    .catchall {:try_start_52 .. :try_end_55} :catchall_6e

    .line 1636
    invoke-interface {p2}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 1639
    :cond_58
    :try_start_58
    sget-object p4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p2, v0, v1, p4}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result p4
    :try_end_5e
    .catch Ljava/lang/InterruptedException; {:try_start_58 .. :try_end_5e} :catch_61

    if-eqz p4, :cond_58

    goto :goto_b5

    :catch_61
    move-exception p1

    .line 1646
    new-instance p2, Ljava/io/IOException;

    .line 1647
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->packingCancelledDuringObjectsWriting:Ljava/lang/String;

    .line 1646
    invoke-direct {p2, p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catchall_6e
    move-exception p1

    .line 1636
    invoke-interface {p2}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 1639
    :goto_72
    :try_start_72
    sget-object p3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p2, v0, v1, p3}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result p3
    :try_end_78
    .catch Ljava/lang/InterruptedException; {:try_start_72 .. :try_end_78} :catch_7c

    if-nez p3, :cond_7b

    goto :goto_72

    .line 1650
    :cond_7b
    throw p1

    :catch_7c
    move-exception p1

    .line 1646
    new-instance p2, Ljava/io/IOException;

    .line 1647
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->packingCancelledDuringObjectsWriting:Ljava/lang/String;

    .line 1646
    invoke-direct {p2, p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_89
    move-exception p4

    .line 1636
    invoke-interface {p2}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 1639
    :cond_8d
    :try_start_8d
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p2, v0, v1, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2
    :try_end_93
    .catch Ljava/lang/InterruptedException; {:try_start_8d .. :try_end_93} :catch_96

    if-eqz v2, :cond_8d

    goto :goto_b5

    :catch_96
    move-exception p1

    .line 1644
    invoke-virtual {p1, p4}, Ljava/lang/InterruptedException;->addSuppressed(Ljava/lang/Throwable;)V

    .line 1646
    new-instance p2, Ljava/io/IOException;

    .line 1647
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->packingCancelledDuringObjectsWriting:Ljava/lang/String;

    .line 1646
    invoke-direct {p2, p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 1655
    :cond_a6
    iget-object p4, v10, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->tasks:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_ac
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_f2

    .line 1665
    :try_start_b2
    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->waitForCompletion()V
    :try_end_b5
    .catch Ljava/lang/InterruptedException; {:try_start_b2 .. :try_end_b5} :catch_e5

    .line 1679
    :goto_b5
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_e1

    const/4 p1, 0x0

    .line 1680
    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    .line 1681
    instance-of p2, p1, Ljava/lang/Error;

    if-nez p2, :cond_de

    .line 1683
    instance-of p2, p1, Ljava/lang/RuntimeException;

    if-nez p2, :cond_db

    .line 1685
    instance-of p2, p1, Ljava/io/IOException;

    if-eqz p2, :cond_d1

    .line 1686
    check-cast p1, Ljava/io/IOException;

    throw p1

    .line 1688
    :cond_d1
    new-instance p2, Ljava/io/IOException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 1684
    :cond_db
    check-cast p1, Ljava/lang/RuntimeException;

    throw p1

    .line 1682
    :cond_de
    check-cast p1, Ljava/lang/Error;

    throw p1

    .line 1690
    :cond_e1
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->endPhase(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return-void

    :catch_e5
    move-exception p1

    .line 1670
    new-instance p2, Ljava/io/IOException;

    .line 1671
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->packingCancelledDuringObjectsWriting:Ljava/lang/String;

    .line 1670
    invoke-direct {p2, p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 1655
    :cond_f2
    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;

    .line 1656
    new-instance v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0, p3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;Ljava/util/List;)V

    invoke-interface {p2, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_ac
.end method

.method private static pruneEdgesFromObjectList(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)V"
        }
    .end annotation

    .line 2153
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-lt v1, v0, :cond_19

    .line 2166
    :goto_8
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lt v2, v0, :cond_f

    return-void

    .line 2167
    :cond_f
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_8

    .line 2158
    :cond_19
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 2159
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v4

    if-eqz v4, :cond_26

    goto :goto_2d

    :cond_26
    if-eq v2, v1, :cond_2b

    .line 2162
    invoke-interface {p0, v2, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    :goto_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method

.method private reselectNonDelta(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1563
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearDeltaBase()V

    .line 1564
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearReuseAsIs()V

    .line 1565
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltas:Z

    const/4 v1, 0x0

    .line 1566
    iput-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltas:Z

    .line 1567
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    .line 1568
    sget-object v2, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 1569
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    .line 1567
    invoke-interface {v1, p0, v2, p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;->selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/Iterable;)V

    .line 1570
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltas:Z

    return-void
.end method

.method private reuseDeltaFor(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)Z
    .registers 4

    .line 2418
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getType()I

    move-result p1

    and-int/lit8 v0, p1, 0x2

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    :cond_a
    if-ne p1, v1, :cond_f

    .line 2422
    iget-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltaCommits:Z

    return p1

    :cond_f
    const/4 v0, 0x4

    if-ne p1, v0, :cond_14

    const/4 p1, 0x0

    return p1

    :cond_14
    return v1
.end method

.method private static runTasks(Ljava/util/concurrent/ExecutorService;Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ExecutorService;",
            "Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;",
            "Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1696
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p2, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->tasks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1697
    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->tasks:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_11
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_5a

    .line 1701
    :try_start_17
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->waitForCompletion()V

    .line 1702
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_25

    return-void

    :cond_25
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/Future;
    :try_end_2b
    .catch Ljava/lang/InterruptedException; {:try_start_17 .. :try_end_2b} :catch_38

    .line 1704
    :try_start_2b
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_2e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2b .. :try_end_2e} :catch_2f
    .catch Ljava/lang/InterruptedException; {:try_start_2b .. :try_end_2e} :catch_38

    goto :goto_1e

    :catch_2f
    move-exception p1

    .line 1706
    :try_start_30
    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_37
    .catch Ljava/lang/InterruptedException; {:try_start_30 .. :try_end_37} :catch_38

    goto :goto_1e

    :catch_38
    move-exception p0

    .line 1710
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/concurrent/Future;

    const/4 p3, 0x1

    .line 1711
    invoke-interface {p2, p3}, Ljava/util/concurrent/Future;->cancel(Z)Z

    goto :goto_3d

    .line 1712
    :cond_4e
    new-instance p1, Ljava/io/IOException;

    .line 1713
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->packingCancelledDuringObjectsWriting:Ljava/lang/String;

    .line 1712
    invoke-direct {p1, p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 1697
    :cond_5a
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;

    .line 1698
    invoke-interface {p0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11
.end method

.method private searchForDeltas(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 1423
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v3, 0x2

    aget-object v0, v0, v3

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    .line 1424
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v5, 0x3

    aget-object v4, v4, v5

    invoke-virtual {v4}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v4

    add-int/2addr v0, v4

    .line 1425
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->edgeObjects:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v0, v4

    .line 1422
    new-array v4, v0, [Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    const/4 v6, 0x0

    .line 1427
    invoke-direct {v1, v4, v6, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->findObjectsNeedingDelta([Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;II)I

    move-result v0

    .line 1428
    invoke-direct {v1, v4, v0, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->findObjectsNeedingDelta([Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;II)I

    move-result v3

    if-nez v3, :cond_2c

    return-void

    .line 1437
    :cond_2c
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->edgeObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v5, v3

    :goto_33
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_136

    .line 1449
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 1450
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->GETTING_SIZES:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    int-to-long v9, v5

    invoke-direct {v1, v0, v2, v9, v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->beginPhase(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;Lorg/eclipse/jgit/lib/ProgressMonitor;J)V

    .line 1451
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 1452
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v6, v5}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v9

    .line 1451
    invoke-virtual {v0, v9, v6}, Lorg/eclipse/jgit/lib/ObjectReader;->getObjectSize(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;

    move-result-object v9

    .line 1455
    :try_start_51
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBigFileThreshold()I

    move-result v0

    const v10, 0x7fffffff

    .line 1454
    invoke-static {v0, v10}, Ljava/lang/Math;->min(II)I

    move-result v0
    :try_end_5e
    .catchall {:try_start_51 .. :try_end_5e} :catchall_131

    int-to-long v10, v0

    :goto_5f
    const/4 v12, 0x1

    .line 1459
    :try_start_60
    invoke-interface {v9}, Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;->next()Z

    move-result v0
    :try_end_64
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_60 .. :try_end_64} :catch_fb
    .catchall {:try_start_60 .. :try_end_64} :catchall_131

    if-nez v0, :cond_cc

    .line 1491
    invoke-interface {v9}, Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;->release()V

    .line 1493
    invoke-direct/range {p0 .. p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->endPhase(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 1494
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v7

    iput-wide v9, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeSearchingForSizes:J

    .line 1501
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v4, v6, v5, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    move v0, v5

    :goto_7e
    if-lez v0, :cond_98

    add-int/lit8 v5, v0, -0x1

    .line 1532
    aget-object v7, v4, v5

    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDoNotDelta()Z

    move-result v7

    if-nez v7, :cond_8b

    goto :goto_98

    .line 1533
    :cond_8b
    aget-object v5, v4, v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v5

    if-nez v5, :cond_95

    add-int/lit8 v3, v3, -0x1

    :cond_95
    add-int/lit8 v0, v0, -0x1

    goto :goto_7e

    :cond_98
    :goto_98
    if-nez v0, :cond_9b

    return-void

    .line 1540
    :cond_9b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 1541
    invoke-direct {v1, v2, v4, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForDeltas(Lorg/eclipse/jgit/lib/ProgressMonitor;[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;I)V

    .line 1542
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iput v3, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->deltaSearchNonEdgeObjects:I

    .line 1543
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v7

    iput-wide v9, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeCompressing:J

    :goto_af
    if-lt v6, v0, :cond_b2

    return-void

    .line 1546
    :cond_b2
    aget-object v2, v4, v6

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v2

    if-nez v2, :cond_c9

    aget-object v2, v4, v6

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDeltaRepresentation()Z

    move-result v2

    if-eqz v2, :cond_c9

    .line 1547
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget v3, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->deltasFound:I

    add-int/2addr v3, v12

    iput v3, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->deltasFound:I

    :cond_c9
    add-int/lit8 v6, v6, 0x1

    goto :goto_af

    .line 1479
    :cond_cc
    :try_start_cc
    invoke-interface {v9}, Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;->getCurrent()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    if-nez v0, :cond_e0

    .line 1481
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-interface {v9}, Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v13

    invoke-virtual {v0, v13}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 1483
    :cond_e0
    invoke-interface {v9}, Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;->getSize()J

    move-result-wide v13

    const-wide/16 v15, 0x10

    cmp-long v15, v15, v13

    if-gez v15, :cond_f3

    cmp-long v15, v13, v10

    if-gez v15, :cond_f3

    long-to-int v13, v13

    .line 1485
    invoke-virtual {v0, v13}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setWeight(I)V

    goto :goto_f6

    .line 1487
    :cond_f3
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setDoNotDelta()V

    .line 1488
    :goto_f6
    invoke-interface {v2, v12}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto/16 :goto_5f

    :catch_fb
    move-exception v0

    move-object v13, v0

    .line 1462
    invoke-interface {v2, v12}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 1463
    iget-boolean v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->ignoreMissingUninteresting:Z

    if-eqz v0, :cond_130

    .line 1464
    invoke-interface {v9}, Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;->getCurrent()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    if-eqz v0, :cond_117

    .line 1465
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v12

    if-eqz v12, :cond_117

    .line 1466
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setDoNotDelta()V

    goto/16 :goto_5f

    .line 1470
    :cond_117
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v13}, Lorg/eclipse/jgit/errors/MissingObjectException;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v12

    invoke-virtual {v0, v12}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    if-eqz v0, :cond_130

    .line 1471
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v12

    if-eqz v12, :cond_130

    .line 1472
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setDoNotDelta()V

    goto/16 :goto_5f

    .line 1476
    :cond_130
    throw v13
    :try_end_131
    .catchall {:try_start_cc .. :try_end_131} :catchall_131

    :catchall_131
    move-exception v0

    .line 1491
    invoke-interface {v9}, Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;->release()V

    .line 1492
    throw v0

    .line 1437
    :cond_136
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 1438
    invoke-virtual {v7, v6}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setWeight(I)V

    add-int/lit8 v8, v5, 0x1

    .line 1439
    aput-object v7, v4, v5

    move v5, v8

    goto/16 :goto_33
.end method

.method private searchForDeltas(Lorg/eclipse/jgit/lib/ProgressMonitor;[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1577
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getThreads()I

    move-result v0

    if-nez v0, :cond_10

    .line 1579
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    :cond_10
    const/4 v1, 0x1

    if-le v0, v1, :cond_20

    .line 1580
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaSearchWindowSize()I

    move-result v1

    if-gt p3, v1, :cond_1c

    goto :goto_20

    .line 1583
    :cond_1c
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->parallelDeltaSearch(Lorg/eclipse/jgit/lib/ProgressMonitor;[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;II)V

    goto :goto_23

    .line 1581
    :cond_20
    :goto_20
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->singleThreadDeltaSearch(Lorg/eclipse/jgit/lib/ProgressMonitor;[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;I)V

    :goto_23
    return-void
.end method

.method private searchForReuse(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1346
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    int-to-long v2, v0

    const-wide/16 v4, 0x0

    add-long/2addr v2, v4

    .line 1347
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v4, 0x2

    aget-object v0, v0, v4

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    int-to-long v5, v0

    add-long/2addr v2, v5

    .line 1348
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v5, 0x3

    aget-object v0, v0, v5

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    int-to-long v6, v0

    add-long/2addr v2, v6

    .line 1349
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v6, 0x4

    aget-object v0, v0, v6

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    int-to-long v7, v0

    add-long/2addr v2, v7

    .line 1351
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 1352
    iput-wide v7, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuseStartTimeEpoc:J

    .line 1353
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->FINDING_SOURCES:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-direct {p0, v0, p1, v2, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->beginPhase(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;Lorg/eclipse/jgit/lib/ProgressMonitor;J)V

    const-wide/16 v9, 0x1000

    cmp-long v0, v2, v9

    if-gtz v0, :cond_85

    .line 1356
    new-instance v0, Lorg/eclipse/jgit/util/BlockList;

    long-to-int v2, v2

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/util/BlockList;-><init>(I)V

    .line 1357
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v2, v2, v6

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/util/BlockList;->addAll(Lorg/eclipse/jgit/util/BlockList;)V

    .line 1358
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/util/BlockList;->addAll(Lorg/eclipse/jgit/util/BlockList;)V

    .line 1359
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/util/BlockList;->addAll(Lorg/eclipse/jgit/util/BlockList;)V

    .line 1360
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v2, v2, v5

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/util/BlockList;->addAll(Lorg/eclipse/jgit/util/BlockList;)V

    .line 1361
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuse(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V

    .line 1362
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->pruneCurrentObjectList:Z

    if-eqz v0, :cond_a1

    .line 1364
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v0, v0, v1

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->pruneEdgesFromObjectList(Ljava/util/List;)V

    .line 1365
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v0, v0, v4

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->pruneEdgesFromObjectList(Ljava/util/List;)V

    .line 1366
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v0, v0, v5

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->pruneEdgesFromObjectList(Ljava/util/List;)V

    .line 1367
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v0, v0, v6

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->pruneEdgesFromObjectList(Ljava/util/List;)V

    goto :goto_a1

    .line 1370
    :cond_85
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v0, v0, v6

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuse(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V

    .line 1371
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v0, v0, v1

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuse(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V

    .line 1372
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v0, v0, v4

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuse(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V

    .line 1373
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v0, v0, v5

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuse(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V

    .line 1375
    :cond_a1
    :goto_a1
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->endPhase(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 1376
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v7

    iput-wide v0, p1, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeSearchingForReuse:J

    .line 1378
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isReuseDeltas()Z

    move-result p1

    if-eqz p1, :cond_cb

    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getCutDeltaChains()Z

    move-result p1

    if-eqz p1, :cond_cb

    .line 1379
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object p1, p1, v4

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cutDeltaChains(Lorg/eclipse/jgit/util/BlockList;)V

    .line 1380
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object p1, p1, v5

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cutDeltaChains(Lorg/eclipse/jgit/util/BlockList;)V

    :cond_cb
    return-void
.end method

.method private searchForReuse(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1386
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->pruneCurrentObjectList:Z

    .line 1387
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    invoke-interface {v0, p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;->selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/Iterable;)V

    .line 1388
    iget-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->pruneCurrentObjectList:Z

    if-eqz p1, :cond_f

    .line 1389
    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->pruneEdgesFromObjectList(Ljava/util/List;)V

    :cond_f
    return-void
.end method

.method private singleThreadDeltaSearch(Lorg/eclipse/jgit/lib/ProgressMonitor;[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;I)V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move/from16 v13, p3

    move-wide v4, v1

    :goto_7
    if-lt v3, v13, :cond_4a

    const-wide/16 v6, 0x1

    move-wide v9, v6

    .line 1595
    :goto_c
    div-long v6, v4, v9

    const-wide/32 v11, 0x900000

    cmp-long v3, v11, v6

    if-lez v3, :cond_44

    long-to-int v3, v6

    .line 1598
    rem-long/2addr v4, v9

    cmp-long v1, v4, v1

    if-eqz v1, :cond_1d

    add-int/lit8 v3, v3, 0x1

    .line 1601
    :cond_1d
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->COMPRESSING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    int-to-long v2, v3

    move-object/from16 v14, p1

    invoke-direct {p0, v1, v14, v2, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->beginPhase(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;Lorg/eclipse/jgit/lib/ProgressMonitor;J)V

    .line 1602
    new-instance v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

    iget-object v5, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    new-instance v6, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;

    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-direct {v6, v2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;)V

    iget-object v7, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 v12, 0x0

    move-object v4, v1

    move-object/from16 v8, p1

    move-object/from16 v11, p2

    move/from16 v13, p3

    invoke-direct/range {v4 .. v13}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ProgressMonitor;J[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;II)V

    .line 1604
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->search()V

    .line 1605
    invoke-direct/range {p0 .. p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->endPhase(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return-void

    :cond_44
    move-object/from16 v14, p1

    const/16 v3, 0xa

    shl-long/2addr v9, v3

    goto :goto_c

    :cond_4a
    move-object/from16 v14, p1

    .line 1590
    aget-object v6, p2, v3

    .line 1591
    invoke-static {v6}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->getAdjustedWeight(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_7
.end method

.method private sortByName()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;"
        }
    .end annotation

    .line 1117
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortedByName:Ljava/util/List;

    if-nez v0, :cond_5b

    .line 1119
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x0

    .line 1120
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v2

    add-int/2addr v0, v2

    .line 1121
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v4, 0x3

    aget-object v2, v2, v4

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v2

    add-int/2addr v0, v2

    .line 1122
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v5, 0x4

    aget-object v2, v2, v5

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v2

    add-int/2addr v0, v2

    .line 1124
    new-instance v2, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v2, v0}, Lorg/eclipse/jgit/util/BlockList;-><init>(I)V

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortedByName:Ljava/util/List;

    .line 1125
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v0, v0, v1

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1126
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortedByName:Ljava/util/List;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v1, v1, v3

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1127
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortedByName:Ljava/util/List;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v1, v1, v4

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1128
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortedByName:Ljava/util/List;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    aget-object v1, v1, v5

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1129
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortedByName:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1131
    :cond_5b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortedByName:Ljava/util/List;

    return-object v0
.end method

.method private writeBase(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_11

    .line 1809
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isWritten()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v0

    if-nez v0, :cond_11

    .line 1810
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeObjectImpl(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    :cond_11
    return-void
.end method

.method private writeChecksum(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1895
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->getDigest()[B

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packcsum:[B

    .line 1896
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([B)V

    return-void
.end method

.method private writeDeltaObjectDeflate(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1830
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaBase()Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeBase(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    .line 1832
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    .line 1833
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->length()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setOffset(J)V

    .line 1835
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->popCachedDelta()Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    move-result-object v0

    const-wide/16 v1, 0x1

    if-eqz v0, :cond_46

    .line 1837
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_46

    .line 1839
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getCachedSize()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {p1, p2, v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeHeader(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;J)V

    .line 1840
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([B)V

    .line 1841
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v3, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    add-long/2addr v3, v1

    iput-wide v3, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    .line 1842
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->deltaBytes:J

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->length()J

    move-result-wide v3

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getOffset()J

    move-result-wide p1

    sub-long/2addr v3, p1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->deltaBytes:J

    return-void

    :cond_46
    const/4 v0, 0x0

    .line 1847
    :try_start_47
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->delta(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    move-result-object v3
    :try_end_4b
    .catchall {:try_start_47 .. :try_end_4b} :catchall_89

    .line 1848
    :try_start_4b
    invoke-virtual {v3}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->length()J

    move-result-wide v4

    invoke-virtual {p1, p2, v4, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeHeader(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;J)V

    .line 1850
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->deflater()Ljava/util/zip/Deflater;

    move-result-object v4

    .line 1851
    invoke-virtual {v4}, Ljava/util/zip/Deflater;->reset()V

    .line 1852
    new-instance v5, Ljava/util/zip/DeflaterOutputStream;

    invoke-direct {v5, p1, v4}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;)V

    .line 1853
    invoke-virtual {v3, v5, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 1854
    invoke-virtual {v5}, Ljava/util/zip/DeflaterOutputStream;->finish()V
    :try_end_64
    .catchall {:try_start_4b .. :try_end_64} :catchall_81

    if-eqz v3, :cond_69

    .line 1855
    :try_start_66
    invoke-virtual {v3}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_89

    .line 1856
    :cond_69
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v3, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    add-long/2addr v3, v1

    iput-wide v3, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    .line 1857
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->deltaBytes:J

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->length()J

    move-result-wide v3

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getOffset()J

    move-result-wide p1

    sub-long/2addr v3, p1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->deltaBytes:J

    return-void

    :catchall_81
    move-exception p1

    move-object v0, p1

    if-eqz v3, :cond_88

    .line 1855
    :try_start_85
    invoke-virtual {v3}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->close()V

    :cond_88
    throw v0
    :try_end_89
    .catchall {:try_start_85 .. :try_end_89} :catchall_89

    :catchall_89
    move-exception p1

    if-eqz v0, :cond_92

    if-eq v0, p1, :cond_91

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_91
    move-object p1, v0

    :cond_92
    throw p1
.end method

.method private writeObjectImpl(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1750
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->wantWrite()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1756
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reselectNonDelta(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    .line 1758
    :cond_9
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->markWantWrite()V

    .line 1760
    :goto_c
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isReuseAsIs()Z

    move-result v0

    if-nez v0, :cond_2d

    .line 1798
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDeltaRepresentation()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1799
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeDeltaObjectDeflate(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    goto :goto_1f

    .line 1801
    :cond_1c
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeWholeObjectDeflate(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    .line 1803
    :goto_1f
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->endObject()V

    .line 1804
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    long-to-int p1, v0

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setCRC(I)V

    return-void

    .line 1761
    :cond_2d
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaBase()Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeBase(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    .line 1762
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isWritten()Z

    move-result v0

    if-eqz v0, :cond_3b

    return-void

    .line 1765
    :cond_3b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    .line 1766
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->length()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setOffset(J)V

    .line 1768
    :try_start_47
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseValidate:Z

    invoke-interface {v0, p1, p2, v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;->copyObjectAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Z)V

    .line 1769
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->endObject()V

    .line 1770
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setCRC(I)V

    .line 1771
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedObjects:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedObjects:J

    .line 1772
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDeltaRepresentation()Z

    move-result v0

    if-eqz v0, :cond_81

    .line 1773
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedDeltas:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedDeltas:J

    .line 1774
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->deltaBytes:J

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->length()J

    move-result-wide v3

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getOffset()J

    move-result-wide v5

    sub-long/2addr v3, v5

    add-long/2addr v1, v3

    iput-wide v1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->deltaBytes:J
    :try_end_81
    .catch Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException; {:try_start_47 .. :try_end_81} :catch_82

    :cond_81
    return-void

    :catch_82
    move-exception v0

    .line 1778
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getOffset()J

    move-result-wide v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->length()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_a7

    const-wide/16 v0, 0x0

    .line 1779
    invoke-virtual {p2, v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setOffset(J)V

    .line 1780
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearDeltaBase()V

    .line 1781
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearReuseAsIs()V

    .line 1782
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    .line 1783
    sget-object v1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 1784
    invoke-static {p2}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    .line 1782
    invoke-interface {v0, p0, v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;->selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/Iterable;)V

    goto/16 :goto_c

    .line 1790
    :cond_a7
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    const-string v1, ""

    invoke-direct {p1, p2, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    .line 1791
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 1792
    throw p1
.end method

.method private writeObjects(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1718
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeObjects(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Ljava/util/List;)V

    .line 1719
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeObjects(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Ljava/util/List;)V

    .line 1720
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeObjects(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Ljava/util/List;)V

    .line 1721
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeObjects(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Ljava/util/List;)V

    return-void
.end method

.method private writeObjects(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1726
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1729
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    const/4 v1, 0x0

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getType()I

    move-result v1

    aget-object v0, v0, v1

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    .line 1730
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->length()J

    move-result-wide v0

    .line 1732
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    if-eqz v2, :cond_26

    .line 1733
    invoke-interface {v2, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;->writeObjects(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Ljava/util/List;)V

    goto :goto_30

    .line 1735
    :cond_26
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_46

    .line 1739
    :goto_30
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v3, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->bytes:J

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->length()J

    move-result-wide v5

    sub-long/2addr v5, v0

    add-long/2addr v3, v5

    iput-wide v3, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->bytes:J

    .line 1740
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->typeStats:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    int-to-long v0, p2

    iput-wide v0, p1, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntObjects:J

    return-void

    .line 1735
    :cond_46
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 1736
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeObject(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    goto :goto_2a
.end method

.method private writeWholeObjectDeflate(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1815
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->deflater()Ljava/util/zip/Deflater;

    move-result-object v0

    .line 1816
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getType()I

    move-result v2

    invoke-virtual {v1, p2, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v1

    .line 1818
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v2}, Ljava/util/zip/CRC32;->reset()V

    .line 1819
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->length()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setOffset(J)V

    .line 1820
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getSize()J

    move-result-wide v2

    invoke-virtual {p1, p2, v2, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeHeader(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;J)V

    .line 1822
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->reset()V

    .line 1823
    new-instance p2, Ljava/util/zip/DeflaterOutputStream;

    invoke-direct {p2, p1, v0}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;)V

    .line 1824
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/lib/ObjectLoader;->copyTo(Ljava/io/OutputStream;)V

    .line 1825
    invoke-virtual {p2}, Ljava/util/zip/DeflaterOutputStream;->finish()V

    return-void
.end method


# virtual methods
.method public addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;
        }
    .end annotation

    .line 2184
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->exclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    .line 2185
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;I)V

    :cond_a
    return-void
.end method

.method public checkSearchForReuseTimeout()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/SearchForReuseTimeout;
        }
    .end annotation

    .line 426
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->checkSearchForReuseTimeout:Z

    if-eqz v0, :cond_20

    .line 427
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 428
    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuseStartTimeEpoc:J

    sub-long/2addr v0, v2

    .line 427
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    .line 429
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuseTimeout:Ljava/time/Duration;

    invoke-virtual {v0, v1}, Ljava/time/Duration;->compareTo(Ljava/time/Duration;)I

    move-result v0

    if-gtz v0, :cond_18

    goto :goto_20

    .line 430
    :cond_18
    new-instance v0, Lorg/eclipse/jgit/errors/SearchForReuseTimeout;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuseTimeout:Ljava/time/Duration;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/SearchForReuseTimeout;-><init>(Ljava/time/Duration;)V

    throw v0

    :cond_20
    :goto_20
    return-void
.end method

.method public close()V
    .registers 3

    .line 1336
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    .line 1337
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->myDeflater:Ljava/util/zip/Deflater;

    if-eqz v0, :cond_f

    .line 1338
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    const/4 v0, 0x0

    .line 1339
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->myDeflater:Ljava/util/zip/Deflater;

    .line 1341
    :cond_f
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->instances:Ljava/util/Map;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->selfRef:Ljava/lang/ref/WeakReference;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public computeName()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 7

    const/16 v0, 0x14

    new-array v1, v0, [B

    .line 1041
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v2

    .line 1042
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortByName()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1f

    .line 1046
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0

    .line 1042
    :cond_1f
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    const/4 v5, 0x0

    .line 1043
    invoke-virtual {v4, v1, v5}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->copyRawTo([BI)V

    .line 1044
    invoke-virtual {v2, v1, v5, v0}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_10
.end method

.method public enableSearchForReuseTimeout()V
    .registers 2

    const/4 v0, 0x1

    .line 462
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->checkSearchForReuseTimeout:Z

    return-void
.end method

.method public excludeObjects(Lorg/eclipse/jgit/lib/ObjectIdSet;)V
    .registers 6

    .line 756
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPacks:[Lorg/eclipse/jgit/lib/ObjectIdSet;

    const/4 v1, 0x0

    if-nez v0, :cond_f

    const/4 v0, 0x1

    new-array v0, v0, [Lorg/eclipse/jgit/lib/ObjectIdSet;

    aput-object p1, v0, v1

    .line 757
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPacks:[Lorg/eclipse/jgit/lib/ObjectIdSet;

    .line 758
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPackLast:Lorg/eclipse/jgit/lib/ObjectIdSet;

    goto :goto_1b

    .line 760
    :cond_f
    array-length v2, v0

    add-int/lit8 v3, v2, 0x1

    .line 761
    new-array v3, v3, [Lorg/eclipse/jgit/lib/ObjectIdSet;

    .line 762
    invoke-static {v0, v1, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 763
    aput-object p1, v3, v2

    .line 764
    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPacks:[Lorg/eclipse/jgit/lib/ObjectIdSet;

    :goto_1b
    return-void
.end method

.method public get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;
    .registers 3

    .line 1029
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    if-eqz p1, :cond_11

    .line 1030
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    return-object p1
.end method

.method public getIndexVersion()I
    .registers 6

    .line 1059
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getIndexVersion()I

    move-result v0

    if-gtz v0, :cond_1c

    .line 1061
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-lt v3, v2, :cond_f

    goto :goto_1c

    :cond_f
    aget-object v4, v1, v3

    .line 1063
    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->oldestPossibleFormat(Ljava/util/List;)I

    move-result v4

    .line 1062
    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_1c
    :goto_1c
    return v0
.end method

.method public getObjectCount()J
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 681
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalObjects:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_4f

    .line 684
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    int-to-long v0, v0

    add-long/2addr v0, v2

    .line 685
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 686
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v3, 0x3

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 687
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v3, 0x4

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 689
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_43

    return-wide v0

    :cond_43
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;

    .line 690
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;->getObjectCount()J

    move-result-wide v3

    add-long/2addr v0, v3

    goto :goto_3c

    .line 693
    :cond_4f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalObjects:J

    return-wide v0
.end method

.method public getObjectSet()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 729
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 733
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    if-eqz v0, :cond_11

    .line 734
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getObjectSet()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object v0

    return-object v0

    .line 737
    :cond_11
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    .line 738
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1a
    if-lt v3, v2, :cond_1d

    return-object v0

    :cond_1d
    aget-object v4, v1, v3

    if-eqz v4, :cond_3b

    .line 740
    invoke-virtual {v4}, Lorg/eclipse/jgit/util/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_25
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2c

    goto :goto_3b

    :cond_2c
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 741
    new-instance v6, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$2;

    invoke-direct {v6, p0, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$2;-><init>(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    goto :goto_25

    :cond_3b
    :goto_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 730
    :cond_3e
    new-instance v0, Ljava/io/IOException;

    .line 731
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cachedPacksPreventsListingObjects:Ljava/lang/String;

    .line 730
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getState()Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;
    .registers 2

    .line 1326
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->state:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->snapshot()Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;

    move-result-object v0

    return-object v0
.end method

.method public getStatistics()Lorg/eclipse/jgit/storage/pack/PackStatistics;
    .registers 3

    .line 1317
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackStatistics;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/storage/pack/PackStatistics;-><init>(Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;)V

    return-object v0
.end method

.method public isDeltaBaseAsOffset()Z
    .registers 2

    .line 413
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->deltaBaseAsOffset:Z

    return v0
.end method

.method public isIgnoreMissingUninteresting()Z
    .registers 2

    .line 608
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->ignoreMissingUninteresting:Z

    return v0
.end method

.method public isIndexDisabled()Z
    .registers 2

    .line 584
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->indexDisabled:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    const/4 v0, 0x1

    return v0
.end method

.method public isReuseDeltaCommits()Z
    .registers 2

    .line 472
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltaCommits:Z

    return v0
.end method

.method public isReuseValidatingObjects()Z
    .registers 2

    .line 493
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseValidate:Z

    return v0
.end method

.method public isThin()Z
    .registers 2

    .line 515
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->thin:Z

    return v0
.end method

.method public isUseBitmaps()Z
    .registers 2

    .line 564
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->useBitmaps:Z

    return v0
.end method

.method public isUseCachedPacks()Z
    .registers 2

    .line 540
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->useCachedPacks:Z

    return v0
.end method

.method public prepareBitmapIndex(Lorg/eclipse/jgit/lib/ProgressMonitor;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2365
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->canBuildBitmaps:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_d2

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectCount()J

    move-result-wide v2

    const-wide/32 v4, 0x7fffffff

    cmp-long v0, v2, v4

    if-gtz v0, :cond_d2

    .line 2366
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    goto/16 :goto_d2

    :cond_1a
    if-nez p1, :cond_1e

    .line 2370
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 2372
    :cond_1e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const/4 v8, 0x1

    aget-object v0, v0, v8

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    .line 2373
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortByName()Ljava/util/List;

    move-result-object v2

    const/4 v9, 0x0

    .line 2374
    iput-object v9, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortedByName:Ljava/util/List;

    .line 2375
    iput-object v9, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    .line 2376
    iput-object v9, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 2377
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    invoke-direct {v3, v2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;-><init>(Ljava/util/List;)V

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    .line 2380
    new-instance v10, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;

    .line 2381
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v6, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->interestingObjects:Ljava/util/Set;

    iget-object v7, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    move-object v2, v10

    move-object v5, p1

    .line 2380
    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Lorg/eclipse/jgit/storage/pack/PackConfig;)V

    .line 2384
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeFromBitmapSelection:Ljava/util/Set;

    invoke-virtual {v10, v0, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->selectCommits(ILjava/util/Set;)Ljava/util/Collection;

    move-result-object v0

    .line 2386
    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->BUILDING_BITMAPS:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v3

    int-to-long v3, v3

    invoke-direct {p0, v2, p1, v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->beginPhase(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;Lorg/eclipse/jgit/lib/ProgressMonitor;J)V

    .line 2388
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->newBitmapWalker()Lorg/eclipse/jgit/revwalk/BitmapWalker;

    move-result-object v2

    .line 2390
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v3, v9

    :goto_63
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_6d

    .line 2413
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->endPhase(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return v8

    .line 2390
    :cond_6d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;

    .line 2391
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->isReuseWalker()Z

    move-result v5

    if-nez v5, :cond_7d

    .line 2392
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->newBitmapWalker()Lorg/eclipse/jgit/revwalk/BitmapWalker;

    move-result-object v2

    .line 2395
    :cond_7d
    invoke-static {v4}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v5

    .line 2394
    invoke-virtual {v2, v5, v9, v1}, Lorg/eclipse/jgit/revwalk/BitmapWalker;->findObjects(Ljava/lang/Iterable;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Z)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object v5

    if-eqz v3, :cond_b3

    .line 2397
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->isReuseWalker()Z

    move-result v6

    if-eqz v6, :cond_b3

    invoke-interface {v5, v3}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v6

    if-eqz v6, :cond_94

    goto :goto_b3

    .line 2398
    :cond_94
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 2399
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->bitmapMissingObject:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->name()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v1

    .line 2400
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v8

    .line 2398
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2401
    :cond_b3
    :goto_b3
    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->copyFrom(Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->build()Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;

    move-result-object v3

    .line 2402
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    invoke-interface {v5}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->build()Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

    move-result-object v7

    .line 2403
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->getFlags()I

    move-result v11

    .line 2402
    invoke-virtual {v6, v4, v7, v11}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->processBitmapForWrite(Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;I)V

    .line 2407
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/BitmapWalker;->setPrevCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 2408
    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/revwalk/BitmapWalker;->setPrevBitmap(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)V

    .line 2410
    invoke-interface {p1, v8}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_63

    :cond_d2
    :goto_d2
    return v1
.end method

.method public preparePack(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPack;",
            ">;)V"
        }
    .end annotation

    .line 810
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public preparePack(Ljava/util/Iterator;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/revwalk/RevObject;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 795
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 796
    :cond_7
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_0
.end method

.method public preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 841
    sget-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, v5

    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method public preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 877
    sget-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method public preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 917
    :try_start_1
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectWalk()Lorg/eclipse/jgit/revwalk/ObjectWalk;

    move-result-object v7
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_1f

    .line 918
    :try_start_5
    invoke-virtual {v7, p4}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->assumeShallow(Ljava/util/Collection;)V

    move-object v1, p0

    move-object v2, p1

    move-object v3, v7

    move-object v4, p2

    move-object v5, p3

    move-object v6, p5

    .line 919
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/revwalk/ObjectWalk;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_17

    if-eqz v7, :cond_16

    .line 920
    :try_start_13
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V

    :cond_16
    return-void

    :catchall_17
    move-exception p1

    move-object v0, p1

    if-eqz v7, :cond_1e

    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V

    :cond_1e
    throw v0
    :try_end_1f
    .catchall {:try_start_13 .. :try_end_1f} :catchall_1f

    :catchall_1f
    move-exception p1

    if-eqz v0, :cond_28

    if-eq v0, p1, :cond_27

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_27
    move-object p1, v0

    :cond_28
    throw p1
.end method

.method public preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/revwalk/ObjectWalk;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Lorg/eclipse/jgit/revwalk/ObjectWalk;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_4

    .line 996
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    :cond_4
    move-object v1, p1

    .line 997
    iget-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->shallowPack:Z

    if-eqz p1, :cond_1a

    instance-of p1, p2, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;

    if-eqz p1, :cond_e

    goto :goto_1a

    .line 998
    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 999
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->shallowPacksRequireDepthWalk:Ljava/lang/String;

    .line 998
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1000
    :cond_1a
    :goto_1a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FilterSpec;->getTreeDepthLimit()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-ltz p1, :cond_2e

    .line 1001
    new-instance p1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$DepthAwareVisitationPolicy;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$DepthAwareVisitationPolicy;-><init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;)V

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->setVisitationPolicy(Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;)V

    :cond_2e
    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 1003
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->findObjectsToPack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/revwalk/ObjectWalk;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method public select(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;)V
    .registers 7

    .line 2288
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;->getFormat()I

    move-result v0

    .line 2290
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_3d

    .line 2291
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v1

    if-eqz v1, :cond_14

    return-void

    :cond_14
    if-eq v0, v2, :cond_18

    if-nez v0, :cond_3d

    .line 2294
    :cond_18
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_25

    goto :goto_3d

    :cond_25
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;

    .line 2295
    invoke-virtual {v3, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;->hasObject(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 2296
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setEdge()V

    .line 2297
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearDeltaBase()V

    .line 2298
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearReuseAsIs()V

    .line 2299
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->pruneCurrentObjectList:Z

    return-void

    :cond_3d
    :goto_3d
    if-nez v0, :cond_7c

    .line 2306
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltas:Z

    if-eqz v1, :cond_7c

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltaFor(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)Z

    move-result v1

    if-eqz v1, :cond_7c

    .line 2307
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;->getDeltaBase()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 2308
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    if-eqz v1, :cond_64

    .line 2309
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v3

    if-nez v3, :cond_64

    .line 2310
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setDeltaBase(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 2311
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setReuseAsIs()V

    goto :goto_ad

    .line 2312
    :cond_64
    iget-boolean v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->thin:Z

    if-eqz v3, :cond_75

    invoke-direct {p0, v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->have(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_75

    .line 2313
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setDeltaBase(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 2314
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setReuseAsIs()V

    goto :goto_ad

    .line 2316
    :cond_75
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearDeltaBase()V

    .line 2317
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearReuseAsIs()V

    goto :goto_ad

    :cond_7c
    if-ne v0, v2, :cond_a7

    .line 2319
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isReuseObjects()Z

    move-result v0

    if-eqz v0, :cond_a7

    .line 2320
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;->getWeight()I

    move-result v0

    .line 2321
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isReuseAsIs()Z

    move-result v1

    if-eqz v1, :cond_9d

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDeltaRepresentation()Z

    move-result v1

    if-nez v1, :cond_9d

    .line 2325
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getWeight()I

    move-result v1

    if-gt v1, v0, :cond_9d

    return-void

    .line 2328
    :cond_9d
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearDeltaBase()V

    .line 2329
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setReuseAsIs()V

    .line 2330
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setWeight(I)V

    goto :goto_ad

    .line 2332
    :cond_a7
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearDeltaBase()V

    .line 2333
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearReuseAsIs()V

    .line 2336
    :goto_ad
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltas:Z

    if-eqz v0, :cond_b8

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;->wasDeltaAttempted()Z

    move-result v0

    if-eqz v0, :cond_b8

    goto :goto_b9

    :cond_b8
    const/4 v2, 0x0

    :goto_b9
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setDeltaAttempted(Z)V

    .line 2337
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->select(Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;)V

    return-void
.end method

.method public setClientShallowCommits(Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .line 398
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    .line 399
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    .line 398
    iput-object p1, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->clientShallowCommits:Ljava/util/Set;

    return-void
.end method

.method public setDeltaBaseAsOffset(Z)V
    .registers 2

    .line 446
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->deltaBaseAsOffset:Z

    return-void
.end method

.method public setFilterSpec(Lorg/eclipse/jgit/transport/FilterSpec;)V
    .registers 2

    .line 662
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/FilterSpec;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    return-void
.end method

.method public setIgnoreMissingUninteresting(Z)V
    .registers 2

    .line 621
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->ignoreMissingUninteresting:Z

    return-void
.end method

.method public setIndexDisabled(Z)V
    .registers 2

    .line 594
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->indexDisabled:Z

    return-void
.end method

.method public setObjectCountCallback(Lorg/eclipse/jgit/transport/ObjectCountCallback;)Lorg/eclipse/jgit/internal/storage/pack/PackWriter;
    .registers 2

    .line 387
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->callback:Lorg/eclipse/jgit/transport/ObjectCountCallback;

    return-object p0
.end method

.method public setPackfileUriConfig(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)V
    .registers 2

    .line 670
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    return-void
.end method

.method public setReuseDeltaCommits(Z)V
    .registers 2

    .line 483
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltaCommits:Z

    return-void
.end method

.method public setReuseValidatingObjects(Z)V
    .registers 2

    .line 506
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseValidate:Z

    return-void
.end method

.method public setShallowPack(ILjava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 652
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->shallowPack:Z

    .line 653
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->depth:I

    .line 654
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->unshallowObjects:Ljava/util/Collection;

    return-void
.end method

.method public setTagTargets(Ljava/util/Set;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .line 637
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->tagTargets:Ljava/util/Set;

    return-void
.end method

.method public setThin(Z)V
    .registers 2

    .line 530
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->thin:Z

    return-void
.end method

.method public setUseBitmaps(Z)V
    .registers 2

    .line 574
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->useBitmaps:Z

    return-void
.end method

.method public setUseCachedPacks(Z)V
    .registers 2

    .line 555
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->useCachedPacks:Z

    return-void
.end method

.method public willInclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1017
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    if-eqz p1, :cond_12

    .line 1018
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result p1

    if-nez p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public writeBitmapIndex(Ljava/io/OutputStream;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1107
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    if-eqz v0, :cond_21

    .line 1110
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1111
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;

    invoke-direct {v2, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;-><init>(Ljava/io/OutputStream;)V

    .line 1112
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packcsum:[B

    invoke-virtual {v2, p1, v3}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->write(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;[B)V

    .line 1113
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v2, p1, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeWriting:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p1, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeWriting:J

    return-void

    .line 1108
    :cond_21
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->bitmapsMustBePrepared:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeIndex(Ljava/io/OutputStream;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1084
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->isIndexDisabled()Z

    move-result v0

    if-nez v0, :cond_28

    .line 1087
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1089
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getIndexVersion()I

    move-result v2

    .line 1088
    invoke-static {p1, v2}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->createVersion(Ljava/io/OutputStream;I)Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;

    move-result-object p1

    .line 1090
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->sortByName()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packcsum:[B

    invoke-virtual {p1, v2, v3}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->write(Ljava/util/List;[B)V

    .line 1091
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v2, p1, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeWriting:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p1, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeWriting:J

    return-void

    .line 1085
    :cond_28
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->cachedPacksPreventsIndexCreation:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method writeObject(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1744
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isWritten()Z

    move-result v0

    if-nez v0, :cond_9

    .line 1745
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeObjectImpl(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    :cond_9
    return-void
.end method

.method public writePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    if-nez p1, :cond_7

    .line 1199
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    goto :goto_9

    :cond_7
    move-object/from16 v0, p1

    :goto_9
    if-nez p2, :cond_e

    .line 1201
    sget-object v2, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    goto :goto_10

    :cond_e
    move-object/from16 v2, p2

    :goto_10
    const/4 v3, 0x0

    .line 1203
    iput-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPacks:[Lorg/eclipse/jgit/lib/ObjectIdSet;

    .line 1204
    iput-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeInPackLast:Lorg/eclipse/jgit/lib/ObjectIdSet;

    .line 1206
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    const/4 v4, 0x0

    if-eqz v3, :cond_30

    .line 1207
    iget-boolean v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseDeltas:Z

    if-nez v3, :cond_2e

    .line 1208
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v3}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isReuseObjects()Z

    move-result v3

    if-nez v3, :cond_2e

    .line 1209
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_30

    :cond_2e
    const/4 v3, 0x1

    goto :goto_31

    :cond_30
    move v3, v4

    .line 1211
    :goto_31
    instance-of v5, v0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;

    if-eqz v5, :cond_4c

    if-eqz v3, :cond_42

    .line 1213
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v5}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isDeltaCompress()Z

    move-result v5

    if-eqz v5, :cond_42

    const-wide/16 v5, 0x1f4

    goto :goto_44

    :cond_42
    const-wide/16 v5, 0x3e8

    .line 1215
    :goto_44
    move-object v7, v0

    check-cast v7, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;

    .line 1217
    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 1215
    invoke-virtual {v7, v5, v6, v8}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->setDelayStart(JLjava/util/concurrent/TimeUnit;)V

    :cond_4c
    if-eqz v3, :cond_51

    .line 1221
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForReuse(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 1222
    :cond_51
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v3}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isDeltaCompress()Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 1223
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->searchForDeltas(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 1225
    :cond_5c
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    iput-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->crc32:Ljava/util/zip/CRC32;

    .line 1226
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;

    .line 1228
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->isIndexDisabled()Z

    move-result v3

    if-eqz v3, :cond_6e

    move-object/from16 v3, p3

    goto :goto_77

    .line 1230
    :cond_6e
    new-instance v3, Ljava/util/zip/CheckedOutputStream;

    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->crc32:Ljava/util/zip/CRC32;

    move-object/from16 v6, p3

    invoke-direct {v3, v6, v5}, Ljava/util/zip/CheckedOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Checksum;)V

    .line 1226
    :goto_77
    invoke-direct {v0, v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;-><init>(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;)V

    .line 1233
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    if-nez v3, :cond_83

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectCount()J

    move-result-wide v5

    goto :goto_87

    .line 1234
    :cond_83
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getUnoffloadedObjectCount()J

    move-result-wide v5

    .line 1235
    :goto_87
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iput-wide v5, v3, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalObjects:J

    .line 1236
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->callback:Lorg/eclipse/jgit/transport/ObjectCountCallback;

    if-eqz v3, :cond_92

    .line 1237
    invoke-interface {v3, v5, v6}, Lorg/eclipse/jgit/transport/ObjectCountCallback;->setObjectCount(J)V

    .line 1238
    :cond_92
    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->WRITING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-direct {v1, v3, v2, v5, v6}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->beginPhase(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;Lorg/eclipse/jgit/lib/ProgressMonitor;J)V

    .line 1239
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 1243
    :try_start_9b
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    if-eqz v3, :cond_12b

    .line 1244
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1245
    iget-object v9, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    invoke-static {v9}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->access$0(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;

    move-result-object v9

    .line 1246
    iget-object v10, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    invoke-static {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->access$2(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)Lorg/eclipse/jgit/transport/PacketLineOut;

    move-result-object v10

    const-string v11, "packfile-uris\n"

    .line 1248
    invoke-virtual {v10, v11}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 1249
    iget-object v11, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_bb
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_d6

    .line 1261
    iget-object v9, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    invoke-static {v9}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->access$2(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)Lorg/eclipse/jgit/transport/PacketLineOut;

    move-result-object v9

    invoke-virtual {v9}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeDelim()V

    .line 1262
    iget-object v9, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    invoke-static {v9}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->access$2(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)Lorg/eclipse/jgit/transport/PacketLineOut;

    move-result-object v9

    const-string v10, "packfile\n"

    invoke-virtual {v9, v10}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_12d

    .line 1249
    :cond_d6
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;

    .line 1251
    iget-object v13, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->packfileUriConfig:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    invoke-static {v13}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->access$1(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)Ljava/util/Collection;

    move-result-object v13

    .line 1250
    invoke-interface {v9, v12, v13}, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;->getInfo(Lorg/eclipse/jgit/internal/storage/pack/CachedPack;Ljava/util/Collection;)Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;

    move-result-object v13

    if-eqz v13, :cond_127

    .line 1253
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;->getHash()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v14, 0x20

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 1254
    invoke-virtual {v13}, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;->getUri()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const/16 v14, 0xa

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1253
    invoke-virtual {v10, v12}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 1255
    iget-object v12, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v14, v12, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->offloadedPackfiles:J

    const-wide/16 v16, 0x1

    add-long v14, v14, v16

    iput-wide v14, v12, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->offloadedPackfiles:J

    .line 1256
    iget-object v12, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v14, v12, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->offloadedPackfileSize:J

    invoke-virtual {v13}, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;->getSize()J

    move-result-wide v16

    add-long v14, v14, v16

    iput-wide v14, v12, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->offloadedPackfileSize:J

    goto :goto_bb

    .line 1258
    :cond_127
    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_bb

    .line 1264
    :cond_12b
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    :goto_12d
    const/4 v9, 0x2

    .line 1267
    invoke-virtual {v0, v9, v5, v6}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeFileHeader(IJ)V

    .line 1268
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->flush()V

    .line 1270
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeObjects(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;)V

    .line 1271
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->edgeObjects:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_147

    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_14f

    .line 1272
    :cond_147
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v5, v5, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    array-length v6, v5

    move v9, v4

    :goto_14d
    if-lt v9, v6, :cond_1e4

    .line 1279
    :cond_14f
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->cachedPacks:Ljava/util/List;

    invoke-static {v6}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    iput-object v6, v5, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedPacks:Ljava/util/List;

    .line 1280
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_15d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1ba

    .line 1287
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeChecksum(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;)V

    .line 1288
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->flush()V
    :try_end_169
    .catchall {:try_start_9b .. :try_end_169} :catchall_1f6

    .line 1290
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v7

    iput-wide v5, v3, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeWriting:J

    .line 1291
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->depth:I

    iput v5, v3, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->depth:I

    .line 1293
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v3, v3, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    array-length v5, v3

    :goto_17d
    if-lt v4, v5, :cond_190

    .line 1303
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->length()J

    move-result-wide v4

    iput-wide v4, v3, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalBytes:J

    .line 1304
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    .line 1305
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->endPhase(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return-void

    .line 1293
    :cond_190
    aget-object v6, v3, v4

    if-nez v6, :cond_195

    goto :goto_1b7

    .line 1296
    :cond_195
    iget-wide v7, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    iget-wide v9, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedDeltas:J

    add-long/2addr v7, v9

    iput-wide v7, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    .line 1297
    iget-object v7, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v8, v7, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedObjects:J

    iget-wide v10, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedObjects:J

    add-long/2addr v8, v10

    iput-wide v8, v7, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedObjects:J

    .line 1298
    iget-object v7, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v8, v7, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedDeltas:J

    iget-wide v10, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedDeltas:J

    add-long/2addr v8, v10

    iput-wide v8, v7, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedDeltas:J

    .line 1299
    iget-object v7, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v8, v7, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalDeltas:J

    iget-wide v10, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    add-long/2addr v8, v10

    iput-wide v8, v7, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalDeltas:J

    :goto_1b7
    add-int/lit8 v4, v4, 0x1

    goto :goto_17d

    .line 1280
    :cond_1ba
    :try_start_1ba
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;

    .line 1281
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;->getDeltaCount()J

    move-result-wide v9

    .line 1282
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v11, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedObjects:J

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;->getObjectCount()J

    move-result-wide v13

    add-long/2addr v11, v13

    iput-wide v11, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedObjects:J

    .line 1283
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v11, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedDeltas:J

    add-long/2addr v11, v9

    iput-wide v11, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedDeltas:J

    .line 1284
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v11, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalDeltas:J

    add-long/2addr v11, v9

    iput-wide v11, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalDeltas:J

    .line 1285
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->reuseSupport:Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;

    invoke-interface {v6, v0, v5}, Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;->copyPackAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/CachedPack;)V

    goto/16 :goto_15d

    .line 1272
    :cond_1e4
    aget-object v10, v5, v9

    if-nez v10, :cond_1e9

    goto :goto_1f2

    .line 1275
    :cond_1e9
    iget-object v11, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v12, v11, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->thinPackBytes:J

    iget-wide v14, v10, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->bytes:J

    add-long/2addr v12, v14

    iput-wide v12, v11, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->thinPackBytes:J
    :try_end_1f2
    .catchall {:try_start_1ba .. :try_end_1f2} :catchall_1f6

    :goto_1f2
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_14d

    :catchall_1f6
    move-exception v0

    .line 1290
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v7

    iput-wide v5, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeWriting:J

    .line 1291
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget v3, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->depth:I

    iput v3, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->depth:I

    .line 1293
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v2, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    array-length v3, v2

    :goto_20b
    if-ge v4, v3, :cond_237

    aget-object v5, v2, v4

    if-nez v5, :cond_212

    goto :goto_234

    .line 1296
    :cond_212
    iget-wide v6, v5, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    iget-wide v8, v5, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedDeltas:J

    add-long/2addr v6, v8

    iput-wide v6, v5, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    .line 1297
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v7, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedObjects:J

    iget-wide v9, v5, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedObjects:J

    add-long/2addr v7, v9

    iput-wide v7, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedObjects:J

    .line 1298
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v7, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedDeltas:J

    iget-wide v9, v5, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedDeltas:J

    add-long/2addr v7, v9

    iput-wide v7, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedDeltas:J

    .line 1299
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->stats:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v7, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalDeltas:J

    iget-wide v9, v5, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    add-long/2addr v7, v9

    iput-wide v7, v6, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalDeltas:J

    :goto_234
    add-int/lit8 v4, v4, 0x1

    goto :goto_20b

    .line 1301
    :cond_237
    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriter.AnonymousClass1 (org.eclipse.jgit.internal.storage.pack.PackWriter$1)
.class Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;
.super Ljava/lang/Object;
.source "PackWriter.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->lambda$0()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/internal/storage/pack/PackWriter;",
        ">;"
    }
.end annotation


# instance fields
.field private final it:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/lang/ref/WeakReference<",
            "Lorg/eclipse/jgit/internal/storage/pack/PackWriter;",
            ">;>;"
        }
    .end annotation
.end field

.field private next:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->access$0()Ljava/util/Map;

    move-result-object v0

    .line 150
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;->it:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 156
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;->next:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 159
    :cond_6
    :goto_6
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;->it:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x0

    return v0

    .line 160
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;->it:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 161
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;->next:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    if-eqz v0, :cond_23

    return v1

    .line 165
    :cond_23
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;->it:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_6
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;->next()Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/internal/storage/pack/PackWriter;
    .registers 3

    .line 172
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 173
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;->next:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    const/4 v1, 0x0

    .line 174
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$1;->next:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    return-object v0

    .line 177
    :cond_c
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 2

    .line 182
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriter.AnonymousClass2 (org.eclipse.jgit.internal.storage.pack.PackWriter$2)
.class Lorg/eclipse/jgit/internal/storage/pack/PackWriter$2;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "PackWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectSet()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3

    .line 741
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$2;->this$0:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriter.DepthAwareVisitationPolicy (org.eclipse.jgit.internal.storage.pack.PackWriter$DepthAwareVisitationPolicy)
.class Lorg/eclipse/jgit/internal/storage/pack/PackWriter$DepthAwareVisitationPolicy;
.super Ljava/lang/Object;
.source "PackWriter.java"

# interfaces
.implements Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/PackWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DepthAwareVisitationPolicy"
.end annotation


# instance fields
.field private final lowestDepthVisited:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;)V
    .registers 3

    .line 940
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 936
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$DepthAwareVisitationPolicy;->lowestDepthVisited:Ljava/util/Map;

    .line 941
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/ObjectWalk;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$DepthAwareVisitationPolicy;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    return-void
.end method


# virtual methods
.method public shouldVisit(Lorg/eclipse/jgit/revwalk/RevObject;)Z
    .registers 4

    .line 946
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$DepthAwareVisitationPolicy;->lowestDepthVisited:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    const/4 v0, 0x1

    if-nez p1, :cond_c

    return v0

    .line 950
    :cond_c
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$DepthAwareVisitationPolicy;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->getTreeDepth()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ge v1, p1, :cond_19

    return v0

    :cond_19
    const/4 p1, 0x0

    return p1
.end method

.method public visited(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 4

    .line 955
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$DepthAwareVisitationPolicy;->lowestDepthVisited:Ljava/util/Map;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$DepthAwareVisitationPolicy;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->getTreeDepth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriter.MutableState (org.eclipse.jgit.internal.storage.pack.PackWriter$MutableState)
.class Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;
.super Ljava/lang/Object;
.source "PackWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/PackWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MutableState"
.end annotation


# static fields
.field private static final OBJECT_TO_PACK_SIZE:J = 0x78L


# instance fields
.field private volatile phase:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

.field private final totalDeltaSearchBytes:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;)V
    .registers 6

    .line 2443
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->this$0:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2444
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->COUNTING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->phase:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    .line 2445
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isDeltaCompress()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 2446
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getThreads()I

    move-result v0

    if-gtz v0, :cond_21

    .line 2448
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    :cond_21
    int-to-long v0, v0

    .line 2449
    iget-object v2, p1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v2}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaSearchMemoryLimit()J

    move-result-wide v2

    mul-long/2addr v0, v2

    .line 2450
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBigFileThreshold()I

    move-result p1

    int-to-long v2, p1

    add-long/2addr v0, v2

    .line 2449
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->totalDeltaSearchBytes:J

    goto :goto_38

    :cond_34
    const-wide/16 v0, 0x0

    .line 2452
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->totalDeltaSearchBytes:J

    :goto_38
    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;)V
    .registers 2

    .line 2441
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->phase:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    return-void
.end method


# virtual methods
.method snapshot()Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;
    .registers 6

    .line 2457
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->this$0:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->objectsLists:[Lorg/eclipse/jgit/util/BlockList;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_2d

    const/4 v3, 0x1

    .line 2459
    aget-object v3, v0, v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v3, v1

    const/4 v1, 0x2

    .line 2460
    aget-object v1, v0, v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v1

    int-to-long v1, v1

    add-long/2addr v3, v1

    const/4 v1, 0x3

    .line 2461
    aget-object v1, v0, v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v1

    int-to-long v1, v1

    add-long/2addr v3, v1

    const/4 v1, 0x4

    .line 2462
    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    int-to-long v0, v0

    add-long v1, v3, v0

    :cond_2d
    const-wide/16 v3, 0x78

    mul-long/2addr v1, v3

    .line 2467
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->phase:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    .line 2468
    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->COMPRESSING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    if-ne v0, v3, :cond_39

    .line 2469
    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->totalDeltaSearchBytes:J

    add-long/2addr v1, v3

    .line 2470
    :cond_39
    new-instance v3, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$MutableState;->this$0:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    invoke-direct {v3, v4, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;-><init>(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;J)V

    return-object v3
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriter.PackfileUriConfig (org.eclipse.jgit.internal.storage.pack.PackWriter$PackfileUriConfig)
.class public Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;
.super Ljava/lang/Object;
.source "PackWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/PackWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PackfileUriConfig"
.end annotation


# instance fields
.field private final cachedPackUriProvider:Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;

.field private final pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

.field private final protocolsSupported:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/transport/PacketLineOut;Ljava/util/Collection;Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/PacketLineOut;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;",
            ")V"
        }
    .end annotation

    .line 2552
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2555
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    .line 2556
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->protocolsSupported:Ljava/util/Collection;

    .line 2557
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->cachedPackUriProvider:Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;
    .registers 1

    .line 2541
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->cachedPackUriProvider:Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;

    return-object p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)Ljava/util/Collection;
    .registers 1

    .line 2538
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->protocolsSupported:Ljava/util/Collection;

    return-object p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)Lorg/eclipse/jgit/transport/PacketLineOut;
    .registers 1

    .line 2535
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    return-object p0
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriter.PackingPhase (org.eclipse.jgit.internal.storage.pack.PackWriter$PackingPhase)
.class public final enum Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;
.super Ljava/lang/Enum;
.source "PackWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/PackWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PackingPhase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BUILDING_BITMAPS:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

.field public static final enum COMPRESSING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

.field public static final enum COUNTING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

.field public static final enum FINDING_SOURCES:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

.field public static final enum GETTING_SIZES:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

.field public static final enum WRITING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 2476
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    const-string v1, "COUNTING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;-><init>(Ljava/lang/String;I)V

    .line 2477
    sput-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->COUNTING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    .line 2479
    new-instance v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    const-string v3, "GETTING_SIZES"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;-><init>(Ljava/lang/String;I)V

    .line 2480
    sput-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->GETTING_SIZES:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    .line 2482
    new-instance v3, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    const-string v5, "FINDING_SOURCES"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;-><init>(Ljava/lang/String;I)V

    .line 2483
    sput-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->FINDING_SOURCES:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    .line 2485
    new-instance v5, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    const-string v7, "COMPRESSING"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;-><init>(Ljava/lang/String;I)V

    .line 2486
    sput-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->COMPRESSING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    .line 2488
    new-instance v7, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    const-string v9, "WRITING"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;-><init>(Ljava/lang/String;I)V

    .line 2489
    sput-object v7, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->WRITING:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    .line 2491
    new-instance v9, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    const-string v11, "BUILDING_BITMAPS"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;-><init>(Ljava/lang/String;I)V

    .line 2492
    sput-object v9, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->BUILDING_BITMAPS:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    const/4 v11, 0x6

    new-array v11, v11, [Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    .line 2475
    sput-object v11, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->ENUM$VALUES:[Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 2475
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;->ENUM$VALUES:[Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriter.State (org.eclipse.jgit.internal.storage.pack.PackWriter$State)
.class public Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;
.super Ljava/lang/Object;
.source "PackWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/PackWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "State"
.end annotation


# instance fields
.field private final bytesUsed:J

.field private final phase:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;J)V
    .registers 5

    .line 2501
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;->this$0:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2502
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;->phase:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    .line 2503
    iput-wide p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;->bytesUsed:J

    return-void
.end method


# virtual methods
.method public estimateBytesUsed()J
    .registers 3

    .line 2518
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;->bytesUsed:J

    return-wide v0
.end method

.method public getConfig()Lorg/eclipse/jgit/storage/pack/PackConfig;
    .registers 2

    .line 2508
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;->this$0:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-object v0
.end method

.method public getPhase()Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;
    .registers 2

    .line 2513
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;->phase:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 2524
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PackWriter.State["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;->phase:Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackingPhase;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", memory="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$State;->bytesUsed:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriter$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.pack.PackWriter$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Iterable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 2

    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->lambda$0()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriter$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.pack.PackWriter$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->lambda$2(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;Ljava/util/List;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriter$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.storage.pack.PackWriter$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/pack/PackWriter$$ExternalSyntheticLambda2;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->lambda$1(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)I

    move-result p1

    return p1
.end method
