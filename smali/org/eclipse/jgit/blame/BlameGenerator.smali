###### Class org.eclipse.jgit.blame.BlameGenerator (org.eclipse.jgit.blame.BlameGenerator)
.class public Lorg/eclipse/jgit/blame/BlameGenerator;
.super Ljava/lang/Object;
.source "BlameGenerator.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

.field private final idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

.field private outCandidate:Lorg/eclipse/jgit/blame/Candidate;

.field private outRegion:Lorg/eclipse/jgit/blame/Region;

.field private queue:Lorg/eclipse/jgit/blame/Candidate;

.field private reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private remaining:I

.field private renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

.field private final repository:Lorg/eclipse/jgit/lib/Repository;

.field private final resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

.field private revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

.field private textComparator:Lorg/eclipse/jgit/diff/RawTextComparator;

.field private treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)V
    .registers 4

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    new-instance v0, Lorg/eclipse/jgit/diff/HistogramDiff;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/HistogramDiff;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    .line 119
    sget-object v0, Lorg/eclipse/jgit/diff/RawTextComparator;->DEFAULT:Lorg/eclipse/jgit/diff/RawTextComparator;

    iput-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->textComparator:Lorg/eclipse/jgit/diff/RawTextComparator;

    .line 144
    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->repository:Lorg/eclipse/jgit/lib/Repository;

    .line 145
    invoke-static {p2}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 147
    new-instance p1, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    const/4 p1, 0x1

    .line 148
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->setFollowFileRenames(Z)Lorg/eclipse/jgit/blame/BlameGenerator;

    const/4 p1, 0x0

    .line 149
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->initRevPool(Z)V

    const/4 p1, -0x1

    .line 151
    iput p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->remaining:I

    return-void
.end method

.method private blameEntireRegionOnParent(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3

    .line 735
    iput-object p2, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 736
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate;)V

    const/4 p1, 0x0

    return p1
.end method

.method private done()Z
    .registers 2

    .line 616
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->close()V

    const/4 v0, 0x0

    return v0
.end method

