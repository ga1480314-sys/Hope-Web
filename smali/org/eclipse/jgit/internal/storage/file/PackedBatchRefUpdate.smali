###### Class org.eclipse.jgit.internal.storage.file.PackedBatchRefUpdate (org.eclipse.jgit.internal.storage.file.PackedBatchRefUpdate)
.class Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;
.super Lorg/eclipse/jgit/lib/BatchRefUpdate;
.source "PackedBatchRefUpdate.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I
    .registers 3

    .line 87
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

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
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;)V
    .registers 2

    .line 91
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;-><init>(Lorg/eclipse/jgit/lib/RefDatabase;)V

    .line 92
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    return-void
.end method

.method private static applyUpdates(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/util/RefList;Ljava/util/List;)Lorg/eclipse/jgit/util/RefList;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v0

    .line 336
    invoke-static {p2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 340
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_af

    .line 352
    new-instance v3, Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v0

    add-int/2addr v0, v2

    invoke-direct {v3, v0}, Lorg/eclipse/jgit/util/RefList$Builder;-><init>(I)V

    move v0, v1

    move v2, v0

    .line 355
    :goto_25
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v5

    if-lt v0, v5, :cond_36

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v5

    if-lt v2, v5, :cond_36

    .line 396
    invoke-virtual {v3}, Lorg/eclipse/jgit/util/RefList$Builder;->toRefList()Lorg/eclipse/jgit/util/RefList;

    move-result-object p0

    return-object p0

    .line 356
    :cond_36
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v5

    const/4 v6, 0x0

    if-ge v0, v5, :cond_42

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v5

    goto :goto_43

    :cond_42
    move-object v5, v6

    .line 357
    :goto_43
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v2, v7, :cond_50

    .line 358
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/transport/ReceiveCommand;

    goto :goto_51

    :cond_50
    move-object v7, v6

    :goto_51
    if-eqz v5, :cond_62

    if-eqz v7, :cond_62

    .line 362
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v8

    goto :goto_6b

    :cond_62
    if-nez v5, :cond_66

    move v8, v4

    goto :goto_6b

    :cond_66
    if-nez v7, :cond_6a

    const/4 v8, -0x1

    goto :goto_6b

    :cond_6a
    move v8, v1

    :goto_6b
    if-gez v8, :cond_73

    .line 370
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    :goto_70
    add-int/lit8 v0, v0, 0x1

    goto :goto_25

    :cond_73
    if-lez v8, :cond_8b

    .line 374
    invoke-virtual {v7}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v5

    sget-object v8, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-eq v5, v8, :cond_81

    .line 375
    invoke-static {v7, p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->lockFailure(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/util/List;)V

    return-object v6

    .line 379
    :cond_81
    invoke-static {p0, v7}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->peeledRef(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 384
    :cond_8b
    invoke-virtual {v7}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v8, v5}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v5

    if-nez v5, :cond_9d

    .line 385
    invoke-static {v7, p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->lockFailure(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/util/List;)V

    return-object v6

    .line 389
    :cond_9d
    invoke-virtual {v7}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-eq v5, v6, :cond_ac

    .line 390
    invoke-static {p0, v7}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->peeledRef(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    :cond_ac
    add-int/lit8 v2, v2, 0x1

    goto :goto_70

    .line 340
    :cond_af
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 341
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I

    move-result-object v5

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v3

    aget v3, v5, v3

    if-eq v3, v4, :cond_ce

    const/4 v4, 0x4

    if-eq v3, v4, :cond_ca

    goto/16 :goto_12

    :cond_ca
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_12

    :cond_ce
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_12
.end method

.method private checkConflictingNames(Ljava/util/List;)Z
    .registers 10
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

    .line 206
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 207
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 208
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 209
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_8f

    .line 217
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    const-string v4, ""

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRefs(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    .line 218
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_29
    :goto_29
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_7c

    .line 225
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_33
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3b

    const/4 p1, 0x1

    return p1

    :cond_3b
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 226
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v2

    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    const/4 v6, 0x0

    if-eq v2, v4, :cond_59

    .line 227
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_59

    .line 231
    invoke-static {v5, p1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->lockFailure(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/util/List;)V

    return v6

    .line 234
    :cond_59
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->getPrefixes(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_65
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_6c

    goto :goto_33

    :cond_6c
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 235
    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_65

    .line 240
    invoke-static {v5, p1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->lockFailure(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/util/List;)V

    return v6

    .line 218
    :cond_7c
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 219
    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_29

    .line 220
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 221
    invoke-static {v3, v1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->addPrefixesTo(Ljava/lang/String;Ljava/util/Collection;)V

    goto :goto_29

    .line 209
    :cond_8f
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 210
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-eq v5, v6, :cond_ad

    .line 211
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 212
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->addPrefixesTo(Ljava/lang/String;Ljava/util/Collection;)V

    goto/16 :goto_13

    .line 214
    :cond_ad
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13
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

    .line 269
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->isAllowNonFastForwards()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 272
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

    .line 273
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->updateType(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 274
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v3, v4, :cond_c

    .line 275
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-static {v2, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->reject(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/util/List;)V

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

    .line 250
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

    .line 252
    :try_start_12
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 253
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;
    :try_end_27
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_12 .. :try_end_27} :catch_28

    goto :goto_4

    .line 260
    :catch_28
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-static {v1, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->reject(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/util/List;)V

    const/4 p1, 0x0

    return p1
.end method

.method private static containsSymrefs(Ljava/util/List;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)Z"
        }
    .end annotation

    .line 196
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 197
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldSymref()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1e

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewSymref()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/transport/ReceiveCommand;)V
    .registers 2

    .line 191
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    return-void
.end method

.method private static lockFailure(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .line 494
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-static {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->reject(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/util/List;)V

    return-void
.end method

.method private lockLooseRefs(Ljava/util/List;)Ljava/util/Map;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/internal/storage/file/LockFile;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 300
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 302
    :try_start_5
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRetrySleepMs()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_83

    const/4 v5, 0x0

    if-nez v4, :cond_29

    .line 326
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->unlockAll(Ljava/util/Map;)V

    if-eqz v3, :cond_1e

    goto :goto_25

    .line 328
    :cond_1e
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lorg/eclipse/jgit/transport/ReceiveCommand;

    :goto_25
    invoke-static {v3, p1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->lockFailure(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/util/List;)V

    return-object v2

    .line 302
    :cond_29
    :try_start_29
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 305
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->unlockAll(Ljava/util/Map;)V

    .line 306
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    int-to-long v3, v3

    .line 307
    invoke-static {v3, v4}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->sleep(J)V

    .line 309
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_41
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_45
    .catchall {:try_start_29 .. :try_end_45} :catchall_83

    if-nez v4, :cond_4b

    .line 326
    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->unlockAll(Ljava/util/Map;)V

    return-object v0

    .line 309
    :cond_4b
    :try_start_4b
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 310
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v6

    .line 311
    new-instance v7, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    iget-object v8, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v8, v6}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    invoke-direct {v7, v8}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 312
    invoke-interface {v0, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_6e

    .line 316
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v6

    if-nez v6, :cond_41

    move-object v3, v4

    goto :goto_11

    .line 313
    :cond_6e
    new-instance p1, Ljava/io/IOException;

    .line 314
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->duplicateRef:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v6, v2, v5

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 313
    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_83
    .catchall {:try_start_4b .. :try_end_83} :catchall_83

    :catchall_83
    move-exception p1

    .line 326
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->unlockAll(Ljava/util/Map;)V

    .line 327
    throw p1
.end method

.method private static peeledRef(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/Ref;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 476
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 477
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    .line 478
    instance-of v2, v1, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v2, :cond_24

    .line 479
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    .line 480
    sget-object v3, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevObject;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    .line 479
    invoke-direct {v2, v3, p1, v0, p0}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object v2

    .line 482
    :cond_24
    new-instance p0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    .line 483
    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object p1

    .line 482
    invoke-direct {p0, v1, p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p0
.end method

.method private static reject(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            "Lorg/eclipse/jgit/transport/ReceiveCommand$Result;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .line 504
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    .line 505
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    :goto_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_11

    .line 512
    invoke-static {p3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->abort(Ljava/lang/Iterable;)V

    return-void

    .line 505
    :cond_11
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 506
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object p2

    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne p2, v0, :cond_7

    .line 509
    sget-object p2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_7
.end method

.method private static reject(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            "Lorg/eclipse/jgit/transport/ReceiveCommand$Result;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 499
    invoke-static {p0, p1, v0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->reject(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method private toResultString(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/lang/String;
    .registers 4

    .line 454
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I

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

    .line 465
    :cond_1c
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->isAllowNonFastForwards()Z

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

.method private static unlockAll(Ljava/util/Map;)V
    .registers 2
    .param p0    # Ljava/util/Map;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "*",
            "Lorg/eclipse/jgit/internal/storage/file/LockFile;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_e

    .line 488
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    :cond_e
    return-void
.end method

.method private writeReflog(Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .line 400
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    if-nez v0, :cond_11

    .line 402
    new-instance v0, Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 404
    :cond_11
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :catch_15
    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1c

    return-void

    :cond_1c
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 406
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eq v2, v3, :cond_2b

    goto :goto_15

    .line 409
    :cond_2b
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v3

    .line 411
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v2

    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v2, v4, :cond_45

    .line 413
    :try_start_37
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->levelsIn(Ljava/lang/String;)I

    move-result v2

    invoke-static {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Ljava/io/File;I)V
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_44} :catch_15

    goto :goto_15

    .line 420
    :cond_45
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->isRefLogDisabled(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result v2

    if-eqz v2, :cond_4c

    goto :goto_15

    .line 424
    :cond_4c
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->getRefLogMessage(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/lang/String;

    move-result-object v2

    .line 425
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->isRefLogIncludingResult(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result v4

    if-eqz v4, :cond_7c

    .line 426
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->toResultString(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7c

    .line 428
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_63

    goto :goto_7a

    .line 429
    :cond_63
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ": "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_7a
    move-object v7, v4

    goto :goto_7d

    :cond_7c
    move-object v7, v2

    .line 433
    :goto_7d
    :try_start_7d
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->isForceRefLog(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result v5

    invoke-direct {v2, v4, v5}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Z)V

    .line 434
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    move-object v6, v0

    invoke-virtual/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->log(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_7d .. :try_end_94} :catch_15

    goto :goto_15
.end method


# virtual methods
.method public execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V
    .registers 8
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->isAtomic()Z

    move-result v0

    if-nez v0, :cond_a

    .line 101
    invoke-super {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V

    return-void

    .line 105
    :cond_a
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->getCommands()Ljava/util/List;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->filter(Ljava/util/List;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Ljava/util/List;

    move-result-object v0

    .line 106
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1b

    return-void

    .line 109
    :cond_1b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_26

    .line 111
    invoke-super {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V

    return-void

    .line 114
    :cond_26
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->containsSymrefs(Ljava/util/List;)Z

    move-result p2

    const/4 v1, 0x0

    if-eqz p2, :cond_3f

    .line 116
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    sget-object p2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 117
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->atomicSymRefNotSupported:Ljava/lang/String;

    .line 116
    invoke-static {p1, p2, p3, v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->reject(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;Ljava/util/List;)V

    return-void

    .line 122
    :cond_3f
    sget-object p2, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->MAX_WAIT:Ljava/time/Duration;

    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->blockUntilTimestamps(Ljava/time/Duration;)Z

    move-result p2

    if-nez p2, :cond_48

    return-void

    :cond_48
    if-eqz p3, :cond_4d

    .line 126
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->setPushOptions(Ljava/util/List;)V

    .line 132
    :cond_4d
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->checkConflictingNames(Ljava/util/List;)Z

    move-result p2

    if-nez p2, :cond_54

    return-void

    .line 136
    :cond_54
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->checkObjectExistence(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/List;)Z

    move-result p2

    if-nez p2, :cond_5b

    return-void

    .line 140
    :cond_5b
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->checkNonFastForwards(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/List;)Z

    move-result p2

    if-nez p2, :cond_62

    return-void

    .line 147
    :cond_62
    :try_start_62
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    .line 148
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p3, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p3

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {p3, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    .line 147
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->pack(Ljava/util/List;)V
    :try_end_7e
    .catch Lorg/eclipse/jgit/errors/LockFailedException; {:try_start_62 .. :try_end_7e} :catch_132

    .line 155
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 p2, 0x0

    .line 158
    :try_start_86
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->isInClone()Z

    move-result p3

    if-nez p3, :cond_af

    .line 159
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->lockLooseRefs(Ljava/util/List;)Ljava/util/Map;

    move-result-object p2
    :try_end_92
    .catchall {:try_start_86 .. :try_end_92} :catchall_11d

    if-nez p2, :cond_a8

    .line 184
    :try_start_94
    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->unlockAll(Ljava/util/Map;)V
    :try_end_97
    .catchall {:try_start_94 .. :try_end_97} :catchall_9f

    .line 186
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_9f
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 187
    throw p1

    .line 163
    :cond_a8
    :try_start_a8
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->pack(Ljava/util/Map;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object p3

    goto :goto_b5

    .line 168
    :cond_af
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object p3

    .line 170
    :goto_b5
    invoke-static {p1, p3, v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->applyUpdates(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/util/RefList;Ljava/util/List;)Lorg/eclipse/jgit/util/RefList;

    move-result-object p1
    :try_end_b9
    .catchall {:try_start_a8 .. :try_end_b9} :catchall_11d

    if-nez p1, :cond_cf

    .line 184
    :try_start_bb
    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->unlockAll(Ljava/util/Map;)V
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_c6

    .line 186
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_c6
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 187
    throw p1

    .line 174
    :cond_cf
    :try_start_cf
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->lockPackedRefs()Lorg/eclipse/jgit/internal/storage/file/LockFile;

    move-result-object v3

    if-nez v3, :cond_f4

    .line 176
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->lockFailure(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/util/List;)V
    :try_end_e0
    .catchall {:try_start_cf .. :try_end_e0} :catchall_11d

    .line 184
    :try_start_e0
    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->unlockAll(Ljava/util/Map;)V
    :try_end_e3
    .catchall {:try_start_e0 .. :try_end_e3} :catchall_eb

    .line 186
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_eb
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 187
    throw p1

    .line 180
    :cond_f4
    :try_start_f4
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v1, v3, p1, p3, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->commitPackedRefs(Lorg/eclipse/jgit/internal/storage/file/LockFile;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
    :try_end_f9
    .catchall {:try_start_f4 .. :try_end_f9} :catchall_11d

    .line 184
    :try_start_f9
    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->unlockAll(Ljava/util/Map;)V
    :try_end_fc
    .catchall {:try_start_f9 .. :try_end_fc} :catchall_114

    .line 186
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 190
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    .line 191
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, p1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 192
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->writeReflog(Ljava/util/List;)V

    return-void

    :catchall_114
    move-exception p1

    .line 186
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 187
    throw p1

    :catchall_11d
    move-exception p1

    .line 184
    :try_start_11e
    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->unlockAll(Ljava/util/Map;)V
    :try_end_121
    .catchall {:try_start_11e .. :try_end_121} :catchall_129

    .line 186
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 188
    throw p1

    :catchall_129
    move-exception p1

    .line 186
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 187
    throw p1

    .line 150
    :catch_132
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->lockFailure(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/util/List;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackedBatchRefUpdate$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.file.PackedBatchRefUpdate$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate$$ExternalSyntheticLambda1;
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

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;->lambda$1(Lorg/eclipse/jgit/transport/ReceiveCommand;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackedBatchRefUpdate$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.storage.file.PackedBatchRefUpdate$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate$$ExternalSyntheticLambda2;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return-void
.end method
