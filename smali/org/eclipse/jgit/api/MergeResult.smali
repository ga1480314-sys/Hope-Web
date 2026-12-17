###### Class org.eclipse.jgit.api.MergeResult (org.eclipse.jgit.api.MergeResult)
.class public Lorg/eclipse/jgit/api/MergeResult;
.super Ljava/lang/Object;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
    }
.end annotation


# instance fields
.field private base:Lorg/eclipse/jgit/lib/ObjectId;

.field private checkoutConflicts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private conflicts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[[I>;"
        }
    .end annotation
.end field

.field private description:Ljava/lang/String;

.field private failingPaths:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
            ">;"
        }
    .end annotation
.end field

.field private mergeStatus:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field private mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

.field private mergedCommits:[Lorg/eclipse/jgit/lib/ObjectId;

.field private newHead:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 325
    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeResult;->checkoutConflicts:Ljava/util/List;

    .line 326
    sget-object p1, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->CHECKOUT_CONFLICT:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeResult;->mergeStatus:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "[",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Lorg/eclipse/jgit/api/MergeResult$MergeStatus;",
            "Lorg/eclipse/jgit/merge/MergeStrategy;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "*>;>;)V"
        }
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 242
    invoke-direct/range {v0 .. v7}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/lang/String;)V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "[",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Lorg/eclipse/jgit/api/MergeResult$MergeStatus;",
            "Lorg/eclipse/jgit/merge/MergeStrategy;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "*>;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v8, p7

    .line 272
    invoke-direct/range {v0 .. v8}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "[",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Lorg/eclipse/jgit/api/MergeResult$MergeStatus;",
            "Lorg/eclipse/jgit/merge/MergeStrategy;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "*>;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 299
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 304
    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeResult;->newHead:Lorg/eclipse/jgit/lib/ObjectId;

    .line 305
    iput-object p3, p0, Lorg/eclipse/jgit/api/MergeResult;->mergedCommits:[Lorg/eclipse/jgit/lib/ObjectId;

    .line 306
    iput-object p2, p0, Lorg/eclipse/jgit/api/MergeResult;->base:Lorg/eclipse/jgit/lib/ObjectId;

    .line 307
    iput-object p4, p0, Lorg/eclipse/jgit/api/MergeResult;->mergeStatus:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 308
    iput-object p5, p0, Lorg/eclipse/jgit/api/MergeResult;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 309
    iput-object p8, p0, Lorg/eclipse/jgit/api/MergeResult;->description:Ljava/lang/String;

    .line 310
    iput-object p7, p0, Lorg/eclipse/jgit/api/MergeResult;->failingPaths:Ljava/util/Map;

    if-eqz p6, :cond_38

    .line 313
    invoke-interface {p6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 312
    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_22

    goto :goto_38

    .line 313
    :cond_22
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 314
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/merge/MergeResult;

    invoke-virtual {p0, p3, p2}, Lorg/eclipse/jgit/api/MergeResult;->addConflict(Ljava/lang/String;Lorg/eclipse/jgit/merge/MergeResult;)V

    goto :goto_1b

    :cond_38
    :goto_38
    return-void
.end method


# virtual methods
.method public addConflict(Ljava/lang/String;Lorg/eclipse/jgit/merge/MergeResult;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "*>;)V"
        }
    .end annotation

    .line 419
    invoke-virtual {p2}, Lorg/eclipse/jgit/merge/MergeResult;->containsConflicts()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 421
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->conflicts:Ljava/util/Map;

    if-nez v0, :cond_12

    .line 422
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->conflicts:Ljava/util/Map;

    .line 425
    :cond_12
    invoke-virtual {p2}, Lorg/eclipse/jgit/merge/MergeResult;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_96

    .line 431
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->mergedCommits:[Lorg/eclipse/jgit/lib/ObjectId;

    array-length v0, v0

    const/4 v3, 0x1

    add-int/2addr v0, v3

    const/4 v4, 0x2

    new-array v4, v4, [I

    aput v0, v4, v3

    aput v2, v4, v1

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [[I

    .line 432
    invoke-virtual {p2}, Lorg/eclipse/jgit/merge/MergeResult;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, -0x1

    move p2, v5

    :cond_39
    :goto_39
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_45

    .line 451
    iget-object p2, p0, Lorg/eclipse/jgit/api/MergeResult;->conflicts:Ljava/util/Map;

    invoke-interface {p2, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 432
    :cond_45
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/merge/MergeChunk;

    .line 435
    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeChunk;->getConflictState()Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    move-result-object v2

    sget-object v6, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->FIRST_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v2, v6}, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_73

    if-le p2, v5, :cond_60

    .line 439
    aget-object v2, v3, p2

    iget-object v6, p0, Lorg/eclipse/jgit/api/MergeResult;->mergedCommits:[Lorg/eclipse/jgit/lib/ObjectId;

    array-length v6, v6

    aput v1, v2, v6

    :cond_60
    add-int/lit8 p2, p2, 0x1

    .line 442
    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeChunk;->getEnd()I

    move-result v2

    .line 443
    aget-object v6, v3, p2

    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeChunk;->getSequenceIndex()I

    move-result v7

    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeChunk;->getBegin()I

    move-result v8

    aput v8, v6, v7

    goto :goto_74

    :cond_73
    move v2, v1

    .line 445
    :goto_74
    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeChunk;->getConflictState()Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    move-result-object v6

    sget-object v7, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NEXT_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_39

    .line 446
    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeChunk;->getEnd()I

    move-result v6

    if-le v6, v2, :cond_89

    .line 447
    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeChunk;->getEnd()I

    .line 448
    :cond_89
    aget-object v2, v3, p2

    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeChunk;->getSequenceIndex()I

    move-result v6

    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeChunk;->getBegin()I

    move-result v0

    aput v0, v2, v6

    goto :goto_39

    .line 425
    :cond_96
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/merge/MergeChunk;

    .line 426
    invoke-virtual {v3}, Lorg/eclipse/jgit/merge/MergeChunk;->getConflictState()Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->FIRST_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_18
.end method

.method public addConflict(Ljava/lang/String;[[I)V
    .registers 4

    .line 405
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->conflicts:Ljava/util/Map;

    if-nez v0, :cond_b

    .line 406
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->conflicts:Ljava/util/Map;

    .line 407
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->conflicts:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getBase()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 364
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->base:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getCheckoutConflicts()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 516
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->checkoutConflicts:Ljava/util/List;

    return-object v0
.end method

.method public getConflicts()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[[I>;"
        }
    .end annotation

    .line 495
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->conflicts:Ljava/util/Map;

    return-object v0
.end method

.method public getFailingPaths()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
            ">;"
        }
    .end annotation

    .line 506
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->failingPaths:Ljava/util/Map;

    return-object v0
.end method

.method public getMergeStatus()Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
    .registers 2

    .line 344
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->mergeStatus:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    return-object v0
.end method

.method public getMergedCommits()[Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 353
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->mergedCommits:[Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getNewHead()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 335
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->newHead:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public setConflicts(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[[I>;)V"
        }
    .end annotation

    .line 393
    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeResult;->conflicts:Ljava/util/Map;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 10

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 373
    iget-object v1, p0, Lorg/eclipse/jgit/api/MergeResult;->mergedCommits:[Lorg/eclipse/jgit/lib/ObjectId;

    array-length v2, v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    move v6, v3

    move v5, v4

    :goto_c
    const-string v7, ", "

    if-lt v5, v2, :cond_4f

    .line 381
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->mergeUsingStrategyResultedInDescription:Ljava/lang/String;

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v4

    .line 382
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->base:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeStrategy;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    aput-object v0, v2, v3

    const/4 v0, 0x3

    .line 383
    iget-object v3, p0, Lorg/eclipse/jgit/api/MergeResult;->mergeStatus:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    aput-object v3, v2, v0

    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeResult;->description:Ljava/lang/String;

    if-nez v0, :cond_38

    const-string v0, ""

    goto :goto_47

    :cond_38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/eclipse/jgit/api/MergeResult;->description:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_47
    const/4 v3, 0x4

    aput-object v0, v2, v3

    .line 380
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 373
    :cond_4f
    aget-object v8, v1, v5

    if-nez v6, :cond_57

    .line 375
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_58

    :cond_57
    move v6, v4

    .line 378
    :goto_58
    invoke-static {v8}, Lorg/eclipse/jgit/lib/ObjectId;->toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_c
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus (org.eclipse.jgit.api.MergeResult$MergeStatus)
.class public abstract enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.super Ljava/lang/Enum;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4409
    name = "MergeStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/MergeResult$MergeStatus;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ABORTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum ALREADY_UP_TO_DATE:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum CHECKOUT_CONFLICT:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum CONFLICTING:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum FAILED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum FAST_FORWARD:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum FAST_FORWARD_SQUASHED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum MERGED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum MERGED_NOT_COMMITTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum MERGED_SQUASHED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum MERGED_SQUASHED_NOT_COMMITTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

.field public static final enum NOT_SUPPORTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 34
    new-instance v0, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$1;

    const-string v1, "FAST_FORWARD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$1;-><init>(Ljava/lang/String;I)V

    .line 35
    sput-object v0, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->FAST_FORWARD:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 46
    new-instance v1, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$2;

    const-string v3, "FAST_FORWARD_SQUASHED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$2;-><init>(Ljava/lang/String;I)V

    .line 49
    sput-object v1, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->FAST_FORWARD_SQUASHED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 60
    new-instance v3, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$3;

    const-string v5, "ALREADY_UP_TO_DATE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$3;-><init>(Ljava/lang/String;I)V

    .line 61
    sput-object v3, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->ALREADY_UP_TO_DATE:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 72
    new-instance v5, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$4;

    const-string v7, "FAILED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$4;-><init>(Ljava/lang/String;I)V

    .line 73
    sput-object v5, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->FAILED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 84
    new-instance v7, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$5;

    const-string v9, "MERGED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$5;-><init>(Ljava/lang/String;I)V

    .line 85
    sput-object v7, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->MERGED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 96
    new-instance v9, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$6;

    const-string v11, "MERGED_SQUASHED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$6;-><init>(Ljava/lang/String;I)V

    .line 99
    sput-object v9, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->MERGED_SQUASHED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 110
    new-instance v11, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$7;

    const-string v13, "MERGED_SQUASHED_NOT_COMMITTED"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$7;-><init>(Ljava/lang/String;I)V

    .line 113
    sput-object v11, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->MERGED_SQUASHED_NOT_COMMITTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 124
    new-instance v13, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$8;

    const-string v15, "CONFLICTING"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$8;-><init>(Ljava/lang/String;I)V

    .line 125
    sput-object v13, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->CONFLICTING:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 136
    new-instance v15, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$9;

    const-string v14, "ABORTED"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$9;-><init>(Ljava/lang/String;I)V

    .line 139
    sput-object v15, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->ABORTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 150
    new-instance v14, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$10;

    const-string v12, "MERGED_NOT_COMMITTED"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$10;-><init>(Ljava/lang/String;I)V

    .line 153
    sput-object v14, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->MERGED_NOT_COMMITTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 164
    new-instance v12, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$11;

    const-string v10, "NOT_SUPPORTED"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$11;-><init>(Ljava/lang/String;I)V

    .line 165
    sput-object v12, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->NOT_SUPPORTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 176
    new-instance v10, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$12;

    const-string v8, "CHECKOUT_CONFLICT"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus$12;-><init>(Ljava/lang/String;I)V

    .line 181
    sput-object v10, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->CHECKOUT_CONFLICT:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    const/16 v8, 0xc

    new-array v8, v8, [Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    aput-object v0, v8, v2

    aput-object v1, v8, v4

    const/4 v0, 0x2

    aput-object v3, v8, v0

    const/4 v0, 0x3

    aput-object v5, v8, v0

    const/4 v0, 0x4

    aput-object v7, v8, v0

    const/4 v0, 0x5

    aput-object v9, v8, v0

    const/4 v0, 0x6

    aput-object v11, v8, v0

    const/4 v0, 0x7

    aput-object v13, v8, v0

    const/16 v0, 0x8

    aput-object v15, v8, v0

    const/16 v0, 0x9

    aput-object v14, v8, v0

    const/16 v0, 0xa

    aput-object v12, v8, v0

    aput-object v10, v8, v6

    .line 33
    sput-object v8, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 33
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V
    .registers 4

    .line 33
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public abstract isSuccessful()Z
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass1 (org.eclipse.jgit.api.MergeResult$MergeStatus$1)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$1;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Fast-forward"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass10 (org.eclipse.jgit.api.MergeResult$MergeStatus$10)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$10;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 153
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Merged-not-committed"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass11 (org.eclipse.jgit.api.MergeResult$MergeStatus$11)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$11;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 165
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Not-yet-supported"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass12 (org.eclipse.jgit.api.MergeResult$MergeStatus$12)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$12;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 181
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Checkout Conflict"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass2 (org.eclipse.jgit.api.MergeResult$MergeStatus$2)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$2;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Fast-forward-squashed"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass3 (org.eclipse.jgit.api.MergeResult$MergeStatus$3)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$3;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 61
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Already-up-to-date"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass4 (org.eclipse.jgit.api.MergeResult$MergeStatus$4)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$4;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 73
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Failed"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass5 (org.eclipse.jgit.api.MergeResult$MergeStatus$5)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$5;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Merged"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass6 (org.eclipse.jgit.api.MergeResult$MergeStatus$6)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$6;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 99
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Merged-squashed"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass7 (org.eclipse.jgit.api.MergeResult$MergeStatus$7)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$7;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 113
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Merged-squashed-not-committed"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass8 (org.eclipse.jgit.api.MergeResult$MergeStatus$8)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$8;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 125
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Conflicting"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeResult.MergeStatus.AnonymousClass9 (org.eclipse.jgit.api.MergeResult$MergeStatus$9)
.class enum Lorg/eclipse/jgit/api/MergeResult$MergeStatus$9;
.super Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.source "MergeResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeResult$MergeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 139
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/MergeResult$MergeStatus;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Aborted"

    return-object v0
.end method