.method private find(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1092
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 1093
    iget-object p2, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1094
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_2c

    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result p1

    invoke-static {p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->isFile(I)Z

    move-result p1

    if-eqz p1, :cond_2c

    .line 1095
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {p1, v0, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V

    const/4 p1, 0x1

    return p1

    :cond_2c
    return p2
.end method

.method private findRename(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/diff/DiffEntry;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1107
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 1110
    :cond_6
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    sget-object v2, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 1111
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const/4 v2, 0x2

    new-array v2, v2, [Lorg/eclipse/jgit/lib/AnyObjectId;

    const/4 v3, 0x0

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    aput-object p1, v2, v3

    const/4 p1, 0x1

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p2

    aput-object p2, v2, p1

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset([Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1112
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/RenameDetector;->reset()V

    .line 1113
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    iget-object p2, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-static {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->scan(Lorg/eclipse/jgit/treewalk/TreeWalk;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/diff/RenameDetector;->addAll(Ljava/util/Collection;)V

    .line 1114
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/RenameDetector;->compute()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_44

    return-object v1

    :cond_44
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 1115
    invoke-static {p2}, Lorg/eclipse/jgit/blame/BlameGenerator;->isRename(Lorg/eclipse/jgit/diff/DiffEntry;)Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    return-object p2
.end method

.method private static getBytes(Ljava/lang/String;Ljava/io/InputStream;J)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p2, v0

    const/4 v1, 0x0

    if-gtz v0, :cond_18

    long-to-int p0, p2

    .line 387
    new-array p2, p0, [B

    .line 388
    invoke-static {p1, p2, v1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BI)I

    move-result p1

    if-ne p1, p0, :cond_12

    return-object p2

    .line 392
    :cond_12
    new-array p0, p1, [B

    .line 393
    invoke-static {p2, v1, p0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    .line 383
    :cond_18
    new-instance p1, Ljava/io/IOException;

    .line 384
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->fileIsTooLarge:Ljava/lang/String;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    aput-object p0, p3, v1

    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 383
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getHeads(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NoWorkTreeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 368
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->readMergeHeads()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_3c

    .line 369
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_3c

    .line 372
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 373
    iget-object v1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 374
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_25
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_2c

    return-object v0

    :cond_2c
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/lib/ObjectId;

    .line 375
    iget-object v1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    .line 370
    :cond_3c
    :goto_3c
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private initRevPool(Z)V
    .registers 3

    .line 155
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->queue:Lorg/eclipse/jgit/blame/Candidate;

    if-nez v0, :cond_44

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    if-eqz v0, :cond_b

    .line 159
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    :cond_b
    if-eqz p1, :cond_19

    .line 162
    new-instance p1, Lorg/eclipse/jgit/blame/ReverseWalk;

    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/blame/ReverseWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    goto :goto_24

    .line 164
    :cond_19
    new-instance p1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 166
    :goto_24
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    const-string v0, "SEEN"

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 167
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 168
    new-instance p1, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const/4 v0, 0x1

    .line 169
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    return-void

    .line 156
    :cond_44
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method private static final isFile(I)Z
    .registers 2

    const v0, 0xf000

    and-int/2addr p0, v0

    const v0, 0x8000

    if-ne p0, v0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private static isRename(Lorg/eclipse/jgit/diff/DiffEntry;)Z
    .registers 3

    .line 1122
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-eq v0, v1, :cond_12

    .line 1123
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object p0

    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-eq p0, v0, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    const/4 p0, 0x1

    return p0
.end method

.method private pop()Lorg/eclipse/jgit/blame/Candidate;
    .registers 3

    .line 638
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->queue:Lorg/eclipse/jgit/blame/Candidate;

    if-eqz v0, :cond_b

    .line 640
    iget-object v1, v0, Lorg/eclipse/jgit/blame/Candidate;->queueNext:Lorg/eclipse/jgit/blame/Candidate;

    iput-object v1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->queue:Lorg/eclipse/jgit/blame/Candidate;

    const/4 v1, 0x0

    .line 641
    iput-object v1, v0, Lorg/eclipse/jgit/blame/Candidate;->queueNext:Lorg/eclipse/jgit/blame/Candidate;

    :cond_b
    return-object v0
.end method

.method private processMerge(Lorg/eclipse/jgit/blame/Candidate;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 773
    invoke-virtual {p1}, Lorg/eclipse/jgit/blame/Candidate;->getParentCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    move v3, v2

    :goto_8
    if-lt v3, v0, :cond_150

    .line 792
    iget-object v3, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    if-eqz v3, :cond_5e

    .line 793
    new-array v3, v0, [Lorg/eclipse/jgit/diff/DiffEntry;

    move v5, v2

    :goto_11
    if-lt v5, v0, :cond_15

    move-object v5, v3

    goto :goto_5f

    .line 795
    :cond_15
    invoke-virtual {p1, v5}, Lorg/eclipse/jgit/blame/Candidate;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v6

    if-eqz v4, :cond_20

    .line 796
    aget-object v7, v4, v5

    if-eqz v7, :cond_20

    goto :goto_5b

    .line 799
    :cond_20
    iget-object v7, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget-object v8, p1, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-direct {p0, v6, v7, v8}, Lorg/eclipse/jgit/blame/BlameGenerator;->findRename(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v7

    if-nez v7, :cond_2b

    goto :goto_5b

    .line 803
    :cond_2b
    instance-of v8, p1, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;

    if-eqz v8, :cond_3e

    if-nez v4, :cond_33

    .line 805
    new-array v4, v0, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 806
    :cond_33
    invoke-virtual {v7}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v6

    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    aput-object v6, v4, v0

    goto :goto_59

    .line 807
    :cond_3e
    invoke-virtual {v7}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v8

    iget-object v9, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v8, v9}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v8

    if-nez v8, :cond_59

    .line 814
    invoke-virtual {v7}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v0

    iput-object v0, p1, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 815
    invoke-direct {p0, p1, v6}, Lorg/eclipse/jgit/blame/BlameGenerator;->blameEntireRegionOnParent(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result p1

    return p1

    .line 818
    :cond_59
    :goto_59
    aput-object v7, v3, v5

    :goto_5b
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    :cond_5e
    move-object v5, v1

    :goto_5f
    move-object v6, v4

    .line 823
    new-array v7, v0, [Lorg/eclipse/jgit/blame/Candidate;

    move v3, v2

    :goto_63
    if-lt v3, v0, :cond_67

    goto/16 :goto_e9

    .line 825
    :cond_67
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/blame/Candidate;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v4

    if-eqz v5, :cond_98

    .line 828
    aget-object v8, v5, v3

    if-eqz v8, :cond_98

    .line 829
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v8

    .line 830
    aget-object v9, v5, v3

    invoke-virtual {v9}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v9

    .line 829
    invoke-virtual {p1, v8, v4, v9}, Lorg/eclipse/jgit/blame/Candidate;->create(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/blame/Candidate;

    move-result-object v4

    .line 831
    aget-object v8, v5, v3

    invoke-virtual {v8}, Lorg/eclipse/jgit/diff/DiffEntry;->getScore()I

    move-result v8

    iput v8, v4, Lorg/eclipse/jgit/blame/Candidate;->renameScore:I

    .line 832
    aget-object v8, v5, v3

    invoke-virtual {v8}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v8

    invoke-virtual {v8}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    iput-object v8, v4, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    goto :goto_ac

    :cond_98
    if-eqz v6, :cond_14c

    .line 833
    aget-object v8, v6, v3

    if-eqz v8, :cond_14c

    .line 834
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v8

    iget-object v9, p1, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {p1, v8, v4, v9}, Lorg/eclipse/jgit/blame/Candidate;->create(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/blame/Candidate;

    move-result-object v4

    .line 835
    aget-object v8, v6, v3

    iput-object v8, v4, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    .line 841
    :goto_ac
    instance-of v8, p1, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;

    if-eqz v8, :cond_c4

    .line 842
    iget-object v9, v4, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    iget-object v10, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v9, v10}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v9

    if-eqz v9, :cond_c4

    .line 844
    iget-object v9, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    iput-object v9, v4, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    .line 845
    new-instance v9, Lorg/eclipse/jgit/diff/EditList;

    invoke-direct {v9, v2}, Lorg/eclipse/jgit/diff/EditList;-><init>(I)V

    goto :goto_d5

    .line 847
    :cond_c4
    iget-object v9, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v4, v9}, Lorg/eclipse/jgit/blame/Candidate;->loadText(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 848
    iget-object v9, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    iget-object v10, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->textComparator:Lorg/eclipse/jgit/diff/RawTextComparator;

    .line 849
    iget-object v11, v4, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    iget-object v12, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    .line 848
    invoke-virtual {v9, v10, v11, v12}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->diff(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object v9

    .line 852
    :goto_d5
    invoke-virtual {v9}, Lorg/eclipse/jgit/diff/EditList;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_139

    if-eqz v8, :cond_e1

    .line 857
    aput-object v4, v7, v3

    goto/16 :goto_14c

    .line 861
    :cond_e1
    iget-object v5, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    iput-object v5, v4, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 862
    iput-object v1, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 863
    aput-object v4, v7, v3

    .line 886
    :goto_e9
    instance-of v3, p1, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;

    if-eqz v3, :cond_122

    move-object v3, v1

    move v4, v2

    :goto_ef
    if-lt v4, v0, :cond_f9

    if-eqz v1, :cond_f8

    .line 915
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/blame/BlameGenerator;->result(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result p1

    return p1

    :cond_f8
    return v2

    .line 893
    :cond_f9
    aget-object v5, v7, v4

    if-nez v5, :cond_fe

    goto :goto_11f

    .line 897
    :cond_fe
    iget-object v6, v5, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    if-eqz v6, :cond_110

    .line 898
    iget-object v6, v5, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/blame/Candidate;->copy(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/blame/Candidate;

    move-result-object v6

    if-eqz v3, :cond_10e

    .line 900
    iput-object v6, v3, Lorg/eclipse/jgit/blame/Candidate;->queueNext:Lorg/eclipse/jgit/blame/Candidate;

    move-object v3, v6

    goto :goto_110

    :cond_10e
    move-object v1, v6

    move-object v3, v1

    .line 908
    :cond_110
    :goto_110
    iget-object v6, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    if-eqz v6, :cond_11f

    .line 909
    iget-object v6, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    invoke-virtual {v6}, Lorg/eclipse/jgit/blame/Region;->deepCopy()Lorg/eclipse/jgit/blame/Region;

    move-result-object v6

    iput-object v6, v5, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 910
    invoke-direct {p0, v5}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate;)V

    :cond_11f
    :goto_11f
    add-int/lit8 v4, v4, 0x1

    goto :goto_ef

    :cond_122
    move v1, v2

    :goto_123
    if-lt v1, v0, :cond_12f

    .line 925
    iget-object v0, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    if-eqz v0, :cond_12e

    .line 926
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->result(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result p1

    return p1

    :cond_12e
    return v2

    .line 921
    :cond_12f
    aget-object v3, v7, v1

    if-eqz v3, :cond_136

    .line 922
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate;)V

    :cond_136
    add-int/lit8 v1, v1, 0x1

    goto :goto_123

    .line 867
    :cond_139
    invoke-virtual {v4, v9, p1}, Lorg/eclipse/jgit/blame/Candidate;->takeBlame(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/blame/Candidate;)V

    .line 871
    iget-object v9, v4, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    if-eqz v9, :cond_14c

    if-eqz v8, :cond_14a

    .line 877
    iget-object v8, v4, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 878
    iget-object v9, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    iput-object v9, v4, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 879
    iput-object v8, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 882
    :cond_14a
    aput-object v4, v7, v3

    :cond_14c
    :goto_14c
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_63

    .line 779
    :cond_150
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/blame/Candidate;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5

    .line 780
    iget-object v6, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 781
    iget-object v6, p1, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-direct {p0, v5, v6}, Lorg/eclipse/jgit/blame/BlameGenerator;->find(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Z

    move-result v6

    if-nez v6, :cond_162

    goto :goto_181

    .line 783
    :cond_162
    instance-of v6, p1, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;

    if-nez v6, :cond_175

    iget-object v6, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v7, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/lib/MutableObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v6

    if-eqz v6, :cond_175

    .line 784
    invoke-direct {p0, p1, v5}, Lorg/eclipse/jgit/blame/BlameGenerator;->blameEntireRegionOnParent(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result p1

    return p1

    :cond_175
    if-nez v4, :cond_179

    .line 786
    new-array v4, v0, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 787
    :cond_179
    iget-object v5, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/MutableObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    aput-object v5, v4, v3

    :goto_181
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_8
.end method

.method private processOne(Lorg/eclipse/jgit/blame/Candidate;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 698
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/blame/Candidate;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    if-nez v1, :cond_10

    .line 700
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/blame/Candidate;->getNextCandidate(I)Lorg/eclipse/jgit/blame/Candidate;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->split(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result p1

    return p1

    .line 701
    :cond_10
    iget-object v2, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 703
    iget-object v2, p1, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/blame/BlameGenerator;->find(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Z

    move-result v2

    if-eqz v2, :cond_31

    .line 704
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v2, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/MutableObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 705
    invoke-direct {p0, p1, v1}, Lorg/eclipse/jgit/blame/BlameGenerator;->blameEntireRegionOnParent(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result p1

    return p1

    .line 706
    :cond_2c
    invoke-direct {p0, p1, v1}, Lorg/eclipse/jgit/blame/BlameGenerator;->splitBlameWithParent(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result p1

    return p1

    .line 709
    :cond_31
    iget-object v2, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v2, :cond_3a

    .line 710
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->result(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result p1

    return p1

    .line 712
    :cond_3a
    iget-object v2, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget-object v3, p1, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-direct {p0, v1, v2, v3}, Lorg/eclipse/jgit/blame/BlameGenerator;->findRename(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v2

    if-nez v2, :cond_49

    .line 714
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->result(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result p1

    return p1

    .line 716
    :cond_49
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v3

    iget-object v4, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v3

    if-nez v3, :cond_65

    .line 719
    iput-object v1, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 720
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v1

    iput-object v1, p1, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 721
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate;)V

    return v0

    .line 725
    :cond_65
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    .line 726
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v3

    .line 725
    invoke-virtual {p1, v0, v1, v3}, Lorg/eclipse/jgit/blame/Candidate;->create(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/blame/Candidate;

    move-result-object v0

    .line 727
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    .line 728
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffEntry;->getScore()I

    move-result v1

    iput v1, v0, Lorg/eclipse/jgit/blame/Candidate;->renameScore:I

    .line 729
    iget-object v1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/blame/Candidate;->loadText(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 730
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->split(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result p1

    return p1
.end method

.method private push(Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;)V
    .registers 4

    .line 647
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->queue:Lorg/eclipse/jgit/blame/Candidate;

    if-eqz v0, :cond_e

    .line 649
    iget-object v1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/blame/Candidate;->remove(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    const/4 v1, 0x0

    .line 650
    iput-object v1, v0, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 651
    iput-object v0, p1, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->parent:Lorg/eclipse/jgit/blame/Candidate;

    .line 653
    :cond_e
    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->queue:Lorg/eclipse/jgit/blame/Candidate;

    return-void
.end method

.method private push(Lorg/eclipse/jgit/blame/Candidate;)V
    .registers 6

    .line 657
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/blame/Candidate;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 668
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->queue:Lorg/eclipse/jgit/blame/Candidate;

    :goto_a
    if-nez v0, :cond_d

    goto :goto_1a

    .line 669
    :cond_d
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/blame/Candidate;->canMergeRegions(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 670
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/blame/Candidate;->mergeRegions(Lorg/eclipse/jgit/blame/Candidate;)V

    return-void

    .line 668
    :cond_17
    iget-object v0, v0, Lorg/eclipse/jgit/blame/Candidate;->queueNext:Lorg/eclipse/jgit/blame/Candidate;

    goto :goto_a

    .line 675
    :cond_1a
    :goto_1a
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/blame/Candidate;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 679
    invoke-virtual {p1}, Lorg/eclipse/jgit/blame/Candidate;->getTime()I

    move-result v0

    .line 680
    iget-object v1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->queue:Lorg/eclipse/jgit/blame/Candidate;

    if-eqz v1, :cond_40

    .line 681
    invoke-virtual {v1}, Lorg/eclipse/jgit/blame/Candidate;->getTime()I

    move-result v2

    if-lt v0, v2, :cond_2e

    goto :goto_40

    .line 688
    :cond_2e
    :goto_2e
    iget-object v2, v1, Lorg/eclipse/jgit/blame/Candidate;->queueNext:Lorg/eclipse/jgit/blame/Candidate;

    if-eqz v2, :cond_3b

    .line 689
    invoke-virtual {v2}, Lorg/eclipse/jgit/blame/Candidate;->getTime()I

    move-result v3

    if-lt v0, v3, :cond_39

    goto :goto_3b

    :cond_39
    move-object v1, v2

    goto :goto_2e

    .line 690
    :cond_3b
    :goto_3b
    iput-object v2, p1, Lorg/eclipse/jgit/blame/Candidate;->queueNext:Lorg/eclipse/jgit/blame/Candidate;

    .line 691
    iput-object p1, v1, Lorg/eclipse/jgit/blame/Candidate;->queueNext:Lorg/eclipse/jgit/blame/Candidate;

    return-void

    .line 682
    :cond_40
    :goto_40
    iput-object v1, p1, Lorg/eclipse/jgit/blame/Candidate;->queueNext:Lorg/eclipse/jgit/blame/Candidate;

    .line 683
    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->queue:Lorg/eclipse/jgit/blame/Candidate;

    return-void
.end method

.method private result(Lorg/eclipse/jgit/blame/Candidate;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 621
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/blame/Candidate;->beginResult(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 622
    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outCandidate:Lorg/eclipse/jgit/blame/Candidate;

    .line 623
    iget-object p1, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outRegion:Lorg/eclipse/jgit/blame/Region;

    if-eqz p1, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method private reverseResult(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Candidate;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 632
    iget-object v0, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/blame/Candidate;->copy(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/blame/Candidate;

    move-result-object p1

    .line 633
    iget-object p2, p2, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    iput-object p2, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 634
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->result(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result p1

    return p1
.end method

.method private split(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Candidate;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 750
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    iget-object v1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->textComparator:Lorg/eclipse/jgit/diff/RawTextComparator;

    .line 751
    iget-object v2, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    iget-object v3, p2, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    .line 750
    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->diff(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object v0

    .line 752
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/EditList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1b

    .line 756
    iget-object p2, p2, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    iput-object p2, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 757
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate;)V

    return v2

    .line 761
    :cond_1b
    invoke-virtual {p1, v0, p2}, Lorg/eclipse/jgit/blame/Candidate;->takeBlame(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/blame/Candidate;)V

    .line 762
    iget-object v0, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    if-eqz v0, :cond_25

    .line 763
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate;)V

    .line 764
    :cond_25
    iget-object v0, p2, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    if-eqz v0, :cond_37

    .line 765
    instance-of v0, p2, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;

    if-eqz v0, :cond_32

    .line 766
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/blame/BlameGenerator;->reverseResult(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result p1

    return p1

    .line 767
    :cond_32
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/blame/BlameGenerator;->result(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result p1

    return p1

    :cond_37
    return v2
.end method

.method private splitBlameWithParent(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 742
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    iget-object v1, p1, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {p1, v0, p2, v1}, Lorg/eclipse/jgit/blame/Candidate;->create(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/blame/Candidate;

    move-result-object p2

    .line 743
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iput-object v0, p2, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    .line 744
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/blame/Candidate;->loadText(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 745
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->split(Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 1085
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    const/4 v0, 0x0

    .line 1086
    iput-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->queue:Lorg/eclipse/jgit/blame/Candidate;

    .line 1087
    iput-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outCandidate:Lorg/eclipse/jgit/blame/Candidate;

    .line 1088
    iput-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outRegion:Lorg/eclipse/jgit/blame/Region;

    return-void
.end method

.method public computeBlameResult()Lorg/eclipse/jgit/blame/BlameResult;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 548
    :try_start_0
    invoke-static {p0}, Lorg/eclipse/jgit/blame/BlameResult;->create(Lorg/eclipse/jgit/blame/BlameGenerator;)Lorg/eclipse/jgit/blame/BlameResult;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 550
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameResult;->computeAll()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_d

    .line 553
    :cond_9
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->close()V

    return-object v0

    :catchall_d
    move-exception v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->close()V

    .line 554
    throw v0
.end method

.method public getRegionLength()I
    .registers 2

    .line 1043
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outRegion:Lorg/eclipse/jgit/blame/Region;

    iget v0, v0, Lorg/eclipse/jgit/blame/Region;->length:I

    return v0
.end method

.method public getRenameDetector()Lorg/eclipse/jgit/diff/RenameDetector;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 243
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    return-object v0
.end method

.method public getRenameScore()I
    .registers 2

    .line 977
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outCandidate:Lorg/eclipse/jgit/blame/Candidate;

    iget v0, v0, Lorg/eclipse/jgit/blame/Candidate;->renameScore:I

    return v0
.end method

.method public getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 178
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method public getResultContents()Lorg/eclipse/jgit/diff/RawText;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1073
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->queue:Lorg/eclipse/jgit/blame/Candidate;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return-object v0
.end method

.method public getResultEnd()I
    .registers 3

    .line 1029
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outRegion:Lorg/eclipse/jgit/blame/Region;

    .line 1030
    iget v1, v0, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    iget v0, v0, Lorg/eclipse/jgit/blame/Region;->length:I

    add-int/2addr v1, v0

    return v1
.end method

.method public getResultPath()Ljava/lang/String;
    .registers 2

    .line 187
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getResultStart()I
    .registers 2

    .line 1015
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outRegion:Lorg/eclipse/jgit/blame/Region;

    iget v0, v0, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    return v0
.end method

.method public getSourceAuthor()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 949
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outCandidate:Lorg/eclipse/jgit/blame/Candidate;

    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/Candidate;->getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    return-object v0
.end method

.method public getSourceCommit()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    .line 940
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outCandidate:Lorg/eclipse/jgit/blame/Candidate;

    iget-object v0, v0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object v0
.end method

.method public getSourceCommitter()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 958
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getSourceCommit()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 959
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitterIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return-object v0
.end method

.method public getSourceContents()Lorg/eclipse/jgit/diff/RawText;
    .registers 2

    .line 1057
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outCandidate:Lorg/eclipse/jgit/blame/Candidate;

    iget-object v0, v0, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    return-object v0
.end method

.method public getSourceEnd()I
    .registers 3

    .line 1003
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outRegion:Lorg/eclipse/jgit/blame/Region;

    .line 1004
    iget v1, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    iget v0, v0, Lorg/eclipse/jgit/blame/Region;->length:I

    add-int/2addr v1, v0

    return v1
.end method

.method public getSourcePath()Ljava/lang/String;
    .registers 2

    .line 968
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outCandidate:Lorg/eclipse/jgit/blame/Candidate;

    iget-object v0, v0, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSourceStart()I
    .registers 2

    .line 990
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outRegion:Lorg/eclipse/jgit/blame/Region;

    iget v0, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    return v0
.end method

.method public newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;
    .registers 3

    .line 536
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    return-object p1
.end method

.method public next()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 569
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outRegion:Lorg/eclipse/jgit/blame/Region;

    const/4 v1, 0x1

    if-eqz v0, :cond_29

    .line 571
    iget v2, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->remaining:I

    iget v3, v0, Lorg/eclipse/jgit/blame/Region;->length:I

    sub-int/2addr v2, v3

    iput v2, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->remaining:I

    .line 572
    iget-object v2, v0, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    if-eqz v2, :cond_15

    .line 573
    iget-object v0, v0, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    iput-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outRegion:Lorg/eclipse/jgit/blame/Region;

    return v1

    .line 577
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outCandidate:Lorg/eclipse/jgit/blame/Candidate;

    iget-object v0, v0, Lorg/eclipse/jgit/blame/Candidate;->queueNext:Lorg/eclipse/jgit/blame/Candidate;

    if-eqz v0, :cond_24

    .line 578
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outCandidate:Lorg/eclipse/jgit/blame/Candidate;

    iget-object v0, v0, Lorg/eclipse/jgit/blame/Candidate;->queueNext:Lorg/eclipse/jgit/blame/Candidate;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->result(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result v0

    return v0

    :cond_24
    const/4 v0, 0x0

    .line 580
    iput-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outCandidate:Lorg/eclipse/jgit/blame/Candidate;

    .line 581
    iput-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->outRegion:Lorg/eclipse/jgit/blame/Region;

    .line 586
    :cond_29
    iget v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->remaining:I

    if-nez v0, :cond_32

    .line 587
    invoke-direct {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->done()Z

    move-result v0

    return v0

    .line 590
    :cond_32
    invoke-direct {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->pop()Lorg/eclipse/jgit/blame/Candidate;

    move-result-object v0

    if-nez v0, :cond_3d

    .line 592
    invoke-direct {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->done()Z

    move-result v0

    return v0

    .line 594
    :cond_3d
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/Candidate;->getParentCount()I

    move-result v2

    if-ne v2, v1, :cond_4a

    .line 596
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->processOne(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result v0

    if-eqz v0, :cond_32

    return v1

    :cond_4a
    if-ge v1, v2, :cond_53

    .line 600
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->processMerge(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result v0

    if-eqz v0, :cond_32

    return v1

    .line 603
    :cond_53
    instance-of v2, v0, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;

    if-nez v2, :cond_32

    .line 610
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->result(Lorg/eclipse/jgit/blame/Candidate;)Z

    move-result v0

    return v0
.end method

.method public prepareHead()Lorg/eclipse/jgit/blame/BlameGenerator;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/NoHeadException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 310
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    const-string v1, "HEAD"

    .line 311
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_f7

    .line 316
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v1

    const/4 v5, 0x0

    if-eqz v1, :cond_1a

    .line 317
    invoke-virtual {p0, v5, v2}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/blame/BlameGenerator;

    move-result-object v0

    return-object v0

    .line 319
    :cond_1a
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v1

    .line 320
    :try_start_1e
    new-instance v6, Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-direct {v6, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_23
    .catchall {:try_start_1e .. :try_end_23} :catchall_ed

    .line 321
    :try_start_23
    sget-object v7, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setOperationType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)V

    .line 322
    new-instance v7, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-direct {v7, v0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 323
    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v8

    .line 324
    new-instance v9, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-direct {v9, v1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v6, v9}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v1

    .line 325
    invoke-virtual {v7, v6, v1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    .line 326
    iget-object v7, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 327
    invoke-virtual {v6, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 328
    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v3
    :try_end_49
    .catchall {:try_start_23 .. :try_end_49} :catchall_e7

    if-nez v3, :cond_4f

    .line 362
    :try_start_4b
    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_ed

    return-object p0

    .line 332
    :cond_4f
    :try_start_4f
    const-class v3, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 331
    invoke-virtual {v6, v1, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/dircache/DirCacheIterator;
    :try_end_57
    .catchall {:try_start_4f .. :try_end_57} :catchall_e7

    if-nez v1, :cond_5d

    .line 362
    :try_start_59
    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_ed

    return-object p0

    .line 337
    :cond_5d
    :try_start_5d
    const-class v3, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-virtual {v6, v8, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    if-eqz v3, :cond_e3

    .line 338
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryRawMode()I

    move-result v7

    invoke-static {v7}, Lorg/eclipse/jgit/blame/BlameGenerator;->isFile(I)Z

    move-result v7

    if-nez v7, :cond_72

    goto :goto_e3

    .line 342
    :cond_72
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryContentLength()J

    move-result-wide v7
    :try_end_76
    .catchall {:try_start_5d .. :try_end_76} :catchall_e7

    .line 343
    :try_start_76
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->openEntryStream()Ljava/io/InputStream;

    move-result-object v9
    :try_end_7a
    .catchall {:try_start_76 .. :try_end_7a} :catchall_d9

    .line 344
    :try_start_7a
    new-instance v10, Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v9, v7, v8}, Lorg/eclipse/jgit/blame/BlameGenerator;->getBytes(Ljava/lang/String;Ljava/io/InputStream;J)[B

    move-result-object v3

    invoke-direct {v10, v3}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V
    :try_end_8b
    .catchall {:try_start_7a .. :try_end_8b} :catchall_d1

    if-eqz v9, :cond_90

    .line 346
    :try_start_8d
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_90
    .catchall {:try_start_8d .. :try_end_90} :catchall_d9

    .line 347
    :cond_90
    :try_start_90
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v1

    .line 348
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v3

    if-nez v3, :cond_a8

    .line 349
    invoke-virtual {p0, v5, v2}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/blame/BlameGenerator;

    .line 350
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p0, v5, v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/blame/BlameGenerator;

    .line 351
    invoke-virtual {p0, v5, v10}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Ljava/lang/String;Lorg/eclipse/jgit/diff/RawText;)Lorg/eclipse/jgit/blame/BlameGenerator;

    goto :goto_cd

    .line 355
    :cond_a8
    new-instance v1, Lorg/eclipse/jgit/blame/Candidate$HeadCandidate;

    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3

    iget-object v7, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 356
    invoke-direct {p0, v0, v2}, Lorg/eclipse/jgit/blame/BlameGenerator;->getHeads(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;)Ljava/util/List;

    move-result-object v0

    .line 355
    invoke-direct {v1, v3, v7, v0}, Lorg/eclipse/jgit/blame/Candidate$HeadCandidate;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/treewalk/filter/PathFilter;Ljava/util/List;)V

    .line 357
    iput-object v10, v1, Lorg/eclipse/jgit/blame/Candidate$HeadCandidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    .line 358
    new-instance v0, Lorg/eclipse/jgit/blame/Region;

    invoke-virtual {v10}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v2

    invoke-direct {v0, v4, v4, v2}, Lorg/eclipse/jgit/blame/Region;-><init>(III)V

    iput-object v0, v1, Lorg/eclipse/jgit/blame/Candidate$HeadCandidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 359
    invoke-virtual {v10}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->remaining:I

    .line 360
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate;)V
    :try_end_cd
    .catchall {:try_start_90 .. :try_end_cd} :catchall_e7

    .line 362
    :goto_cd
    :try_start_cd
    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_d0
    .catchall {:try_start_cd .. :try_end_d0} :catchall_ed

    return-object p0

    :catchall_d1
    move-exception v0

    move-object v5, v0

    if-eqz v9, :cond_d8

    .line 346
    :try_start_d5
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    :cond_d8
    throw v5
    :try_end_d9
    .catchall {:try_start_d5 .. :try_end_d9} :catchall_d9

    :catchall_d9
    move-exception v0

    if-eqz v5, :cond_e2

    if-eq v5, v0, :cond_e1

    :try_start_de
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e1
    move-object v0, v5

    :cond_e2
    throw v0
    :try_end_e3
    .catchall {:try_start_de .. :try_end_e3} :catchall_e7

    .line 362
    :cond_e3
    :goto_e3
    :try_start_e3
    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    return-object p0

    :catchall_e7
    move-exception v0

    move-object v5, v0

    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v5
    :try_end_ed
    .catchall {:try_start_e3 .. :try_end_ed} :catchall_ed

    :catchall_ed
    move-exception v0

    if-eqz v5, :cond_f6

    if-eq v5, v0, :cond_f5

    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f5
    move-object v0, v5

    :cond_f6
    throw v0

    .line 313
    :cond_f7
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 314
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->noSuchRefKnown:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v4

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 313
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public push(Ljava/lang/String;Lorg/eclipse/jgit/diff/RawText;)Lorg/eclipse/jgit/blame/BlameGenerator;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_8

    .line 286
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->blameNotCommittedYet:Ljava/lang/String;

    .line 287
    :cond_8
    new-instance v0, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;

    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    .line 288
    iget-object v2, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 287
    invoke-direct {v0, v1, p1, v2}, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    .line 289
    iput-object p2, v0, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    .line 290
    new-instance p1, Lorg/eclipse/jgit/blame/Region;

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p1, v2, v2, v1}, Lorg/eclipse/jgit/blame/Region;-><init>(III)V

    iput-object p1, v0, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 291
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->remaining:I

    .line 292
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;)V

    return-object p0
.end method

.method public push(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/blame/BlameGenerator;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 415
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    .line 416
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getType()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne v1, v2, :cond_4e

    if-nez p1, :cond_16

    .line 418
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->blameNotCommittedYet:Ljava/lang/String;

    .line 419
    :cond_16
    new-instance v1, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;

    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v2

    .line 420
    iget-object v4, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 419
    invoke-direct {v1, v2, p1, v4}, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    .line 421
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, v1, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    .line 422
    new-instance p1, Lorg/eclipse/jgit/diff/RawText;

    const p2, 0x7fffffff

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    iput-object p1, v1, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    .line 423
    new-instance p1, Lorg/eclipse/jgit/blame/Region;

    iget-object p2, v1, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result p2

    invoke-direct {p1, v3, v3, p2}, Lorg/eclipse/jgit/blame/Region;-><init>(III)V

    iput-object p1, v1, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 424
    iget-object p1, v1, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->remaining:I

    .line 425
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;)V

    return-object p0

    .line 429
    :cond_4e
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    .line 430
    iget-object p2, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/blame/BlameGenerator;->find(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Z

    move-result p2

    if-nez p2, :cond_5d

    return-object p0

    .line 433
    :cond_5d
    new-instance p2, Lorg/eclipse/jgit/blame/Candidate;

    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-direct {p2, v0, p1, v1}, Lorg/eclipse/jgit/blame/Candidate;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    .line 434
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/MutableObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p2, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    .line 435
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/blame/Candidate;->loadText(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 436
    new-instance p1, Lorg/eclipse/jgit/blame/Region;

    iget-object v0, p2, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v0

    invoke-direct {p1, v3, v3, v0}, Lorg/eclipse/jgit/blame/Region;-><init>(III)V

    iput-object p1, p2, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 437
    iget-object p1, p2, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->remaining:I

    .line 438
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate;)V

    return-object p0
.end method

.method public push(Ljava/lang/String;[B)Lorg/eclipse/jgit/blame/BlameGenerator;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    new-instance v0, Lorg/eclipse/jgit/diff/RawText;

    invoke-direct {v0, p2}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Ljava/lang/String;Lorg/eclipse/jgit/diff/RawText;)Lorg/eclipse/jgit/blame/BlameGenerator;

    move-result-object p1

    return-object p1
.end method

.method public reverse(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Collection;)Lorg/eclipse/jgit/blame/BlameGenerator;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Ljava/util/Collection<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)",
            "Lorg/eclipse/jgit/blame/BlameGenerator;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 503
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->initRevPool(Z)V

    .line 505
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    .line 506
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->find(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Z

    move-result v0

    if-nez v0, :cond_15

    return-object p0

    .line 509
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 510
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1e
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_5e

    .line 513
    :cond_24
    iget-object p2, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p2

    if-nez p2, :cond_24

    .line 517
    new-instance p2, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;

    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    .line 518
    iget-object v1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->resultPath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 517
    invoke-direct {p2, v0, p1, v1}, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    .line 519
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/MutableObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p2, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    .line 520
    iget-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;->loadText(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 521
    new-instance p1, Lorg/eclipse/jgit/blame/Region;

    iget-object v0, p2, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p1, v1, v1, v0}, Lorg/eclipse/jgit/blame/Region;-><init>(III)V

    iput-object p1, p2, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 522
    iget-object p1, p2, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->remaining:I

    .line 523
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/blame/BlameGenerator;->push(Lorg/eclipse/jgit/blame/Candidate;)V

    return-object p0

    .line 510
    :cond_5e
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    .line 511
    iget-object v1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->revPool:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_1e
.end method

.method public reverse(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/blame/BlameGenerator;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 471
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/blame/BlameGenerator;->reverse(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Collection;)Lorg/eclipse/jgit/blame/BlameGenerator;

    move-result-object p1

    return-object p1
.end method

.method public setDiffAlgorithm(Lorg/eclipse/jgit/diff/DiffAlgorithm;)Lorg/eclipse/jgit/blame/BlameGenerator;
    .registers 2

    .line 198
    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    return-object p0
.end method

.method public setFollowFileRenames(Z)Lorg/eclipse/jgit/blame/BlameGenerator;
    .registers 3

    if-eqz p1, :cond_e

    .line 228
    new-instance p1, Lorg/eclipse/jgit/diff/RenameDetector;

    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/diff/RenameDetector;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    goto :goto_11

    :cond_e
    const/4 p1, 0x0

    .line 230
    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    :goto_11
    return-object p0
.end method

.method public setTextComparator(Lorg/eclipse/jgit/diff/RawTextComparator;)Lorg/eclipse/jgit/blame/BlameGenerator;
    .registers 2

    .line 210
    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameGenerator;->textComparator:Lorg/eclipse/jgit/diff/RawTextComparator;

    return-object p0
.end method
