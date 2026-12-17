###### Class org.eclipse.jgit.internal.storage.pack.PackWriterBitmapPreparer (org.eclipse.jgit.internal.storage.pack.PackWriterBitmapPreparer)
.class Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;
.super Ljava/lang/Object;
.source "PackWriterBitmapPreparer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;,
        Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;
    }
.end annotation


# static fields
.field private static final DAY_IN_SECONDS:I = 0x15180

.field private static final DISTANCE_THRESHOLD:I = 0x7d0

.field private static final ORDER_BY_REVERSE_TIMESTAMP:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

.field private final bitmapRemapper:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

.field private final commitBitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

.field private final contiguousCommitCount:I

.field private final distantCommitSpan:I

.field private final excessiveBranchCount:I

.field private final inactiveBranchTimestamp:J

.field private final pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private final reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private final recentCommitCount:I

.field private final recentCommitSpan:I

.field private final want:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private final writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 63
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->ORDER_BY_REVERSE_TIMESTAMP:Ljava/util/Comparator;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Lorg/eclipse/jgit/storage/pack/PackConfig;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ObjectReader;",
            "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/storage/pack/PackConfig;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 87
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    .line 88
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 89
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->want:Ljava/util/Set;

    .line 90
    new-instance p3, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-direct {p3, p2}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)V

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->commitBitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    .line 92
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;

    move-result-object p1

    .line 91
    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->newPackBitmapIndex(Lorg/eclipse/jgit/lib/BitmapIndex;Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->bitmapRemapper:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

    .line 93
    new-instance p2, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)V

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    .line 94
    invoke-virtual {p5}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapContiguousCommitCount()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->contiguousCommitCount:I

    .line 95
    invoke-virtual {p5}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapRecentCommitCount()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->recentCommitCount:I

    .line 96
    invoke-virtual {p5}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapRecentCommitSpan()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->recentCommitSpan:I

    .line 97
    invoke-virtual {p5}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapDistantCommitSpan()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->distantCommitSpan:I

    .line 98
    invoke-virtual {p5}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapExcessiveBranchCount()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->excessiveBranchCount:I

    .line 99
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/SystemReader;->getCurrentTime()J

    move-result-wide p1

    .line 100
    invoke-virtual {p5}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getBitmapInactiveBranchAgeInDays()I

    move-result p3

    const p4, 0x15180

    mul-int/2addr p3, p4

    int-to-long p3, p3

    const-wide/16 v0, 0x3e8

    .line 102
    div-long/2addr p1, v0

    sub-long/2addr p1, p3

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->inactiveBranchTimestamp:J

    return-void
.end method

