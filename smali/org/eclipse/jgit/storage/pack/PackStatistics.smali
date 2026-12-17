###### Class org.eclipse.jgit.storage.pack.PackStatistics (org.eclipse.jgit.storage.pack.PackStatistics)
.class public Lorg/eclipse/jgit/storage/pack/PackStatistics;
.super Ljava/lang/Object;
.source "PackStatistics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;,
        Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;
    }
.end annotation


# instance fields
.field private statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;)V
    .registers 2

    .line 326
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 333
    iput-object p1, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    return-void
.end method


# virtual methods
.method public byObjectType(I)Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;
    .registers 4

    .line 550
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;

    iget-object v1, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v1, v1, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    aget-object p1, v1, p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;-><init>(Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;)V

    return-object v0
.end method

.method public getAdvertised()J
    .registers 3

    .line 343
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->advertised:J

    return-wide v0
.end method

.method public getBitmapIndexMisses()J
    .registers 3

    .line 482
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->bitmapIndexMisses:J

    return-wide v0
.end method

.method public getClientShallowCommits()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 418
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->clientShallowCommits:Ljava/util/Set;

    return-object v0
.end method

.method public getDeltaSearchNonEdgeObjects()I
    .registers 2

    .line 448
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->deltaSearchNonEdgeObjects:I

    return v0
.end method

.method public getDeltasFound()I
    .registers 2

    .line 460
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->deltasFound:I

    return v0
.end method

.method public getDepth()I
    .registers 2

    .line 568
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->depth:I

    return v0
.end method

.method public getHaves()J
    .registers 3

    .line 363
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->haves:J

    return-wide v0
.end method

.method public getInterestingObjects()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 395
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->interestingObjects:Ljava/util/Set;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 5

    .line 694
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->packWriterStatistics:Ljava/lang/String;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    .line 695
    iget-object v2, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v2, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalObjects:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 696
    iget-object v2, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v2, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalDeltas:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 697
    iget-object v2, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v2, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedObjects:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 698
    iget-object v2, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v2, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedDeltas:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    .line 694
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNotAdvertisedWants()J
    .registers 3

    .line 373
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->notAdvertisedWants:J

    return-wide v0
.end method

.method public getObjectTypes()Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;",
            ">;"
        }
    .end annotation

    .line 707
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x3

    .line 708
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;

    .line 709
    iget-object v4, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v4, v4, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    aget-object v1, v4, v1

    invoke-direct {v3, v1}, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;-><init>(Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;)V

    .line 708
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    .line 710
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;

    .line 711
    iget-object v4, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v4, v4, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    aget-object v1, v4, v1

    invoke-direct {v3, v1}, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;-><init>(Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;)V

    .line 710
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x4

    .line 712
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;

    .line 713
    iget-object v4, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v4, v4, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    aget-object v1, v4, v1

    invoke-direct {v3, v1}, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;-><init>(Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;)V

    .line 712
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    .line 714
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;

    .line 715
    iget-object v4, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v4, v4, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    aget-object v1, v4, v1

    invoke-direct {v3, v1}, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;-><init>(Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;)V

    .line 714
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public getOffloadedPackfiles()J
    .registers 3

    .line 656
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->offloadedPackfiles:J

    return-wide v0
.end method

.method public getOffloadedPackfilesSize()J
    .registers 3

    .line 664
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->offloadedPackfileSize:J

    return-wide v0
.end method

.method public getReachabilityCheckDuration()J
    .registers 3

    .line 640
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reachabilityCheckDuration:J

    return-wide v0
.end method

.method public getReusedDeltas()J
    .registers 3

    .line 516
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedDeltas:J

    return-wide v0
.end method

.method public getReusedObjects()J
    .registers 3

    .line 503
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedObjects:J

    return-wide v0
.end method

.method public getReusedPacks()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPack;",
            ">;"
        }
    .end annotation

    .line 428
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reusedPacks:Ljava/util/List;

    return-object v0
.end method

.method public getRootCommits()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 437
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->rootCommits:Ljava/util/Set;

    return-object v0
.end method

.method public getThinPackBytes()J
    .registers 3

    .line 539
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->thinPackBytes:J

    return-wide v0
.end method

.method public getTimeCompressing()J
    .registers 3

    .line 616
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeCompressing:J

    return-wide v0
.end method

.method public getTimeCounting()J
    .registers 3

    .line 580
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeCounting:J

    return-wide v0
.end method

.method public getTimeNegotiating()J
    .registers 3

    .line 385
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeNegotiating:J

    return-wide v0
.end method

.method public getTimeSearchingForReuse()J
    .registers 3

    .line 592
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeSearchingForReuse:J

    return-wide v0
.end method

.method public getTimeSearchingForSizes()J
    .registers 3

    .line 605
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeSearchingForSizes:J

    return-wide v0
.end method

