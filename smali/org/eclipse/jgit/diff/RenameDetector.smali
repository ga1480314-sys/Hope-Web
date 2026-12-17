###### Class org.eclipse.jgit.diff.RenameDetector (org.eclipse.jgit.diff.RenameDetector)
.class public Lorg/eclipse/jgit/diff/RenameDetector;
.super Ljava/lang/Object;
.source "RenameDetector.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I = null

.field private static final DIFF_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static final EXACT_RENAME_SCORE:I = 0x64


# instance fields
.field private added:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation
.end field

.field private bigFileThreshold:I

.field private breakScore:I

.field private deleted:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation
.end field

.field private done:Z

.field private entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final objectReader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private overRenameLimit:Z

.field private renameLimit:I

.field private renameScore:I

.field private skipContentRenamesForBinaryFiles:Z


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I
    .registers 3

    .line 40
    sget-object v0, Lorg/eclipse/jgit/diff/RenameDetector;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->values()[Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/diff/RenameDetector;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 43
    new-instance v0, Lorg/eclipse/jgit/diff/RenameDetector$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/RenameDetector$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/diff/RenameDetector;->DIFF_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/diff/DiffConfig;)V
    .registers 4

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3c

    .line 89
    iput v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->renameScore:I

    const/4 v0, -0x1

    .line 96
    iput v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->breakScore:I

    const/high16 v0, 0x3200000

    .line 105
    iput v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->bigFileThreshold:I

    const/4 v0, 0x0

    .line 112
    iput-boolean v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->skipContentRenamesForBinaryFiles:Z

    .line 137
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->objectReader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 138
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffConfig;->getRenameLimit()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->renameLimit:I

    .line 139
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RenameDetector;->reset()V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 124
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    sget-object v1, Lorg/eclipse/jgit/diff/DiffConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/diff/DiffConfig;

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/diff/DiffConfig;)V

    return-void
.end method

