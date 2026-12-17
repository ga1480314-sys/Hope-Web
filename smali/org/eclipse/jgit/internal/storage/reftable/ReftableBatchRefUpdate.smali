###### Class org.eclipse.jgit.internal.storage.reftable.ReftableBatchRefUpdate (org.eclipse.jgit.internal.storage.reftable.ReftableBatchRefUpdate)
.class public abstract Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;
.super Lorg/eclipse/jgit/lib/BatchRefUpdate;
.source "ReftableBatchRefUpdate.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I


# instance fields
.field private final lock:Ljava/util/concurrent/locks/Lock;

.field private final refDb:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

.field private final repository:Lorg/eclipse/jgit/lib/Repository;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I
    .registers 3

    .line 57
    sget-object v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->values()[Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

    return-object v0
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/RefDatabase;Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;Ljava/util/concurrent/locks/Lock;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 5

    .line 78
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;-><init>(Lorg/eclipse/jgit/lib/RefDatabase;)V

    .line 79
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->refDb:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    .line 80
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lock:Ljava/util/concurrent/locks/Lock;

    .line 81
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method

.method private checkConflicting(Ljava/util/List;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 199
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    .line 200
    new-instance v2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 201
    new-instance v2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 202
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 205
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x1

    move v4, v3

    :goto_2b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_6a

    .line 224
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->isAtomic()Z

    move-result v0

    if-eqz v0, :cond_50

    if-nez v4, :cond_4f

    .line 226
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    .line 227
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 228
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    :cond_4f
    return v4

    .line 233
    :cond_50
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_54
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_5b

    return v6

    :cond_5b
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 234
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object p1

    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne p1, v0, :cond_54

    return v3

    .line 205
    :cond_6a
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 206
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v7

    sget-object v8, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v7, v8, :cond_79

    goto :goto_2b

    .line 210
    :cond_79
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v7

    .line 211
    iget-object v8, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->refDb:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v8, v7, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->isNameConflicting(Ljava/lang/String;Ljava/util/TreeSet;Ljava/util/Set;)Z

    move-result v8

    if-eqz v8, :cond_9d

    .line 212
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->isAtomic()Z

    move-result v4

    if-eqz v4, :cond_97

    .line 214
    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v8

    iget-object v8, v8, Lorg/eclipse/jgit/internal/JGitText;->transactionAborted:Ljava/lang/String;

    .line 213
    invoke-virtual {v5, v4, v8}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto :goto_9c

    .line 216
    :cond_97
    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    :goto_9c
    move v4, v6

    .line 221
    :cond_9d
    invoke-virtual {v0, v7}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_2b
.end method

.method private checkExpected(Ljava/util/List;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 244
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 245
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->refDb:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->matchOld(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 246
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    .line 247
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->isAtomic()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 248
    invoke-static {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->abort(Ljava/lang/Iterable;)V

    const/4 p1, 0x0

    return p1
.end method

.method private checkNonFastForwards(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/List;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 179
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->isAllowNonFastForwards()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 182
    :cond_8
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_13

    return v1

    :cond_13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 183
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->updateType(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 184
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v3, v4, :cond_c

    .line 185
    sget-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    .line 186
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->isAtomic()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 187
    invoke-static {p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->abort(Ljava/lang/Iterable;)V

    const/4 p1, 0x0

    return p1
.end method

.method private checkObjectExistence(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/List;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 159
    :try_start_12
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 160
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;
    :try_end_27
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_12 .. :try_end_27} :catch_28

    goto :goto_4

    .line 167
    :catch_28
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    .line 168
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->isAtomic()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 169
    invoke-static {p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->abort(Ljava/lang/Iterable;)V

    const/4 p1, 0x0

    return p1
.end method

.method private getPending()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation

    .line 152
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->getCommands()Ljava/util/List;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->filter(Ljava/util/List;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z
    .registers 2

    .line 200
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object p0

    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/lang/String;
    .registers 1

    .line 201
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$2(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z
    .registers 2

    .line 227
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object p0

    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method static synthetic lambda$3(Lorg/eclipse/jgit/transport/ReceiveCommand;)V
    .registers 2

    .line 228
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    return-void
.end method

.method private static matchOld(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 3
    .param p1    # Lorg/eclipse/jgit/lib/Ref;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-nez p1, :cond_1a

    .line 258
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 259
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldSymref()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0

    .line 260
    :cond_1a
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 261
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldSymref()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 263
    :cond_31
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    if-nez p1, :cond_3b

    .line 265
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 267
    :cond_3b
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p0

    return p0
.end method

.method private static toNewRefs(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/List;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 349
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 350
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_14

    return-object v0

    :cond_14
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 351
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eq v2, v3, :cond_23

    goto :goto_d

    .line 355
    :cond_23
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v2

    .line 356
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 357
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewSymref()Ljava/lang/String;

    move-result-object v1

    .line 358
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-static {v4, v3}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_47

    if-nez v1, :cond_47

    .line 360
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v3, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v1, v3, v2, v5}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_47
    if-eqz v1, :cond_59

    .line 363
    new-instance v3, Lorg/eclipse/jgit/lib/SymbolicRef;

    .line 364
    new-instance v4, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v6, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v4, v6, v1, v5}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    invoke-direct {v3, v2, v4}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    .line 363
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 368
    :cond_59
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    .line 370
    instance-of v4, v1, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v4, :cond_65

    .line 371
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v5

    :cond_65
    if-eqz v5, :cond_76

    .line 374
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    sget-object v4, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 375
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevObject;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-direct {v1, v4, v2, v3, v5}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 374
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 377
    :cond_76
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    sget-object v4, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v1, v4, v2, v3}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d
.end method

.method private toResultString(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/lang/String;
    .registers 4

    .line 324
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_26

    const/4 v0, 0x2

    const-string v1, "forced-update"

    if-eq p1, v0, :cond_1c

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1b

    const/4 p1, 0x0

    return-object p1

    :cond_1b
    return-object v1

    .line 337
    :cond_1c
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->isAllowNonFastForwards()Z

    move-result p1

    if-eqz p1, :cond_23

    goto :goto_25

    :cond_23
    const-string v1, "fast-forward"

    :goto_25
    return-object v1

    :cond_26
    const-string p1, "created"

    return-object p1
.end method

.method private writeLog(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;JLjava/util/List;)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;",
            "J",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p0

    .line 294
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 295
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 296
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_8a

    .line 300
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 302
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v3

    if-nez v3, :cond_29

    .line 304
    new-instance v3, Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    :cond_29
    move-object v4, v3

    .line 306
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2e
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_35

    return-void

    :cond_35
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Ljava/lang/String;

    .line 307
    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 308
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->isRefLogDisabled(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result v3

    if-eqz v3, :cond_49

    goto :goto_2e

    .line 311
    :cond_49
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->getRefLogMessage(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/lang/String;

    move-result-object v3

    .line 312
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->isRefLogIncludingResult(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result v5

    if-eqz v5, :cond_79

    .line 313
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->toResultString(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_79

    .line 315
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_60

    goto :goto_77

    :cond_60
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ": "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_77
    move-object v12, v5

    goto :goto_7a

    :cond_79
    move-object v12, v3

    .line 318
    :goto_7a
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    .line 319
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v11

    move-object v5, p1

    move-wide/from16 v7, p2

    move-object v9, v4

    .line 318
    invoke-virtual/range {v5 .. v12}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeLog(Ljava/lang/String;JLorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    goto :goto_2e

    .line 296
    :cond_8a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 297
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13
.end method


# virtual methods
.method protected abstract applyUpdates(Ljava/util/List;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 87
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->getPending()Ljava/util/List;

    move-result-object p2

    .line 88
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    :cond_b
    if-eqz p3, :cond_10

    .line 92
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->setPushOptions(Ljava/util/List;)V

    .line 95
    :cond_10
    :try_start_10
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->checkObjectExistence(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/List;)Z

    move-result p3

    if-nez p3, :cond_17

    return-void

    .line 101
    :cond_17
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->getPending()Ljava/util/List;

    move-result-object p2

    .line 102
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->checkNonFastForwards(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/List;)Z

    move-result p3

    if-nez p3, :cond_22

    return-void

    .line 105
    :cond_22
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->getPending()Ljava/util/List;

    move-result-object p2

    .line 107
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p3}, Ljava/util/concurrent/locks/Lock;->lock()V
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_2b} :catch_8b

    .line 109
    :try_start_2b
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->checkExpected(Ljava/util/List;)Z

    move-result p3
    :try_end_2f
    .catchall {:try_start_2b .. :try_end_2f} :catchall_84

    if-nez p3, :cond_37

    .line 130
    :try_start_31
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_36} :catch_8b

    return-void

    .line 112
    :cond_37
    :try_start_37
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->getPending()Ljava/util/List;

    move-result-object p2

    .line 113
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->checkConflicting(Ljava/util/List;)Z

    move-result p3
    :try_end_3f
    .catchall {:try_start_37 .. :try_end_3f} :catchall_84

    if-nez p3, :cond_47

    .line 130
    :try_start_41
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_41 .. :try_end_46} :catch_8b

    return-void

    .line 116
    :cond_47
    :try_start_47
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->getPending()Ljava/util/List;

    move-result-object p2

    .line 117
    sget-object p3, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->MAX_WAIT:Ljava/time/Duration;

    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->blockUntilTimestamps(Ljava/time/Duration;)Z

    move-result p3
    :try_end_51
    .catchall {:try_start_47 .. :try_end_51} :catchall_84

    if-nez p3, :cond_59

    .line 130
    :try_start_53
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_58} :catch_8b

    return-void

    .line 121
    :cond_59
    :try_start_59
    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->toNewRefs(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 122
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->applyUpdates(Ljava/util/List;Ljava/util/List;)V

    .line 123
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_64
    :goto_64
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3
    :try_end_68
    .catchall {:try_start_59 .. :try_end_68} :catchall_84

    if-nez p3, :cond_70

    .line 130
    :try_start_6a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6a .. :try_end_6f} :catch_8b

    goto :goto_9c

    .line 123
    :cond_70
    :try_start_70
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 124
    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v0, v1, :cond_64

    .line 126
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V
    :try_end_83
    .catchall {:try_start_70 .. :try_end_83} :catchall_84

    goto :goto_64

    :catchall_84
    move-exception p1

    .line 130
    :try_start_85
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 131
    throw p1
    :try_end_8b
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_8b} :catch_8b

    :catch_8b
    const/4 p1, 0x0

    .line 133
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    sget-object p3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const-string v0, "io error"

    invoke-virtual {p1, p3, v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    .line 134
    invoke-static {p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->abort(Ljava/lang/Iterable;)V

    :goto_9c
    return-void
.end method

.method protected write(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Ljava/util/List;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->refDb:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->nextUpdateIndex()J

    move-result-wide v0

    .line 285
    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v2

    .line 286
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->begin()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v2

    invoke-virtual {v2, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->sortAndWriteRefs(Ljava/util/Collection;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 287
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->isRefLogDisabled()Z

    move-result p2

    if-nez p2, :cond_1e

    .line 288
    invoke-direct {p0, p1, v0, v1, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->writeLog(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;JLjava/util/List;)V

    :cond_1e
    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableBatchRefUpdate$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.reftable.ReftableBatchRefUpdate$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lambda$0(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableBatchRefUpdate$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.reftable.ReftableBatchRefUpdate$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda1;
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

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lambda$1(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableBatchRefUpdate$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.storage.reftable.ReftableBatchRefUpdate$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lambda$2(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableBatchRefUpdate$$ExternalSyntheticLambda3 (org.eclipse.jgit.internal.storage.reftable.ReftableBatchRefUpdate$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;->lambda$3(Lorg/eclipse/jgit/transport/ReceiveCommand;)V

    return-void
.end method