.method private captureOldAndNewCommits(Lorg/eclipse/jgit/revwalk/RevWalk;ILjava/util/Set;)Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            "I",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    .line 385
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->commitBitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->newBitmapBuilder()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object v6

    .line 386
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 387
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->bitmapRemapper:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_91

    .line 408
    new-instance v5, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->want:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 409
    new-instance v3, Ljava/util/HashSet;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->want:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-direct {v3, v0}, Ljava/util/HashSet;-><init>(I)V

    .line 410
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->want:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_34
    :goto_34
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_66

    .line 425
    new-instance p3, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;

    invoke-direct {p3, v6}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;-><init>(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 426
    new-array p3, p2, [Lorg/eclipse/jgit/revwalk/RevCommit;

    move v4, p2

    .line 429
    :goto_45
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p2

    if-eqz p2, :cond_58

    if-gtz v4, :cond_4e

    goto :goto_58

    :cond_4e
    add-int/lit8 v4, v4, -0x1

    .line 430
    aput-object p2, p3, v4

    .line 431
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {p2, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_45

    .line 435
    :cond_58
    :goto_58
    sget-object p1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->ORDER_BY_REVERSE_TIMESTAMP:Ljava/util/Comparator;

    invoke-static {v5, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 436
    new-instance p1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;

    move-object v1, p1

    move-object v2, v3

    move-object v3, p3

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;-><init>(Ljava/util/Set;[Lorg/eclipse/jgit/revwalk/RevCommit;ILjava/util/List;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Ljava/util/List;)V

    return-object p1

    .line 410
    :cond_66
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/AnyObjectId;

    .line 411
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 412
    instance-of v4, v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v4, :cond_34

    invoke-interface {v6, v0}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-nez v4, :cond_34

    .line 413
    invoke-interface {p3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_85

    goto :goto_34

    .line 417
    :cond_85
    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 418
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 419
    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 420
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_34

    .line 387
    :cond_91
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;

    .line 389
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;->getFlags()I

    move-result v3

    and-int/2addr v3, v2

    if-eq v3, v2, :cond_a0

    goto/16 :goto_11

    .line 392
    :cond_a0
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v3

    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v3

    .line 393
    instance-of v4, v3, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v4, :cond_ae

    goto/16 :goto_11

    .line 397
    :cond_ae
    check-cast v3, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 398
    new-instance v4, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;

    const/4 v5, 0x0

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;->getFlags()I

    move-result v1

    invoke-direct {v4, v3, v5, v1}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;ZI)V

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 399
    invoke-interface {v6, v3}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-nez v1, :cond_11

    .line 400
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->bitmapRemapper:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

    .line 401
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v3

    .line 400
    invoke-virtual {v1, v3, v2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->ofObjectType(Lcom/googlecode/javaewah/EWAHCompressedBitmap;I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v1

    .line 402
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->commitBitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-direct {v2, v1, v3}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;)V

    invoke-interface {v6, v2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    goto/16 :goto_11
.end method

.method private isRecentCommit(Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 6

    .line 316
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result p1

    int-to-long v0, p1

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->inactiveBranchTimestamp:J

    cmp-long p1, v0, v2

    if-lez p1, :cond_d

    const/4 p1, 0x1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)I
    .registers 2

    .line 65
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result p0

    sub-int/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Integer;->signum(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method newBitmapWalker()Lorg/eclipse/jgit/revwalk/BitmapWalker;
    .registers 5

    .line 478
    new-instance v0, Lorg/eclipse/jgit/revwalk/BitmapWalker;

    .line 479
    new-instance v1, Lorg/eclipse/jgit/revwalk/ObjectWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    const/4 v3, 0x0

    .line 478
    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/revwalk/BitmapWalker;-><init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/BitmapIndex;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return-object v0
.end method

.method nextSpan(I)I
    .registers 3

    if-ltz p1, :cond_17

    .line 468
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->recentCommitCount:I

    if-gt p1, v0, :cond_9

    .line 469
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->recentCommitSpan:I

    return p1

    :cond_9
    sub-int/2addr p1, v0

    .line 473
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->distantCommitSpan:I

    .line 472
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 474
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->recentCommitSpan:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    .line 464
    :cond_17
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method selectCommits(ILjava/util/Set;)Ljava/util/Collection;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 132
    :try_start_2
    new-instance v3, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v3, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_9
    .catchall {:try_start_2 .. :try_end_9} :catchall_2ad

    .line 133
    :try_start_9
    new-instance v4, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v4, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_29c

    .line 134
    :try_start_10
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->selectingCommits:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-interface {v0, v5, v6}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 136
    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    move/from16 v0, p1

    move-object/from16 v5, p2

    .line 137
    invoke-direct {v1, v3, v0, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->captureOldAndNewCommits(Lorg/eclipse/jgit/revwalk/RevWalk;ILjava/util/Set;)Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;

    move-result-object v0

    .line 139
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v5}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 144
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->getCommitCount()I

    move-result v5

    .line 145
    new-instance v7, Lorg/eclipse/jgit/util/BlockList;

    .line 146
    iget-object v8, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->reusedCommits:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    .line 147
    iget v9, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->recentCommitSpan:I

    div-int v9, v5, v9

    add-int/2addr v8, v9

    const/4 v9, 0x1

    add-int/2addr v8, v9

    .line 145
    invoke-direct {v7, v8}, Lorg/eclipse/jgit/util/BlockList;-><init>(I)V

    .line 148
    iget-object v8, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->reusedCommits:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_48
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_27d

    if-nez v5, :cond_72

    .line 153
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newWants:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_56
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_5a
    .catchall {:try_start_10 .. :try_end_5a} :catchall_294

    if-nez v5, :cond_63

    .line 312
    :try_start_5c
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_29c

    :try_start_5f
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_2ad

    return-object v7

    .line 153
    :cond_63
    :try_start_63
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/AnyObjectId;

    .line 154
    new-instance v8, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;

    invoke-direct {v8, v5, v6, v6}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;ZI)V

    invoke-virtual {v7, v8}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z

    goto :goto_56

    .line 159
    :cond_72
    iget-object v8, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v10

    iget-object v10, v10, Lorg/eclipse/jgit/internal/JGitText;->selectingCommits:Ljava/lang/String;

    invoke-interface {v8, v10, v5}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 160
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->want:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5

    .line 161
    iget-object v8, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->commitBitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->newBitmapBuilder()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object v8

    .line 162
    iget-object v10, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->reusedCommitsBitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-interface {v8, v10}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    .line 163
    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 164
    new-instance v10, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;

    invoke-direct {v10, v8}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;-><init>(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V

    invoke-virtual {v4, v10}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 170
    iget-object v10, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newWantsByNewest:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_9f
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_d5

    .line 305
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newWants:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_ab
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_c6

    .line 308
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    invoke-virtual {v7}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->resetBitmaps(I)V

    .line 310
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V
    :try_end_bf
    .catchall {:try_start_63 .. :try_end_bf} :catchall_294

    .line 312
    :try_start_bf
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_c2
    .catchall {:try_start_bf .. :try_end_c2} :catchall_29c

    :try_start_c2
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_c5
    .catchall {:try_start_c2 .. :try_end_c5} :catchall_2ad

    return-object v7

    .line 305
    :cond_c6
    :try_start_c6
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/AnyObjectId;

    .line 306
    new-instance v8, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;

    invoke-direct {v8, v5, v6, v6}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;ZI)V

    invoke-virtual {v7, v8}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z

    goto :goto_ab

    .line 170
    :cond_d5
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 171
    iget-object v12, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->commitBitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-virtual {v12}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->newBitmapBuilder()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object v12

    .line 172
    invoke-virtual {v4, v11}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v13

    invoke-virtual {v4, v13}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v13

    check-cast v13, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v4, v13}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 174
    :goto_ee
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v13

    if-nez v13, :cond_260

    .line 177
    invoke-interface {v12}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->cardinality()I

    move-result v13

    .line 178
    invoke-interface {v8, v12}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    .line 186
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 193
    iget v15, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->excessiveBranchCount:I

    if-le v5, v15, :cond_10c

    invoke-direct {v1, v11}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->isRecentCommit(Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v11

    if-nez v11, :cond_10c

    move v11, v6

    goto :goto_10d

    :cond_10c
    move v11, v9

    .line 201
    :goto_10d
    invoke-virtual {v1, v13}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->nextSpan(I)I

    move-result v15

    .line 202
    iget v2, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->distantCommitSpan:I

    if-ne v15, v2, :cond_117

    move v2, v9

    goto :goto_118

    :cond_117
    move v2, v6

    .line 208
    :goto_118
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/16 v17, -0x1

    :goto_11e
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-nez v18, :cond_125

    goto :goto_135

    :cond_125
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v6, v18

    check-cast v6, Lorg/eclipse/jgit/revwalk/RevCommit;

    sub-int v18, v13, v17

    move/from16 p1, v2

    add-int/lit8 v2, v18, -0x1

    if-nez v2, :cond_14c

    .line 299
    :goto_135
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_139
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_142

    const/4 v6, 0x0

    goto/16 :goto_9f

    :cond_142
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 300
    invoke-virtual {v7, v6}, Lorg/eclipse/jgit/util/BlockList;->addAll(Ljava/util/Collection;)Z

    goto :goto_139

    .line 217
    :cond_14c
    invoke-interface {v12, v6}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v18

    if-nez v18, :cond_156

    move/from16 v2, p1

    const/4 v6, 0x0

    goto :goto_11e

    :cond_156
    add-int/lit8 v17, v17, 0x1

    add-int/lit8 v15, v15, -0x1

    move/from16 p2, v5

    .line 223
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v5, v9}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 226
    iget-object v5, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newWants:Ljava/util/Set;

    invoke-interface {v5, v6}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16f

    move-object/from16 v18, v8

    if-lez v15, :cond_1a0

    const/4 v5, 0x0

    goto :goto_1a2

    :cond_16f
    move-object/from16 v18, v8

    if-ltz v15, :cond_175

    move v5, v9

    goto :goto_176

    :cond_175
    const/4 v5, 0x0

    .line 232
    :goto_176
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v8

    if-le v8, v9, :cond_17e

    move v8, v9

    goto :goto_17f

    :cond_17e
    const/4 v8, 0x0

    .line 237
    :goto_17f
    iget v9, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->recentCommitSpan:I

    neg-int v9, v9

    if-le v15, v9, :cond_18f

    if-eqz v11, :cond_18a

    .line 239
    iget v9, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->contiguousCommitCount:I

    if-le v2, v9, :cond_18f

    :cond_18a
    const/4 v9, 0x1

    if-eq v2, v9, :cond_18f

    const/4 v9, 0x0

    goto :goto_190

    :cond_18f
    const/4 v9, 0x1

    :goto_190
    if-nez v9, :cond_1a0

    if-nez v5, :cond_196

    if-nez v8, :cond_1a0

    :cond_196
    move/from16 v2, p1

    move/from16 v5, p2

    move-object/from16 v8, v18

    const/4 v6, 0x0

    const/4 v9, 0x1

    goto/16 :goto_11e

    :cond_1a0
    move/from16 v5, p1

    .line 250
    :goto_1a2
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->nextSpan(I)I

    move-result v15

    .line 251
    iget v8, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->distantCommitSpan:I

    if-ne v15, v8, :cond_1ac

    const/4 v8, 0x1

    goto :goto_1ad

    :cond_1ac
    const/4 v8, 0x0

    .line 256
    :goto_1ad
    iget-object v9, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->commitBitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->newBitmapBuilder()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object v9

    .line 257
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    .line 258
    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    move/from16 p1, v8

    .line 259
    new-instance v8, Lorg/eclipse/jgit/internal/revwalk/AddUnseenToBitmapFilter;

    move-object/from16 v21, v10

    .line 260
    iget-object v10, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->reusedCommitsBitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-direct {v8, v10, v9}, Lorg/eclipse/jgit/internal/revwalk/AddUnseenToBitmapFilter;-><init>(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V

    .line 259
    invoke-virtual {v3, v8}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 261
    :goto_1c7
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v8

    if-nez v8, :cond_25a

    .line 269
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v10, 0x0

    :goto_1d2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-nez v22, :cond_21b

    if-nez v10, :cond_1e2

    .line 282
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 283
    invoke-interface {v14, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 291
    :cond_1e2
    invoke-static {v6}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->newBuilder(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    move-result-object v8

    invoke-virtual {v8, v5}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->setFlags(I)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    move-result-object v5

    const/16 v8, 0x7d0

    if-lt v2, v8, :cond_1f0

    const/4 v2, 0x1

    goto :goto_1f1

    :cond_1f0
    const/4 v2, 0x0

    .line 292
    :goto_1f1
    invoke-virtual {v5, v2}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->setAddToIndex(Z)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    move-result-object v2

    .line 293
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1fd

    const/4 v5, 0x0

    goto :goto_1fe

    :cond_1fd
    const/4 v5, 0x1

    :goto_1fe
    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->setReuseWalker(Z)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    move-result-object v2

    .line 294
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->build()Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;

    move-result-object v2

    .line 295
    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->writeBitmaps:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    const/4 v5, 0x0

    invoke-virtual {v2, v6, v9, v5}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->addBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;I)V

    move/from16 v2, p1

    move v6, v5

    move-object/from16 v8, v18

    move-object/from16 v10, v21

    const/4 v9, 0x1

    move/from16 v5, p2

    goto/16 :goto_11e

    :cond_21b
    const/16 v19, 0x0

    .line 269
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v23, v0

    move-object/from16 v0, v22

    check-cast v0, Ljava/util/List;

    .line 271
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v22

    const/16 v20, 0x1

    add-int/lit8 v1, v22, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;

    .line 272
    invoke-interface {v9, v1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_250

    if-eqz v10, :cond_24a

    .line 274
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    move/from16 v22, v2

    .line 275
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_252

    goto :goto_24c

    :cond_24a
    move/from16 v22, v2

    :goto_24c
    move-object/from16 v1, p0

    move-object v10, v0

    goto :goto_254

    :cond_250
    move/from16 v22, v2

    :cond_252
    move-object/from16 v1, p0

    :goto_254
    move/from16 v2, v22

    move-object/from16 v0, v23

    goto/16 :goto_1d2

    :cond_25a
    const/16 v19, 0x0

    move-object/from16 v1, p0

    goto/16 :goto_1c7

    :cond_260
    move-object/from16 v23, v0

    move/from16 p2, v5

    move/from16 v19, v6

    move-object/from16 v18, v8

    move v0, v9

    move-object/from16 v21, v10

    .line 175
    invoke-interface {v12, v13, v0}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->addObject(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-object/from16 v1, p0

    move/from16 v5, p2

    move v9, v0

    move-object/from16 v8, v18

    move/from16 v6, v19

    move-object/from16 v10, v21

    move-object/from16 v0, v23

    goto/16 :goto_ee

    :cond_27d
    move-object/from16 v23, v0

    move/from16 v19, v6

    move v0, v9

    .line 148
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;

    .line 149
    invoke-virtual {v7, v1}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z
    :try_end_28b
    .catchall {:try_start_c6 .. :try_end_28b} :catchall_294

    move-object/from16 v1, p0

    move v9, v0

    move/from16 v6, v19

    move-object/from16 v0, v23

    goto/16 :goto_48

    :catchall_294
    move-exception v0

    move-object v2, v0

    .line 312
    :try_start_296
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v2
    :try_end_29a
    .catchall {:try_start_296 .. :try_end_29a} :catchall_29a

    :catchall_29a
    move-exception v0

    goto :goto_29e

    :catchall_29c
    move-exception v0

    const/4 v2, 0x0

    :goto_29e
    if-eqz v2, :cond_2a8

    if-eq v2, v0, :cond_2a9

    :try_start_2a2
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2a9

    :catchall_2a6
    move-exception v0

    goto :goto_2af

    :cond_2a8
    move-object v2, v0

    :cond_2a9
    :goto_2a9
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v2
    :try_end_2ad
    .catchall {:try_start_2a2 .. :try_end_2ad} :catchall_2a6

    :catchall_2ad
    move-exception v0

    const/4 v2, 0x0

    :goto_2af
    if-eqz v2, :cond_2b7

    if-eq v2, v0, :cond_2b8

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2b8

    :cond_2b7
    move-object v2, v0

    :cond_2b8
    :goto_2b8
    throw v2
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriterBitmapPreparer.CommitSelectionHelper (org.eclipse.jgit.internal.storage.pack.PackWriterBitmapPreparer$CommitSelectionHelper)
.class final Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;
.super Ljava/lang/Object;
.source "PackWriterBitmapPreparer.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CommitSelectionHelper"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">;"
    }
.end annotation


# instance fields
.field final newCommitStartPos:I

.field final newCommitsByOldest:[Lorg/eclipse/jgit/revwalk/RevCommit;

.field final newWants:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field final newWantsByNewest:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation
.end field

.field final reusedCommits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;",
            ">;"
        }
    .end annotation
.end field

.field final reusedCommitsBitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;


# direct methods
.method constructor <init>(Ljava/util/Set;[Lorg/eclipse/jgit/revwalk/RevCommit;ILjava/util/List;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;[",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "I",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;",
            "Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;",
            ">;)V"
        }
    .end annotation

    .line 504
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 509
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newWants:Ljava/util/Set;

    .line 510
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newCommitsByOldest:[Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 511
    iput p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newCommitStartPos:I

    .line 512
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newWantsByNewest:Ljava/util/List;

    .line 513
    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->reusedCommitsBitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    .line 514
    iput-object p6, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->reusedCommits:Ljava/util/List;

    return-void
.end method


# virtual methods
.method getCommitCount()I
    .registers 3

    .line 542
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newCommitsByOldest:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v0, v0

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newCommitStartPos:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation

    .line 521
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;-><init>(Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriterBitmapPreparer.CommitSelectionHelper.AnonymousClass1 (org.eclipse.jgit.internal.storage.pack.PackWriterBitmapPreparer$CommitSelectionHelper$1)
.class Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;
.super Ljava/lang/Object;
.source "PackWriterBitmapPreparer.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">;"
    }
.end annotation


# instance fields
.field pos:I

.field final synthetic this$1:Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;)V
    .registers 2

    .line 521
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;->this$1:Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 522
    iget p1, p1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newCommitStartPos:I

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;->pos:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 526
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;->pos:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;->this$1:Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newCommitsByOldest:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v1, v1

    if-ge v0, v1, :cond_b

    const/4 v0, 0x1

    return v0

    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 4

    .line 531
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;->this$1:Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper;->newCommitsByOldest:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$CommitSelectionHelper$1;->pos:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public remove()V
    .registers 2

    .line 536
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriterBitmapPreparer.NotInBitmapFilter (org.eclipse.jgit.internal.storage.pack.PackWriterBitmapPreparer$NotInBitmapFilter)
.class Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "PackWriterBitmapPreparer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NotInBitmapFilter"
.end annotation


# instance fields
.field private final bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V
    .registers 2

    .line 332
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    .line 333
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;->bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;->clone()Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;

    move-result-object v0

    return-object v0
.end method

.method public final clone()Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;
    .registers 2

    .line 349
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public bridge synthetic clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;->clone()Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;

    move-result-object v0

    return-object v0
.end method

.method public final include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 7

    .line 338
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$NotInBitmapFilter;->bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-interface {p1, p2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-nez p1, :cond_a

    const/4 p1, 0x1

    return p1

    .line 341
    :cond_a
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    array-length p2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_11
    if-lt v1, p2, :cond_14

    return v0

    :cond_14
    aget-object v2, p1, v1

    .line 342
    sget-object v3, Lorg/eclipse/jgit/revwalk/RevFlag;->SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_11
.end method

.method public final requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.pack.PackWriterBitmapPreparer$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.pack.PackWriterBitmapPreparer$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer$$ExternalSyntheticLambda0;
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

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    check-cast p2, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriterBitmapPreparer;->lambda$0(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)I

    move-result p1

    return p1
.end method