.method private advanceOrCancel(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    .line 454
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_b

    const/4 v0, 0x1

    .line 457
    invoke-interface {p1, v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    return-void

    .line 455
    :cond_b
    new-instance p1, Lorg/eclipse/jgit/errors/CancelledException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->renameCancelled:Ljava/lang/String;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/CancelledException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static bestPathMatch(Lorg/eclipse/jgit/diff/DiffEntry;Ljava/util/List;)Lorg/eclipse/jgit/diff/DiffEntry;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;)",
            "Lorg/eclipse/jgit/diff/DiffEntry;"
        }
    .end annotation

    .line 729
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, -0x1

    :cond_6
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_d

    return-object v0

    :cond_d
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 730
    invoke-static {v2}, Lorg/eclipse/jgit/diff/RenameDetector;->mode(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v3

    invoke-static {p0}, Lorg/eclipse/jgit/diff/RenameDetector;->mode(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v4

    invoke-static {v3, v4}, Lorg/eclipse/jgit/diff/RenameDetector;->sameType(Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 732
    invoke-static {v2}, Lorg/eclipse/jgit/diff/RenameDetector;->path(Lorg/eclipse/jgit/diff/DiffEntry;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lorg/eclipse/jgit/diff/RenameDetector;->path(Lorg/eclipse/jgit/diff/DiffEntry;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->nameScore(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-le v3, v1, :cond_6

    move-object v0, v2

    move v1, v3

    goto :goto_6
.end method

.method private breakModifies(Lorg/eclipse/jgit/diff/ContentSource$Pair;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    .line 462
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 464
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->renamesBreakingModifies:Ljava/lang/String;

    iget-object v2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p2, v1, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    const/4 v1, 0x0

    move v2, v1

    .line 466
    :goto_1c
    iget-object v3, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_27

    .line 485
    iput-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    return-void

    .line 467
    :cond_27
    iget-object v3, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 468
    invoke-virtual {v3}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v4

    sget-object v5, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v4, v5, :cond_61

    .line 469
    invoke-direct {p0, p1, v3}, Lorg/eclipse/jgit/diff/RenameDetector;->calculateModifyScore(Lorg/eclipse/jgit/diff/ContentSource$Pair;Lorg/eclipse/jgit/diff/DiffEntry;)I

    move-result v4

    .line 470
    iget v5, p0, Lorg/eclipse/jgit/diff/RenameDetector;->breakScore:I

    if-ge v4, v5, :cond_5d

    .line 471
    invoke-static {v3}, Lorg/eclipse/jgit/diff/DiffEntry;->breakModify(Lorg/eclipse/jgit/diff/DiffEntry;)Ljava/util/List;

    move-result-object v3

    .line 472
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 473
    iput v4, v5, Lorg/eclipse/jgit/diff/DiffEntry;->score:I

    .line 474
    iget-object v4, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 475
    iget-object v4, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    const/4 v5, 0x1

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_64

    .line 477
    :cond_5d
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_64

    .line 480
    :cond_61
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 482
    :goto_64
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/RenameDetector;->advanceOrCancel(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1c
.end method

.method private calculateModifyScore(Lorg/eclipse/jgit/diff/ContentSource$Pair;Lorg/eclipse/jgit/diff/DiffEntry;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 523
    :try_start_0
    new-instance v0, Lorg/eclipse/jgit/diff/SimilarityIndex;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;-><init>()V

    .line 524
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$Side;->OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-virtual {p1, v1, p2}, Lorg/eclipse/jgit/diff/ContentSource$Pair;->open(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->hash(Lorg/eclipse/jgit/lib/ObjectLoader;)V

    .line 525
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->sort()V

    .line 527
    new-instance v1, Lorg/eclipse/jgit/diff/SimilarityIndex;

    invoke-direct {v1}, Lorg/eclipse/jgit/diff/SimilarityIndex;-><init>()V

    .line 528
    sget-object v2, Lorg/eclipse/jgit/diff/DiffEntry$Side;->NEW:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-virtual {p1, v2, p2}, Lorg/eclipse/jgit/diff/ContentSource$Pair;->open(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->hash(Lorg/eclipse/jgit/lib/ObjectLoader;)V

    .line 529
    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->sort()V

    const/16 p1, 0x64

    .line 530
    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->score(Lorg/eclipse/jgit/diff/SimilarityIndex;I)I

    move-result p1
    :try_end_28
    .catch Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException; {:try_start_0 .. :try_end_28} :catch_29

    return p1

    :catch_29
    const/4 p1, 0x1

    .line 536
    iput-boolean p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->overRenameLimit:Z

    .line 537
    iget p2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->breakScore:I

    add-int/2addr p2, p1

    return p2
.end method

.method private static exactCopy(Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/DiffEntry;
    .registers 4

    .line 792
    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const/16 v1, 0x64

    invoke-static {v0, p0, p1, v1}, Lorg/eclipse/jgit/diff/DiffEntry;->pair(Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;I)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object p0

    return-object p0
.end method

.method private static exactRename(Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/DiffEntry;
    .registers 4

    .line 788
    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const/16 v1, 0x64

    invoke-static {v0, p0, p1, v1}, Lorg/eclipse/jgit/diff/DiffEntry;->pair(Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;I)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object p0

    return-object p0
.end method

.method private findContentRenames(Lorg/eclipse/jgit/diff/ContentSource$Pair;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    .line 544
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 545
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RenameDetector;->getRenameLimit()I

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RenameDetector;->getRenameLimit()I

    move-result v1

    if-gt v0, v1, :cond_1d

    goto :goto_21

    :cond_1d
    const/4 p1, 0x1

    .line 558
    iput-boolean p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->overRenameLimit:Z

    goto :goto_60

    .line 548
    :cond_21
    :goto_21
    new-instance v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    iget-object v2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-direct {v0, p1, v1, v2}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;-><init>(Lorg/eclipse/jgit/diff/ContentSource$Pair;Ljava/util/List;Ljava/util/List;)V

    .line 549
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RenameDetector;->getRenameScore()I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->setRenameScore(I)V

    .line 550
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RenameDetector;->getBigFileThreshold()I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->setBigFileThreshold(I)V

    .line 551
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RenameDetector;->getSkipContentRenamesForBinaryFiles()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->setSkipBinaryFiles(Z)V

    .line 552
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->compute(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 553
    iget-boolean p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->overRenameLimit:Z

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->isTableOverflow()Z

    move-result p2

    or-int/2addr p1, p2

    iput-boolean p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->overRenameLimit:Z

    .line 554
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->getLeftOverSources()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    .line 555
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->getLeftOverDestinations()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    .line 556
    iget-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->getMatches()Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :goto_60
    return-void
.end method

.method private findExactRenames(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    .line 565
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->renamesFindingExact:Ljava/lang/String;

    .line 566
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    .line 567
    iget-object v2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    mul-int/2addr v2, v3

    add-int/2addr v1, v2

    .line 565
    invoke-interface {p1, v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 569
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->populateMap(Ljava/util/List;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/HashMap;

    move-result-object v0

    .line 570
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->populateMap(Ljava/util/List;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/HashMap;

    move-result-object v1

    .line 572
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 573
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 575
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_218

    .line 582
    new-instance v4, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 584
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_64
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1c6

    .line 613
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_c8

    .line 694
    iput-object v4, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    .line 696
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    .line 697
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_89
    :goto_89
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_93

    .line 710
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    .line 697
    :cond_93
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 698
    instance-of v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;

    if-eqz v1, :cond_a9

    .line 699
    check-cast v0, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 700
    iget-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    sget-object v3, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v1, v3, :cond_89

    .line 701
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_89

    .line 703
    :cond_a9
    check-cast v0, Ljava/util/List;

    .line 704
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_af
    :goto_af
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b6

    goto :goto_89

    :cond_b6
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 705
    iget-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    sget-object v4, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v1, v4, :cond_af

    .line 706
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_af

    .line 613
    :cond_c8
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/4 v3, 0x0

    .line 614
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/diff/DiffEntry;

    iget-object v5, v5, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    invoke-virtual {v0, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 615
    instance-of v6, v5, Lorg/eclipse/jgit/diff/DiffEntry;

    if-eqz v6, :cond_125

    .line 619
    check-cast v5, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 620
    invoke-static {v5, v2}, Lorg/eclipse/jgit/diff/RenameDetector;->bestPathMatch(Lorg/eclipse/jgit/diff/DiffEntry;Ljava/util/List;)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v3

    if-eqz v3, :cond_120

    .line 622
    sget-object v6, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v6, v5, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 623
    iget-object v6, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-static {v5, v3}, Lorg/eclipse/jgit/diff/RenameDetector;->exactRename(Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 624
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_f8
    :goto_f8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_100

    goto/16 :goto_1c1

    :cond_100
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/diff/DiffEntry;

    if-eq v2, v3, :cond_f8

    .line 626
    iget-object v7, v5, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v8, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    invoke-static {v7, v8}, Lorg/eclipse/jgit/diff/RenameDetector;->sameType(Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v7

    if-eqz v7, :cond_11c

    .line 627
    iget-object v7, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-static {v5, v2}, Lorg/eclipse/jgit/diff/RenameDetector;->exactCopy(Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f8

    .line 629
    :cond_11c
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f8

    .line 634
    :cond_120
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_1c1

    :cond_125
    if-eqz v5, :cond_1be

    .line 640
    check-cast v5, Ljava/util/List;

    .line 641
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    mul-int/2addr v6, v7

    new-array v6, v6, [J

    move v7, v3

    move v8, v7

    .line 643
    :goto_136
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    if-lt v7, v9, :cond_183

    .line 659
    invoke-static {v6}, Ljava/util/Arrays;->sort([J)V

    :goto_13f
    add-int/lit8 v8, v8, -0x1

    if-gez v8, :cond_145

    goto/16 :goto_1c1

    .line 662
    :cond_145
    aget-wide v9, v6, v8

    .line 663
    invoke-static {v9, v10}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcFile(J)I

    move-result v3

    .line 664
    invoke-static {v9, v10}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dstFile(J)I

    move-result v7

    .line 665
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 666
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/diff/DiffEntry;

    if-nez v9, :cond_161

    .line 669
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->advanceOrCancel(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    goto :goto_13f

    .line 674
    :cond_161
    iget-object v10, v3, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    sget-object v11, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v10, v11, :cond_16e

    .line 679
    sget-object v10, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v10, v3, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 680
    sget-object v10, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    goto :goto_170

    .line 682
    :cond_16e
    sget-object v10, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 685
    :goto_170
    iget-object v11, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    const/16 v12, 0x64

    invoke-static {v10, v3, v9, v12}, Lorg/eclipse/jgit/diff/DiffEntry;->pair(Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;I)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v3

    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    .line 686
    invoke-interface {v2, v7, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 687
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->advanceOrCancel(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    goto :goto_13f

    .line 644
    :cond_183
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/diff/DiffEntry;

    iget-object v9, v9, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    move v10, v3

    .line 646
    :goto_18c
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v11

    if-lt v10, v11, :cond_195

    add-int/lit8 v7, v7, 0x1

    goto :goto_136

    .line 647
    :cond_195
    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/eclipse/jgit/diff/DiffEntry;

    iget-object v11, v11, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    .line 649
    invoke-static {v11, v9}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->nameScore(Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 650
    invoke-static {v11, v7, v10}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->encode(III)J

    move-result-wide v11

    aput-wide v11, v6, v8

    add-int/lit8 v8, v8, 0x1

    .line 652
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v11

    if-nez v11, :cond_1b2

    add-int/lit8 v10, v10, 0x1

    goto :goto_18c

    .line 653
    :cond_1b2
    new-instance p1, Lorg/eclipse/jgit/errors/CancelledException;

    .line 654
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->renameCancelled:Ljava/lang/String;

    .line 653
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/CancelledException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 690
    :cond_1be
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 692
    :goto_1c1
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->advanceOrCancel(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    goto/16 :goto_6e

    .line 584
    :cond_1c6
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 585
    iget-object v2, v1, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 586
    instance-of v6, v2, Lorg/eclipse/jgit/diff/DiffEntry;

    if-eqz v6, :cond_1f4

    .line 589
    check-cast v2, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 590
    iget-object v6, v2, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v7, v1, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    invoke-static {v6, v7}, Lorg/eclipse/jgit/diff/RenameDetector;->sameType(Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v6

    if-eqz v6, :cond_1f0

    .line 591
    sget-object v6, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v6, v2, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 592
    iget-object v6, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-static {v2, v1}, Lorg/eclipse/jgit/diff/RenameDetector;->exactRename(Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_213

    .line 594
    :cond_1f0
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_213

    :cond_1f4
    if-eqz v2, :cond_210

    .line 599
    check-cast v2, Ljava/util/List;

    .line 600
    invoke-static {v1, v2}, Lorg/eclipse/jgit/diff/RenameDetector;->bestPathMatch(Lorg/eclipse/jgit/diff/DiffEntry;Ljava/util/List;)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v2

    if-eqz v2, :cond_20c

    .line 602
    sget-object v6, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v6, v2, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 603
    iget-object v6, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-static {v2, v1}, Lorg/eclipse/jgit/diff/RenameDetector;->exactRename(Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_213

    .line 605
    :cond_20c
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_213

    .line 608
    :cond_210
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 610
    :goto_213
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->advanceOrCancel(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    goto/16 :goto_64

    .line 575
    :cond_218
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 576
    instance-of v5, v4, Lorg/eclipse/jgit/diff/DiffEntry;

    if-eqz v5, :cond_227

    .line 577
    check-cast v4, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_4f

    .line 579
    :cond_227
    check-cast v4, Ljava/util/List;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_4f
.end method

.method private static id(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 3

    .line 774
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v0, v1, :cond_9

    iget-object p0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    goto :goto_b

    :cond_9
    iget-object p0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    :goto_b
    return-object p0
.end method

.method private static mode(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/FileMode;
    .registers 3

    .line 770
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v0, v1, :cond_9

    iget-object p0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    goto :goto_b

    :cond_9
    iget-object p0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    :goto_b
    return-object p0
.end method

.method private static path(Lorg/eclipse/jgit/diff/DiffEntry;)Ljava/lang/String;
    .registers 3

    .line 766
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v0, v1, :cond_9

    iget-object p0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    goto :goto_b

    :cond_9
    iget-object p0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    :goto_b
    return-object p0
.end method

.method private populateMap(Ljava/util/List;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/HashMap;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")",
            "Ljava/util/HashMap<",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    .line 747
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 748
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_10

    return-object v0

    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 749
    invoke-static {v1}, Lorg/eclipse/jgit/diff/RenameDetector;->id(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 750
    instance-of v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;

    if-eqz v3, :cond_38

    .line 751
    new-instance v3, Ljava/util/ArrayList;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 752
    check-cast v2, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 753
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 754
    invoke-static {v1}, Lorg/eclipse/jgit/diff/RenameDetector;->id(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_47

    :cond_38
    if-eqz v2, :cond_47

    .line 757
    move-object v3, v2

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 758
    invoke-static {v1}, Lorg/eclipse/jgit/diff/RenameDetector;->id(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 760
    :cond_47
    :goto_47
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/RenameDetector;->advanceOrCancel(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    goto :goto_9
.end method

.method private rejoinModifies(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    .line 489
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 490
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 492
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->renamesRejoiningModifies:Ljava/lang/String;

    iget-object v3, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 493
    iget-object v4, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v3, v4

    .line 492
    invoke-interface {p1, v2, v3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 495
    iget-object v2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_84

    .line 500
    iget-object v2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_38
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4c

    .line 516
    iput-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    .line 517
    new-instance p1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    return-void

    .line 500
    :cond_4c
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 501
    iget-object v4, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/diff/DiffEntry;

    if-eqz v4, :cond_7d

    .line 503
    iget-object v5, v4, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v6, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    invoke-static {v5, v6}, Lorg/eclipse/jgit/diff/RenameDetector;->sameType(Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v5

    if-eqz v5, :cond_74

    .line 504
    iget-object v5, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    sget-object v6, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 505
    iget v7, v4, Lorg/eclipse/jgit/diff/DiffEntry;->score:I

    .line 504
    invoke-static {v6, v4, v2, v7}, Lorg/eclipse/jgit/diff/DiffEntry;->pair(Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;I)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_80

    .line 507
    :cond_74
    iget-object v5, v4, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    invoke-virtual {v0, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 508
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_80

    .line 511
    :cond_7d
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 513
    :goto_80
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->advanceOrCancel(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    goto :goto_38

    .line 495
    :cond_84
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 496
    iget-object v4, v3, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 497
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->advanceOrCancel(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    goto :goto_2c
.end method

.method static sameType(Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/FileMode;)Z
    .registers 3

    .line 782
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result p0

    const v0, 0xf000

    and-int/2addr p0, v0

    .line 783
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result p1

    and-int/2addr p1, v0

    if-ne p0, p1, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/diff/DiffEntry;)V
    .registers 2

    .line 331
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->addAll(Ljava/util/Collection;)V

    return-void
.end method

.method public addAll(Ljava/util/Collection;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;)V"
        }
    .end annotation

    .line 291
    iget-boolean v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->done:Z

    if-nez v0, :cond_6e

    .line 294
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    :cond_f
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 295
    invoke-static {}, Lorg/eclipse/jgit/diff/RenameDetector;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I

    move-result-object v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_68

    const/4 v3, 0x2

    if-eq v1, v3, :cond_38

    const/4 v2, 0x3

    if-eq v1, v2, :cond_32

    .line 317
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 301
    :cond_32
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 305
    :cond_38
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v3

    invoke-static {v1, v3}, Lorg/eclipse/jgit/diff/RenameDetector;->sameType(Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 306
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 308
    :cond_4c
    invoke-static {v0}, Lorg/eclipse/jgit/diff/DiffEntry;->breakModify(Lorg/eclipse/jgit/diff/DiffEntry;)Ljava/util/List;

    move-result-object v0

    .line 309
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 310
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 297
    :cond_68
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 292
    :cond_6e
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->renamesAlreadyFound:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public compute()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 345
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/diff/RenameDetector;->compute(Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public compute(Lorg/eclipse/jgit/diff/ContentSource$Pair;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/ContentSource$Pair;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    .line 414
    iget-boolean v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->done:Z

    if-nez v0, :cond_69

    const/4 v0, 0x1

    .line 415
    iput-boolean v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->done:Z

    if-nez p2, :cond_b

    .line 418
    sget-object p2, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 420
    :cond_b
    iget v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->breakScore:I

    if-lez v0, :cond_12

    .line 421
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/diff/RenameDetector;->breakModifies(Lorg/eclipse/jgit/diff/ContentSource$Pair;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 423
    :cond_12
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    .line 424
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/RenameDetector;->findExactRenames(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 426
    :cond_25
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_38

    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_38

    .line 427
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/diff/RenameDetector;->findContentRenames(Lorg/eclipse/jgit/diff/ContentSource$Pair;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 429
    :cond_38
    iget p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->breakScore:I

    if-lez p1, :cond_4f

    iget-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4f

    iget-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4f

    .line 430
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/RenameDetector;->rejoinModifies(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 432
    :cond_4f
    iget-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    iget-object p2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 p1, 0x0

    .line 433
    iput-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    .line 435
    iget-object p2, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 436
    iput-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    .line 438
    iget-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    sget-object p2, Lorg/eclipse/jgit/diff/RenameDetector;->DIFF_COMPARATOR:Ljava/util/Comparator;

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 440
    :cond_69
    iget-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public compute(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ObjectReader;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    .line 392
    invoke-static {p1}, Lorg/eclipse/jgit/diff/ContentSource;->create(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/diff/ContentSource;

    move-result-object p1

    .line 393
    new-instance v0, Lorg/eclipse/jgit/diff/ContentSource$Pair;

    invoke-direct {v0, p1, p1}, Lorg/eclipse/jgit/diff/ContentSource$Pair;-><init>(Lorg/eclipse/jgit/diff/ContentSource;Lorg/eclipse/jgit/diff/ContentSource;)V

    invoke-virtual {p0, v0, p2}, Lorg/eclipse/jgit/diff/RenameDetector;->compute(Lorg/eclipse/jgit/diff/ContentSource$Pair;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public compute(Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    .line 364
    iget-boolean v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->done:Z

    if-nez v0, :cond_17

    .line 366
    :try_start_4
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->objectReader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->compute(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_10

    .line 368
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->objectReader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    return-object p1

    :catchall_10
    move-exception p1

    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->objectReader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    .line 369
    throw p1

    .line 371
    :cond_17
    iget-object p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getBigFileThreshold()I
    .registers 2

    .line 232
    iget v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->bigFileThreshold:I

    return v0
.end method

.method public getBreakScore()I
    .registers 2

    .line 182
    iget v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->breakScore:I

    return v0
.end method

.method public getRenameLimit()I
    .registers 2

    .line 205
    iget v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->renameLimit:I

    return v0
.end method

.method public getRenameScore()I
    .registers 2

    .line 149
    iget v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->renameScore:I

    return v0
.end method

.method public getSkipContentRenamesForBinaryFiles()Z
    .registers 2

    .line 252
    iget-boolean v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->skipContentRenamesForBinaryFiles:Z

    return v0
.end method

.method public isOverRenameLimit()Z
    .registers 3

    .line 276
    iget-boolean v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->done:Z

    if-eqz v0, :cond_7

    .line 277
    iget-boolean v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->overRenameLimit:Z

    return v0

    .line 278
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 279
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RenameDetector;->getRenameLimit()I

    move-result v1

    if-eqz v1, :cond_25

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RenameDetector;->getRenameLimit()I

    move-result v1

    if-ge v1, v0, :cond_25

    const/4 v0, 0x1

    return v0

    :cond_25
    const/4 v0, 0x0

    return v0
.end method

.method public reset()V
    .registers 2

    .line 447
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->entries:Ljava/util/List;

    .line 448
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->deleted:Ljava/util/List;

    .line 449
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->added:Ljava/util/List;

    const/4 v0, 0x0

    .line 450
    iput-boolean v0, p0, Lorg/eclipse/jgit/diff/RenameDetector;->done:Z

    return-void
.end method

.method public setBigFileThreshold(I)V
    .registers 2

    .line 242
    iput p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->bigFileThreshold:I

    return-void
.end method

.method public setBreakScore(I)V
    .registers 2

    .line 196
    iput p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->breakScore:I

    return-void
.end method

.method public setRenameLimit(I)V
    .registers 2

    .line 222
    iput p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->renameLimit:I

    return-void
.end method

.method public setRenameScore(I)V
    .registers 3

    if-ltz p1, :cond_9

    const/16 v0, 0x64

    if-gt p1, v0, :cond_9

    .line 169
    iput p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->renameScore:I

    return-void

    .line 167
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 168
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->similarityScoreMustBeWithinBounds:Ljava/lang/String;

    .line 167
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setSkipContentRenamesForBinaryFiles(Z)V
    .registers 2

    .line 262
    iput-boolean p1, p0, Lorg/eclipse/jgit/diff/RenameDetector;->skipContentRenamesForBinaryFiles:Z

    return-void
.end method

###### Class org.eclipse.jgit.diff.RenameDetector.AnonymousClass1 (org.eclipse.jgit.diff.RenameDetector$1)
.class Lorg/eclipse/jgit/diff/RenameDetector$1;
.super Ljava/lang/Object;
.source "RenameDetector.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/RenameDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/eclipse/jgit/diff/DiffEntry;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I
    .registers 3

    .line 43
    sget-object v0, Lorg/eclipse/jgit/diff/RenameDetector$1;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->values()[Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/diff/RenameDetector$1;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

    return-object v0
.end method

.method constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private nameOf(Lorg/eclipse/jgit/diff/DiffEntry;)Ljava/lang/String;
    .registers 4

    .line 57
    iget-object v0, p1, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v0, v1, :cond_9

    .line 58
    iget-object p1, p1, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    return-object p1

    .line 59
    :cond_9
    iget-object p1, p1, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    return-object p1
.end method

.method private sortOf(Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;)I
    .registers 4

    .line 67
    invoke-static {}, Lorg/eclipse/jgit/diff/RenameDetector$1;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_14

    const/4 v1, 0x3

    if-eq p1, v1, :cond_13

    const/16 p1, 0xa

    return p1

    :cond_13
    return v0

    :cond_14
    const/4 p1, 0x2

    return p1
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/DiffEntry;

    check-cast p2, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/RenameDetector$1;->compare(Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;)I
    .registers 5

    .line 46
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RenameDetector$1;->nameOf(Lorg/eclipse/jgit/diff/DiffEntry;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/RenameDetector$1;->nameOf(Lorg/eclipse/jgit/diff/DiffEntry;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_20

    .line 48
    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RenameDetector$1;->sortOf(Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;)I

    move-result p1

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object p2

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/RenameDetector$1;->sortOf(Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;)I

    move-result p2

    sub-int v0, p1, p2

    :cond_20
    return v0
.end method
