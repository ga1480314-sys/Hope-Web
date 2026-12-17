###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackDescription (org.eclipse.jgit.internal.storage.dfs.DfsPackDescription)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
.super Ljava/lang/Object;
.source "DfsPackDescription.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$internal$storage$dfs$DfsObjDatabase$PackSource:[I


# instance fields
.field private blockSizeMap:[I

.field private deltaCount:J

.field private estimatedPackSize:J

.field private extensions:I

.field private indexVersion:I

.field private lastModified:J

.field private maxUpdateIndex:J

.field private minUpdateIndex:J

.field private objectCount:J

.field private final packName:Ljava/lang/String;

.field private packSource:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

.field private packStats:Lorg/eclipse/jgit/storage/pack/PackStatistics;

.field private refStats:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

.field private final repoDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

.field private sizeMap:[J


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$internal$storage$dfs$DfsObjDatabase$PackSource()[I
    .registers 3

    .line 33
    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$dfs$DfsObjDatabase$PackSource:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->values()[Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->COMPACT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC_REST:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->INSERT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->RECEIVE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    :try_start_39
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_42
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_42} :catch_42

    :catch_42
    sput-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$dfs$DfsObjDatabase$PackSource:[I

    return-object v0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)V
    .registers 5

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->repoDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    const/16 p1, 0x2e

    .line 171
    invoke-virtual {p2, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    if-gez p1, :cond_e

    goto :goto_13

    :cond_e
    const/4 v0, 0x0

    .line 172
    invoke-virtual {p2, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    :goto_13
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packName:Ljava/lang/String;

    .line 173
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packSource:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    .line 175
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->values()[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object p1

    array-length p1, p1

    .line 176
    new-array p2, p1, [J

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->sizeMap:[J

    .line 177
    new-array p1, p1, [I

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->blockSizeMap:[I

    return-void
.end method

.method static isGC(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Z
    .registers 2

    .line 533
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$dfs$DfsObjDatabase$PackSource()[I

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x4

    if-eq p0, v0, :cond_12

    const/4 v0, 0x5

    if-eq p0, v0, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)I
    .registers 6

    .line 69
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v0

    .line 70
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v1

    if-ne v0, v1, :cond_24

    .line 76
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->isGC(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 77
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide v0

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result v0

    if-eqz v0, :cond_24

    return v0

    .line 84
    :cond_24
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getLastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getLastModified()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result v0

    if-eqz v0, :cond_34

    return v0

    .line 92
    :cond_34
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getObjectCount()J

    move-result-wide v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getObjectCount()J

    move-result-wide p0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$2(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)I
    .registers 6

    .line 99
    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->DEFAULT_COMPARATOR:Ljava/util/Comparator;

    invoke-interface {v0}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object v0

    .line 100
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_15

    return v0

    .line 106
    :cond_15
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getMaxUpdateIndex()J

    move-result-wide v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getMaxUpdateIndex()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result v0

    if-eqz v0, :cond_25

    return v0

    .line 112
    :cond_25
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getLastModified()J

    move-result-wide v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getLastModified()J

    move-result-wide p0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$3(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)I
    .registers 4

    .line 118
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v0

    .line 119
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v1

    if-ne v0, v1, :cond_22

    .line 121
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->isGC(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 125
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide v0

    sget-object p1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide p0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result p0

    return p0

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method public static objectLookupComparator()Ljava/util/Comparator;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .line 48
    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->DEFAULT_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->objectLookupComparator(Ljava/util/Comparator;)Ljava/util/Comparator;

    move-result-object v0

    return-object v0
.end method

.method public static objectLookupComparator(Ljava/util/Comparator;)Ljava/util/Comparator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;",
            ">;)",
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .line 67
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda2;-><init>()V

    .line 66
    invoke-static {v0, p0}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;Ljava/util/Comparator;)Ljava/util/Comparator;

    move-result-object p0

    .line 68
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/Comparator;->thenComparing(Ljava/util/Comparator;)Ljava/util/Comparator;

    move-result-object p0

    return-object p0
.end method

.method static reftableComparator()Ljava/util/Comparator;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda1;-><init>()V

    return-object v0
.end method

.method static reuseComparator()Ljava/util/Comparator;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .line 117
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda0;-><init>()V

    return-object v0
.end method


# virtual methods
.method public addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    .registers 3

    .line 196
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->extensions:I

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getBit()I

    move-result p1

    or-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->extensions:I

    return-void
.end method

.method public clearPackStats()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 2

    const/4 v0, 0x0

    .line 489
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packStats:Lorg/eclipse/jgit/storage/pack/PackStatistics;

    .line 490
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->refStats:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 524
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 525
    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 526
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packName:Ljava/lang/String;

    iget-object v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 527
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getRepositoryDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getRepositoryDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_21

    const/4 p1, 0x1

    return p1

    :cond_21
    return v1
.end method

.method public getBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)I
    .registers 4

    .line 358
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getPosition()I

    move-result p1

    .line 359
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->blockSizeMap:[I

    array-length v1, v0

    if-ge p1, v1, :cond_c

    aget p1, v0, p1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    return p1
.end method

.method public getDeltaCount()J
    .registers 3

    .line 431
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->deltaCount:J

    return-wide v0
.end method

.method public getEstimatedPackSize()J
    .registers 3

    .line 401
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->estimatedPackSize:J

    return-wide v0
.end method

.method public getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;
    .registers 4

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packName:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J
    .registers 5

    .line 345
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getPosition()I

    move-result p1

    .line 346
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->sizeMap:[J

    array-length v1, v0

    if-ge p1, v1, :cond_c

    aget-wide v1, v0, p1

    goto :goto_e

    :cond_c
    const-wide/16 v1, 0x0

    :goto_e
    return-wide v1
.end method

.method public getIndexVersion()I
    .registers 2

    .line 500
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->indexVersion:I

    return v0
.end method

.method public getLastModified()J
    .registers 3

    .line 261
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->lastModified:J

    return-wide v0
.end method

.method public getMaxUpdateIndex()J
    .registers 3

    .line 303
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->maxUpdateIndex:J

    return-wide v0
.end method

.method public getMinUpdateIndex()J
    .registers 3

    .line 282
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->minUpdateIndex:J

    return-wide v0
.end method

.method public getObjectCount()J
    .registers 3

    .line 410
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->objectCount:J

    return-wide v0
.end method

.method public getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;
    .registers 2

    .line 240
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packSource:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    return-object v0
.end method

.method public getPackStats()Lorg/eclipse/jgit/storage/pack/PackStatistics;
    .registers 2

    .line 455
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packStats:Lorg/eclipse/jgit/storage/pack/PackStatistics;

    return-object v0
.end method

.method public getReftableStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;
    .registers 2

    .line 472
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->refStats:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    return-object v0
.end method

.method public getRepositoryDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;
    .registers 2

    .line 186
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->repoDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    return-object v0
.end method

.method public getStreamKey(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;
    .registers 4

    .line 229
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getRepositoryDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->of(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    move-result-object p1

    return-object p1
.end method

.method public hasFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Z
    .registers 3

    .line 207
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->extensions:I

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getBit()I

    move-result p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .registers 2

    .line 518
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public setBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 5

    .line 373
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getPosition()I

    move-result p1

    .line 374
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->blockSizeMap:[I

    array-length v1, v0

    if-lt p1, v1, :cond_11

    add-int/lit8 v1, p1, 0x1

    .line 375
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->blockSizeMap:[I

    .line 377
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->blockSizeMap:[I

    const/4 v1, 0x0

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    aput p2, v0, p1

    return-object p0
.end method

.method public setDeltaCount(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 5

    const-wide/16 v0, 0x0

    .line 442
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->deltaCount:J

    return-object p0
.end method

.method public setEstimatedPackSize(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 5

    const-wide/16 v0, 0x0

    .line 390
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->estimatedPackSize:J

    return-object p0
.end method

.method public setFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 7

    .line 329
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getPosition()I

    move-result p1

    .line 330
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->sizeMap:[J

    array-length v1, v0

    if-lt p1, v1, :cond_11

    add-int/lit8 v1, p1, 0x1

    .line 331
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->sizeMap:[J

    .line 333
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->sizeMap:[J

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    aput-wide p2, v0, p1

    return-object p0
.end method

.method public setIndexVersion(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 2

    .line 511
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->indexVersion:I

    return-object p0
.end method

.method public setLastModified(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 3

    .line 272
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->lastModified:J

    return-object p0
.end method

.method public setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 3

    .line 314
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->maxUpdateIndex:J

    return-object p0
.end method

.method public setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 3

    .line 293
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->minUpdateIndex:J

    return-object p0
.end method

.method public setObjectCount(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 5

    const-wide/16 v0, 0x0

    .line 421
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->objectCount:J

    return-object p0
.end method

.method public setPackSource(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 2

    .line 251
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packSource:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    return-object p0
.end method

.method setPackStats(Lorg/eclipse/jgit/storage/pack/PackStatistics;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 5

    .line 459
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->packStats:Lorg/eclipse/jgit/storage/pack/PackStatistics;

    .line 460
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackStatistics;->getTotalBytes()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 461
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackStatistics;->getTotalObjects()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setObjectCount(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 462
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackStatistics;->getTotalDeltas()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setDeltaCount(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    return-object p0
.end method

.method setReftableStats(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;)V
    .registers 5

    .line 476
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->refStats:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    .line 477
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->minUpdateIndex()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 478
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->maxUpdateIndex()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 479
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->totalBytes()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 480
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refBlockSize()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 545
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackDescription$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.dfs.DfsPackDescription$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda0;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->lambda$3(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackDescription$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.dfs.DfsPackDescription$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda1;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->lambda$2(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackDescription$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.storage.dfs.DfsPackDescription$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackDescription$$ExternalSyntheticLambda3 (org.eclipse.jgit.internal.storage.dfs.DfsPackDescription$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription$$ExternalSyntheticLambda3;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->lambda$1(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)I

    move-result p1

    return p1
.end method