.method public getTimeTotal()J
    .registers 5

    .line 673
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeCounting:J

    iget-object v2, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v2, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeSearchingForReuse:J

    add-long/2addr v0, v2

    .line 674
    iget-object v2, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v2, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeSearchingForSizes:J

    add-long/2addr v0, v2

    iget-object v2, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v2, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeCompressing:J

    add-long/2addr v0, v2

    .line 675
    iget-object v2, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v2, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeWriting:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getTimeWriting()J
    .registers 3

    .line 628
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeWriting:J

    return-wide v0
.end method

.method public getTotalBytes()J
    .registers 3

    .line 526
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalBytes:J

    return-wide v0
.end method

.method public getTotalDeltas()J
    .registers 3

    .line 492
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalDeltas:J

    return-wide v0
.end method

.method public getTotalObjects()J
    .registers 3

    .line 470
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->totalObjects:J

    return-wide v0
.end method

.method public getTransferRate()D
    .registers 7

    .line 685
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackStatistics;->getTotalBytes()J

    move-result-wide v0

    long-to-double v0, v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/pack/PackStatistics;->getTimeWriting()J

    move-result-wide v2

    long-to-double v2, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public getTreesTraversed()J
    .registers 3

    .line 648
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->treesTraversed:J

    return-wide v0
.end method

.method public getUninterestingObjects()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 407
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-object v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->uninterestingObjects:Ljava/util/Set;

    return-object v0
.end method

.method public getWants()J
    .registers 3

    .line 353
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->wants:J

    return-wide v0
.end method

.method public isShallow()Z
    .registers 2

    .line 559
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    iget v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->depth:I

    if-lez v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.storage.pack.PackStatistics.Accumulator (org.eclipse.jgit.storage.pack.PackStatistics$Accumulator)
.class public Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;
.super Ljava/lang/Object;
.source "PackStatistics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/storage/pack/PackStatistics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Accumulator"
.end annotation


# instance fields
.field public advertised:J

.field public bitmapIndexMisses:J

.field public clientShallowCommits:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field public deltaSearchNonEdgeObjects:I

.field public deltasFound:I

.field public depth:I

.field public haves:J

.field public interestingObjects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field public notAdvertisedWants:J

.field public objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

.field public offloadedPackfileSize:J

.field public offloadedPackfiles:J

.field public reachabilityCheckDuration:J

.field public reusedDeltas:J

.field public reusedObjects:J

.field public reusedPacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPack;",
            ">;"
        }
    .end annotation
.end field

.field public rootCommits:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field public thinPackBytes:J

.field public timeCompressing:J

.field public timeCounting:J

.field public timeNegotiating:J

.field public timeSearchingForReuse:J

.field public timeSearchingForSizes:J

.field public timeWriting:J

.field public totalBytes:J

.field public totalDeltas:J

.field public totalObjects:J

.field public treesTraversed:J

.field public uninterestingObjects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field public wants:J


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    new-array v0, v0, [Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    .line 309
    iput-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    .line 310
    new-instance v1, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    invoke-direct {v1}, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;-><init>()V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 311
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    new-instance v1, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    invoke-direct {v1}, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;-><init>()V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 312
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    new-instance v1, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    invoke-direct {v1}, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;-><init>()V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 313
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->objectTypes:[Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    new-instance v1, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    invoke-direct {v1}, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;-><init>()V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    return-void
.end method

###### Class org.eclipse.jgit.storage.pack.PackStatistics.ObjectType (org.eclipse.jgit.storage.pack.PackStatistics$ObjectType)
.class public Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;
.super Ljava/lang/Object;
.source "PackStatistics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/storage/pack/PackStatistics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ObjectType"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;
    }
.end annotation


# instance fields
.field private objectType:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;)V
    .registers 2

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput-object p1, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;->objectType:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    return-void
.end method


# virtual methods
.method public getBytes()J
    .registers 3

    .line 153
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;->objectType:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->bytes:J

    return-wide v0
.end method

.method public getDeltaBytes()J
    .registers 3

    .line 161
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;->objectType:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->deltaBytes:J

    return-wide v0
.end method

.method public getDeltas()J
    .registers 3

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;->objectType:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntDeltas:J

    return-wide v0
.end method

.method public getObjects()J
    .registers 3

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;->objectType:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->cntObjects:J

    return-wide v0
.end method

.method public getReusedDeltas()J
    .registers 3

    .line 144
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;->objectType:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedDeltas:J

    return-wide v0
.end method

.method public getReusedObjects()J
    .registers 3

    .line 134
    iget-object v0, p0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;->objectType:Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;->reusedObjects:J

    return-wide v0
.end method

###### Class org.eclipse.jgit.storage.pack.PackStatistics.ObjectType.Accumulator (org.eclipse.jgit.storage.pack.PackStatistics$ObjectType$Accumulator)
.class public Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType$Accumulator;
.super Ljava/lang/Object;
.source "PackStatistics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/storage/pack/PackStatistics$ObjectType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Accumulator"
.end annotation


# instance fields
.field public bytes:J

.field public cntDeltas:J

.field public cntObjects:J

.field public deltaBytes:J

.field public reusedDeltas:J

.field public reusedObjects:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
