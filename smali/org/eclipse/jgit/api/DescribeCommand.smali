###### Class org.eclipse.jgit.api.DescribeCommand (org.eclipse.jgit.api.DescribeCommand)
.class public Lorg/eclipse/jgit/api/DescribeCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "DescribeCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final TAG_TIE_BREAKER:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private always:Z

.field private longDesc:Z

.field private matchers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/FileNameMatcher;",
            ">;"
        }
    .end annotation
.end field

.field private maxCandidates:I

.field private target:Lorg/eclipse/jgit/revwalk/RevCommit;

.field private useAll:Z

.field private useTags:Z

.field private final w:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method public static synthetic $r8$lambda$59dBXEgPJPpLyOHMjjgchXv5PTE(Lorg/eclipse/jgit/api/DescribeCommand;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/DescribeCommand;->getObjectIdFromRef(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$a19LNjoaiggWn0kgRhmFnTLhVCo(Lorg/eclipse/jgit/api/DescribeCommand;Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 2

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/DescribeCommand;->filterLightweightTags(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result p0

    return p0
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 98
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/16 v0, 0xa

    .line 64
    iput v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->maxCandidates:I

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->matchers:Ljava/util/List;

    .line 238
    new-instance v0, Lorg/eclipse/jgit/api/DescribeCommand$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/api/DescribeCommand$1;-><init>(Lorg/eclipse/jgit/api/DescribeCommand;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->TAG_TIE_BREAKER:Ljava/util/Comparator;

    .line 99
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    const/4 p1, 0x0

    .line 100
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/api/DescribeCommand;)Lorg/eclipse/jgit/revwalk/RevWalk;
    .registers 1

    .line 52
    iget-object p0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-object p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/api/DescribeCommand;Lorg/eclipse/jgit/lib/Ref;ILorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/api/DescribeCommand;->longDescription(Lorg/eclipse/jgit/lib/Ref;ILorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private filterLightweightTags(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 4

    .line 451
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    const/4 v0, 0x0

    .line 453
    :try_start_5
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->useAll:Z

    if-nez v1, :cond_18

    iget-boolean v1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->useTags:Z

    if-nez v1, :cond_18

    if-eqz p1, :cond_17

    iget-object v1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTag(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTag;

    move-result-object p1
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_15} :catch_1a

    if-nez p1, :cond_18

    :cond_17
    return v0

    :cond_18
    const/4 p1, 0x1

    return p1

    :catch_1a
    return v0
.end method

.method private formatRefName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "refs/tags/"

    .line 437
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_14

    :cond_f
    const/4 v0, 0x5

    .line 438
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :goto_14
    return-object p1
.end method

.method private getBestMatch(Ljava/util/List;)Ljava/util/Optional;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/Optional<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_66

    .line 257
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_66

    .line 259
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->matchers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    .line 260
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->TAG_TIE_BREAKER:Ljava/util/Comparator;

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 261
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 265
    :cond_22
    invoke-static {}, Ljava/util/stream/Stream;->empty()Ljava/util/stream/Stream;

    move-result-object v0

    .line 266
    iget-object v2, p0, Lorg/eclipse/jgit/api/DescribeCommand;->matchers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_3d

    .line 276
    iget-object p1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->TAG_TIE_BREAKER:Ljava/util/Comparator;

    invoke-interface {v0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 266
    :cond_3d
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;

    .line 267
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    .line 268
    new-instance v5, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, v3}, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/api/DescribeCommand;Lorg/eclipse/jgit/fnmatch/FileNameMatcher;)V

    .line 267
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/util/stream/Stream;

    aput-object v0, v4, v1

    const/4 v0, 0x1

    aput-object v3, v4, v0

    .line 274
    invoke-static {v4}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v3, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    goto :goto_2c

    .line 258
    :cond_66
    :goto_66
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method private getObjectIdFromRef(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/JGitInternalException;
        }
    .end annotation

    .line 282
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-nez v0, :cond_14

    .line 284
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_14} :catch_15

    :cond_14
    return-object v0

    :catch_15
    move-exception p1

    .line 288
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method static synthetic lambda$1(Ljava/util/stream/Stream;)Ljava/util/stream/Stream;
    .registers 1

    return-object p0
.end method

.method static synthetic lambda$4(Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;)I
    .registers 2

    .line 420
    iget p0, p0, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->depth:I

    iget p1, p1, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->depth:I

    sub-int/2addr p0, p1

    return p0
.end method

.method private longDescription(Lorg/eclipse/jgit/lib/Ref;ILorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 211
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/DescribeCommand;->formatRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    .line 212
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, p1

    iget-object p1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/ObjectReader;->abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    .line 213
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v0, p2

    const-string p1, "%s-%d-g%s"

    .line 210
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/DescribeCommand;->call()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 301
    :try_start_1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/DescribeCommand;->checkCallable()V

    .line 302
    iget-object v1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->target:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v1, :cond_d

    const-string v1, "HEAD"

    .line 303
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/api/DescribeCommand;->setTarget(Ljava/lang/String;)Lorg/eclipse/jgit/api/DescribeCommand;

    .line 306
    :cond_d
    iget-object v1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v1

    .line 307
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/DescribeCommand;->useAll:Z

    if-eqz v2, :cond_1a

    const-string v2, "refs/"

    goto :goto_1c

    :cond_1a
    const-string v2, "refs/tags/"

    :goto_1c
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 308
    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    .line 309
    new-instance v2, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda2;-><init>(Lorg/eclipse/jgit/api/DescribeCommand;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 310
    new-instance v2, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda3;-><init>(Lorg/eclipse/jgit/api/DescribeCommand;)V

    invoke-static {v2}, Ljava/util/stream/Collectors;->groupingBy(Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 313
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-direct {v2}, Lorg/eclipse/jgit/revwalk/RevFlagSet;-><init>()V

    .line 354
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 357
    iget-object v4, p0, Lorg/eclipse/jgit/api/DescribeCommand;->target:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-direct {p0, v4}, Lorg/eclipse/jgit/api/DescribeCommand;->getBestMatch(Ljava/util/List;)Ljava/util/Optional;

    move-result-object v4

    .line 358
    invoke-virtual {v4}, Ljava/util/Optional;->isPresent()Z

    move-result v5

    if-eqz v5, :cond_80

    .line 359
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->longDesc:Z

    if-eqz v1, :cond_69

    invoke-virtual {v4}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    iget-object v2, p0, Lorg/eclipse/jgit/api/DescribeCommand;->target:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-direct {p0, v1, v0, v2}, Lorg/eclipse/jgit/api/DescribeCommand;->longDescription(Lorg/eclipse/jgit/lib/Ref;ILorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object v1

    goto :goto_77

    .line 360
    :cond_69
    invoke-virtual {v4}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/api/DescribeCommand;->formatRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_77} :catch_152
    .catchall {:try_start_1 .. :try_end_77} :catchall_150

    .line 426
    :goto_77
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/DescribeCommand;->setCallable(Z)V

    .line 427
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v1

    .line 363
    :cond_80
    :try_start_80
    iget-object v4, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v5, p0, Lorg/eclipse/jgit/api/DescribeCommand;->target:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    move v4, v0

    .line 367
    :goto_88
    iget-object v5, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5

    if-nez v5, :cond_91

    goto :goto_c9

    .line 368
    :cond_91
    invoke-virtual {v5, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->hasAny(Lorg/eclipse/jgit/revwalk/RevFlagSet;)Z

    move-result v6

    if-nez v6, :cond_b7

    .line 372
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-direct {p0, v6}, Lorg/eclipse/jgit/api/DescribeCommand;->getBestMatch(Ljava/util/List;)Ljava/util/Optional;

    move-result-object v6

    .line 373
    invoke-virtual {v6}, Ljava/util/Optional;->isPresent()Z

    move-result v7

    if-eqz v7, :cond_b7

    .line 374
    new-instance v7, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;

    invoke-virtual {v6}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/Ref;

    invoke-direct {v7, p0, v5, v6, v2}, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;-><init>(Lorg/eclipse/jgit/api/DescribeCommand;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    .line 375
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 376
    iput v4, v7, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->depth:I

    .line 382
    :cond_b7
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_bb
    :goto_bb
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_13c

    .line 390
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    iget v6, p0, Lorg/eclipse/jgit/api/DescribeCommand;->maxCandidates:I

    if-lt v5, v6, :cond_138

    .line 401
    :goto_c9
    iget-object v1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    if-nez v1, :cond_101

    .line 415
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_ee

    .line 416
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->always:Z

    if-eqz v1, :cond_ec

    iget-object v1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/api/DescribeCommand;->target:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v1

    goto :goto_77

    :cond_ec
    const/4 v1, 0x0

    goto :goto_77

    .line 420
    :cond_ee
    new-instance v1, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda4;-><init>()V

    .line 419
    invoke-static {v3, v1}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;

    .line 422
    iget-object v2, p0, Lorg/eclipse/jgit/api/DescribeCommand;->target:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->describe(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_77

    .line 402
    :cond_101
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->hasAll(Lorg/eclipse/jgit/revwalk/RevFlagSet;)Z

    move-result v4

    if-eqz v4, :cond_11a

    .line 404
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    array-length v4, v1

    move v5, v0

    :goto_10d
    if-lt v5, v4, :cond_110

    goto :goto_c9

    :cond_110
    aget-object v6, v1, v5

    .line 405
    sget-object v7, Lorg/eclipse/jgit/revwalk/RevFlag;->SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_10d

    .line 407
    :cond_11a
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_11e
    :goto_11e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_125

    goto :goto_c9

    :cond_125
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;

    .line 408
    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->reaches(Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v6

    if-nez v6, :cond_11e

    .line 409
    iget v6, v5, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->depth:I

    add-int/lit8 v6, v6, 0x1

    iput v6, v5, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->depth:I

    goto :goto_11e

    :cond_138
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_88

    .line 382
    :cond_13c
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;

    .line 383
    invoke-virtual {v7, v5}, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->reaches(Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v8

    if-nez v8, :cond_bb

    .line 384
    iget v8, v7, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->depth:I

    add-int/lit8 v8, v8, 0x1

    iput v8, v7, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->depth:I
    :try_end_14e
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_14e} :catch_152
    .catchall {:try_start_80 .. :try_end_14e} :catchall_150

    goto/16 :goto_bb

    :catchall_150
    move-exception v1

    goto :goto_15d

    :catch_152
    move-exception v1

    .line 424
    :try_start_153
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_15d
    .catchall {:try_start_153 .. :try_end_15d} :catchall_150

    .line 426
    :goto_15d
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/DescribeCommand;->setCallable(Z)V

    .line 427
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 428
    throw v1
.end method

.method synthetic lambda$0$org-eclipse-jgit-api-DescribeCommand(Lorg/eclipse/jgit/fnmatch/FileNameMatcher;Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 3

    .line 269
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/api/DescribeCommand;->formatRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->append(Ljava/lang/String;)V

    .line 270
    invoke-virtual {p1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->isMatch()Z

    move-result p2

    .line 271
    invoke-virtual {p1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->reset()V

    return p2
.end method

.method public setAll(Z)Lorg/eclipse/jgit/api/DescribeCommand;
    .registers 2

    .line 173
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->useAll:Z

    return-object p0
.end method

.method public setAlways(Z)Lorg/eclipse/jgit/api/DescribeCommand;
    .registers 2

    .line 204
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->always:Z

    return-object p0
.end method

.method public setLong(Z)Lorg/eclipse/jgit/api/DescribeCommand;
    .registers 2

    .line 157
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->longDesc:Z

    return-object p0
.end method

.method public varargs setMatch([Ljava/lang/String;)Lorg/eclipse/jgit/api/DescribeCommand;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    .line 232
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-lt v1, v0, :cond_5

    return-object p0

    :cond_5
    aget-object v2, p1, v1

    .line 233
    iget-object v3, p0, Lorg/eclipse/jgit/api/DescribeCommand;->matchers:Ljava/util/List;

    new-instance v4, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;

    const/4 v5, 0x0

    invoke-direct {v4, v2, v5}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;-><init>(Ljava/lang/String;Ljava/lang/Character;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method public setTags(Z)Lorg/eclipse/jgit/api/DescribeCommand;
    .registers 2

    .line 189
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->useTags:Z

    return-object p0
.end method

.method public setTarget(Ljava/lang/String;)Lorg/eclipse/jgit/api/DescribeCommand;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 141
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/DescribeCommand;->setTarget(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/api/DescribeCommand;

    move-result-object p1

    return-object p1

    .line 140
    :cond_d
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setTarget(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/api/DescribeCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand;->w:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/DescribeCommand;->target:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object p0
.end method

###### Class org.eclipse.jgit.api.DescribeCommand.AnonymousClass1 (org.eclipse.jgit.api.DescribeCommand$1)
.class Lorg/eclipse/jgit/api/DescribeCommand$1;
.super Ljava/lang/Object;
.source "DescribeCommand.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/DescribeCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/api/DescribeCommand;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/api/DescribeCommand;)V
    .registers 2

    .line 238
    iput-object p1, p0, Lorg/eclipse/jgit/api/DescribeCommand$1;->this$0:Lorg/eclipse/jgit/api/DescribeCommand;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private tagDate(Lorg/eclipse/jgit/lib/Ref;)Ljava/util/Date;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand$1;->this$0:Lorg/eclipse/jgit/api/DescribeCommand;

    invoke-static {v0}, Lorg/eclipse/jgit/api/DescribeCommand;->access$1(Lorg/eclipse/jgit/api/DescribeCommand;)Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object v0

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTag(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTag;

    move-result-object p1

    .line 251
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand$1;->this$0:Lorg/eclipse/jgit/api/DescribeCommand;

    invoke-static {v0}, Lorg/eclipse/jgit/api/DescribeCommand;->access$1(Lorg/eclipse/jgit/api/DescribeCommand;)Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseBody(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 252
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevTag;->getTaggerIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    check-cast p2, Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/api/DescribeCommand$1;->compare(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)I
    .registers 3

    .line 243
    :try_start_0
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/api/DescribeCommand$1;->tagDate(Lorg/eclipse/jgit/lib/Ref;)Ljava/util/Date;

    move-result-object p2

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/DescribeCommand$1;->tagDate(Lorg/eclipse/jgit/lib/Ref;)Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result p1
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c} :catch_d

    return p1

    :catch_d
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.api.DescribeCommand.C1Candidate (org.eclipse.jgit.api.DescribeCommand$1Candidate)
.class Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;
.super Ljava/lang/Object;
.source "DescribeCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/api/DescribeCommand;->call()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Candidate"
.end annotation


# instance fields
.field depth:I

.field final flag:Lorg/eclipse/jgit/revwalk/RevFlag;

.field final tag:Lorg/eclipse/jgit/lib/Ref;

.field final synthetic this$0:Lorg/eclipse/jgit/api/DescribeCommand;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/api/DescribeCommand;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/revwalk/RevFlagSet;)V
    .registers 6

    .line 328
    iput-object p1, p0, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->this$0:Lorg/eclipse/jgit/api/DescribeCommand;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 329
    iput-object p3, p0, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->tag:Lorg/eclipse/jgit/lib/Ref;

    .line 330
    invoke-static {p1}, Lorg/eclipse/jgit/api/DescribeCommand;->access$1(Lorg/eclipse/jgit/api/DescribeCommand;)Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object v0

    invoke-interface {p3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p3

    iput-object p3, p0, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->flag:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 332
    invoke-virtual {p4, p3}, Lorg/eclipse/jgit/revwalk/RevFlagSet;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    .line 333
    invoke-static {p1}, Lorg/eclipse/jgit/api/DescribeCommand;->access$1(Lorg/eclipse/jgit/api/DescribeCommand;)Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object p1

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/revwalk/RevWalk;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 334
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 339
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/revwalk/RevCommit;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    return-void
.end method


# virtual methods
.method describe(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->this$0:Lorg/eclipse/jgit/api/DescribeCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->tag:Lorg/eclipse/jgit/lib/Ref;

    iget v2, p0, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->depth:I

    invoke-static {v0, v1, v2, p1}, Lorg/eclipse/jgit/api/DescribeCommand;->access$2(Lorg/eclipse/jgit/api/DescribeCommand;Lorg/eclipse/jgit/lib/Ref;ILorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method reaches(Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3

    .line 346
    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;->flag:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.api.DescribeCommand$$ExternalSyntheticLambda0 (org.eclipse.jgit.api.DescribeCommand$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/api/DescribeCommand;

.field public final synthetic f$1:Lorg/eclipse/jgit/fnmatch/FileNameMatcher;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/api/DescribeCommand;Lorg/eclipse/jgit/fnmatch/FileNameMatcher;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/api/DescribeCommand;

    iput-object p2, p0, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda0;->f$1:Lorg/eclipse/jgit/fnmatch/FileNameMatcher;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/api/DescribeCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda0;->f$1:Lorg/eclipse/jgit/fnmatch/FileNameMatcher;

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/api/DescribeCommand;->lambda$0$org-eclipse-jgit-api-DescribeCommand(Lorg/eclipse/jgit/fnmatch/FileNameMatcher;Lorg/eclipse/jgit/lib/Ref;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.api.DescribeCommand$$ExternalSyntheticLambda1 (org.eclipse.jgit.api.DescribeCommand$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda1;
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

    check-cast p1, Ljava/util/stream/Stream;

    invoke-static {p1}, Lorg/eclipse/jgit/api/DescribeCommand;->lambda$1(Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.api.DescribeCommand$$ExternalSyntheticLambda2 (org.eclipse.jgit.api.DescribeCommand$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/api/DescribeCommand;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/api/DescribeCommand;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/api/DescribeCommand;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/api/DescribeCommand;

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/api/DescribeCommand;->$r8$lambda$a19LNjoaiggWn0kgRhmFnTLhVCo(Lorg/eclipse/jgit/api/DescribeCommand;Lorg/eclipse/jgit/lib/Ref;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.api.DescribeCommand$$ExternalSyntheticLambda3 (org.eclipse.jgit.api.DescribeCommand$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/api/DescribeCommand;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/api/DescribeCommand;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/api/DescribeCommand;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/api/DescribeCommand;

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/api/DescribeCommand;->$r8$lambda$59dBXEgPJPpLyOHMjjgchXv5PTE(Lorg/eclipse/jgit/api/DescribeCommand;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.api.DescribeCommand$$ExternalSyntheticLambda4 (org.eclipse.jgit.api.DescribeCommand$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/eclipse/jgit/api/DescribeCommand$$ExternalSyntheticLambda4;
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

    check-cast p1, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;

    check-cast p2, Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/api/DescribeCommand;->lambda$4(Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;Lorg/eclipse/jgit/api/DescribeCommand$1Candidate;)I

    move-result p1

    return p1
.end method
