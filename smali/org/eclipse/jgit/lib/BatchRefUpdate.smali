###### Class org.eclipse.jgit.lib.BatchRefUpdate (org.eclipse.jgit.lib.BatchRefUpdate)
.class public Lorg/eclipse/jgit/lib/BatchRefUpdate;
.super Ljava/lang/Object;
.source "BatchRefUpdate.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

.field protected static final MAX_WAIT:Ljava/time/Duration;


# instance fields
.field private allowNonFastForwards:Z

.field private atomic:Z

.field private final commands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation
.end field

.field private forceRefLog:Z

.field private pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

.field private pushOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private refLogIdent:Lorg/eclipse/jgit/lib/PersonIdent;

.field private refLogIncludeResult:Z

.field private refLogMessage:Ljava/lang/String;

.field private final refdb:Lorg/eclipse/jgit/lib/RefDatabase;

.field private timestamps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/util/time/ProposedTimestamp;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I
    .registers 3

    .line 42
    sget-object v0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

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
    sput-object v0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    const-wide/16 v0, 0x5

    .line 54
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->MAX_WAIT:Ljava/time/Duration;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/RefDatabase;)V
    .registers 3

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refdb:Lorg/eclipse/jgit/lib/RefDatabase;

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    .line 100
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefDatabase;->performsAtomicTransactions()Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->atomic:Z

    return-void
.end method

.method protected static addPrefixesTo(Ljava/lang/String;Ljava/util/Collection;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/16 v0, 0x2f

    .line 611
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    :goto_6
    if-gtz v1, :cond_9

    return-void

    :cond_9
    const/4 v2, 0x0

    .line 613
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    .line 614
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    goto :goto_6
.end method

.method protected static getPrefixes(Ljava/lang/String;)Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 595
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 596
    invoke-static {p0, v0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->addPrefixesTo(Ljava/lang/String;Ljava/util/Collection;)V

    return-object v0
.end method

.method private static isMissing(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 529
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return v1

    .line 533
    :cond_c
    :try_start_c
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;
    :try_end_f
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_c .. :try_end_f} :catch_10

    return v1

    :catch_10
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public addCommand(Ljava/util/Collection;)Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)",
            "Lorg/eclipse/jgit/lib/BatchRefUpdate;"
        }
    .end annotation

    .line 359
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public addCommand(Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 3

    .line 336
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public varargs addCommand([Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 2

    .line 348
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->addCommand(Ljava/util/Collection;)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    move-result-object p1

    return-object p1
.end method

.method public addProposedTimestamp(Lorg/eclipse/jgit/util/time/ProposedTimestamp;)Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 4

    .line 410
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->timestamps:Ljava/util/List;

    if-nez v0, :cond_c

    .line 411
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->timestamps:Ljava/util/List;

    .line 413
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->timestamps:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method protected blockUntilTimestamps(Ljava/time/Duration;)Z
    .registers 6

    .line 550
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->timestamps:Ljava/util/List;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    .line 554
    :cond_6
    :try_start_6
    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/time/ProposedTimestamp;->blockUntil(Ljava/lang/Iterable;Ljava/time/Duration;)V
    :try_end_9
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_6 .. :try_end_9} :catch_a
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_9} :catch_a

    return v1

    .line 557
    :catch_a
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->timeIsUncertain:Ljava/lang/String;

    .line 558
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1e

    const/4 p1, 0x0

    return p1

    :cond_1e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 559
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v2, v3, :cond_16

    .line 560
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v2, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto :goto_16
.end method

.method public disableRefLog()Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 2

    const/4 v0, 0x0

    .line 221
    iput-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogMessage:Ljava/lang/String;

    const/4 v0, 0x0

    .line 222
    iput-boolean v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogIncludeResult:Z

    return-object p0
.end method

.method public execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 582
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V

    return-void
.end method

.method public execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/List;)V
    .registers 14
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

    .line 443
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->atomic:Z

    if-eqz v0, :cond_33

    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refdb:Lorg/eclipse/jgit/lib/RefDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->performsAtomicTransactions()Z

    move-result v0

    if-nez v0, :cond_33

    .line 444
    iget-object p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_19

    return-void

    :cond_19
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 445
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object p2

    sget-object p3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne p2, p3, :cond_12

    .line 446
    sget-object p2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 447
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->atomicRefUpdatesNotSupported:Ljava/lang/String;

    .line 446
    invoke-virtual {p1, p2, p3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto :goto_12

    .line 452
    :cond_33
    sget-object v0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->MAX_WAIT:Ljava/time/Duration;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->blockUntilTimestamps(Ljava/time/Duration;)Z

    move-result v0

    if-nez v0, :cond_3c

    return-void

    :cond_3c
    if-eqz p3, :cond_41

    .line 457
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->setPushOptions(Ljava/util/List;)V

    .line 460
    :cond_41
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->updatingReferences:Ljava/lang/String;

    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p2, p3, v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 461
    new-instance p3, Ljava/util/ArrayList;

    .line 462
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 461
    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 465
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_61
    :goto_61
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v1, :cond_e1

    .line 495
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_dd

    .line 497
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_76
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_7d

    goto :goto_dd

    :cond_7d
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 499
    :try_start_83
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v1

    sget-object v7, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v1, v7, :cond_ba

    .line 500
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->updateType(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 501
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->newUpdate(Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v1

    .line 502
    invoke-static {}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I

    move-result-object v7

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v8

    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v8

    aget v7, v7, v8

    if-eq v7, v6, :cond_b3

    if-eq v7, v4, :cond_a7

    if-eq v7, v3, :cond_a7

    goto :goto_ba

    .line 508
    :cond_a7
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->newUpdate(Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v1

    .line 509
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    goto :goto_ba

    .line 512
    :cond_b3
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V
    :try_end_ba
    .catch Ljava/io/IOException; {:try_start_83 .. :try_end_ba} :catch_c0
    .catchall {:try_start_83 .. :try_end_ba} :catchall_be

    .line 520
    :cond_ba
    :goto_ba
    invoke-interface {p2, v6}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_76

    :catchall_be
    move-exception p1

    goto :goto_d9

    :catch_c0
    move-exception v1

    .line 517
    :try_start_c1
    sget-object v7, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 518
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v8

    iget-object v8, v8, Lorg/eclipse/jgit/internal/JGitText;->lockError:Ljava/lang/String;

    new-array v9, v6, [Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v9, v5

    .line 517
    invoke-static {v8, v9}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v7, v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V
    :try_end_d8
    .catchall {:try_start_c1 .. :try_end_d8} :catchall_be

    goto :goto_ba

    .line 520
    :goto_d9
    invoke-interface {p2, v6}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 521
    throw p1

    .line 524
    :cond_dd
    :goto_dd
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    .line 465
    :cond_e1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 467
    :try_start_e7
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v7

    sget-object v8, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v7, v8, :cond_61

    .line 468
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    invoke-static {p1, v7}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->isMissing(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result v7

    if-nez v7, :cond_139

    .line 469
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    invoke-static {p1, v7}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->isMissing(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result v7

    if-eqz v7, :cond_104

    goto :goto_139

    .line 473
    :cond_104
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->updateType(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 474
    invoke-static {}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I

    move-result-object v7

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v8

    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v8

    aget v7, v7, v8

    if-eq v7, v6, :cond_134

    if-eq v7, v4, :cond_12f

    if-eq v7, v3, :cond_12f

    if-eq v7, v2, :cond_11f

    goto/16 :goto_61

    .line 483
    :cond_11f
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->newUpdate(Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v2

    .line 484
    invoke-interface {p2, v6}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 485
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->delete(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    goto/16 :goto_61

    .line 480
    :cond_12f
    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_61

    .line 476
    :cond_134
    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_61

    .line 470
    :cond_139
    :goto_139
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V
    :try_end_13e
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_13e} :catch_140

    goto/16 :goto_61

    :catch_140
    move-exception v2

    .line 490
    sget-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 491
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->lockError:Ljava/lang/String;

    new-array v6, v6, [Ljava/lang/Object;

    .line 492
    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v6, v5

    .line 491
    invoke-static {v4, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 489
    invoke-virtual {v1, v3, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto/16 :goto_61
.end method

.method public getCommands()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation

    .line 325
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getProposedTimestamps()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/util/time/ProposedTimestamp;",
            ">;"
        }
    .end annotation

    .line 395
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->timestamps:Ljava/util/List;

    if-eqz v0, :cond_9

    .line 396
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 398
    :cond_9
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected getPushCertificate()Lorg/eclipse/jgit/transport/PushCertificate;
    .registers 2

    .line 316
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

    return-object v0
.end method

.method public getPushOptions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 372
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->pushOptions:Ljava/util/List;

    return-object v0
.end method

.method public getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 132
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogIdent:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object v0
.end method

.method public getRefLogMessage()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 161
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogMessage:Ljava/lang/String;

    return-object v0
.end method

.method protected getRefLogMessage(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/lang/String;
    .registers 3

    .line 679
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->hasCustomRefLog()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefLogMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_f

    :cond_b
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object p1

    :goto_f
    return-object p1
.end method

.method public isAllowNonFastForwards()Z
    .registers 2

    .line 111
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->allowNonFastForwards:Z

    return v0
.end method

.method public isAtomic()Z
    .registers 2

    .line 289
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->atomic:Z

    return v0
.end method

.method protected isForceRefLog()Z
    .registers 2

    .line 254
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->forceRefLog:Z

    return v0
.end method

.method protected isForceRefLog(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z
    .registers 2

    .line 707
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->isForceRefLog()Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 708
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_f

    .line 709
    :cond_b
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->isForceRefLog()Z

    move-result p1

    :goto_f
    return p1
.end method

.method public isRefLogDisabled()Z
    .registers 2

    .line 244
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogMessage:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method protected isRefLogDisabled(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z
    .registers 3

    .line 666
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->hasCustomRefLog()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->isRefLogDisabled()Z

    move-result p1

    goto :goto_f

    :cond_b
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->isRefLogDisabled()Z

    move-result p1

    :goto_f
    return p1
.end method

.method public isRefLogIncludingResult()Z
    .registers 2

    .line 175
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogIncludeResult:Z

    return v0
.end method

.method protected isRefLogIncludingResult(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z
    .registers 3

    .line 693
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->hasCustomRefLog()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 694
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->isRefLogIncludingResult()Z

    move-result p1

    goto :goto_f

    :cond_b
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->isRefLogIncludingResult()Z

    move-result p1

    :goto_f
    return p1
.end method

.method protected newUpdate(Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/RefUpdate;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 629
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refdb:Lorg/eclipse/jgit/lib/RefDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/lib/RefDatabase;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v0

    .line 630
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->isRefLogDisabled(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 631
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->disableRefLog()V

    goto :goto_2c

    .line 633
    :cond_15
    iget-object v1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogIdent:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 634
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->getRefLogMessage(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->isRefLogIncludingResult(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 635
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->isForceRefLog(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceRefLog(Z)V

    .line 637
    :goto_2c
    iget-object v1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setPushCertificate(Lorg/eclipse/jgit/transport/PushCertificate;)V

    .line 638
    invoke-static {}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I

    move-result-object v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x4

    if-eq v1, v2, :cond_58

    .line 649
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->isAllowNonFastForwards()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    .line 650
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 651
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0

    .line 640
    :cond_58
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-nez v1, :cond_6d

    .line 641
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    :cond_6d
    const/4 p1, 0x1

    .line 642
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    return-object v0
.end method

.method public setAllowNonFastForwards(Z)Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 2

    .line 122
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->allowNonFastForwards:Z

    return-object p0
.end method

.method public setAtomic(Z)Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 2

    .line 278
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->atomic:Z

    return-object p0
.end method

.method public setForceRefLog(Z)Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 2

    .line 234
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->forceRefLog:Z

    return-object p0
.end method

.method public setPushCertificate(Lorg/eclipse/jgit/transport/PushCertificate;)V
    .registers 2

    .line 303
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

    return-void
.end method

.method protected setPushOptions(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 385
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->pushOptions:Ljava/util/List;

    return-void
.end method

.method public setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 2

    .line 149
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogIdent:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object p0
.end method

.method public setRefLogMessage(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 3

    if-nez p1, :cond_8

    if-nez p2, :cond_8

    .line 202
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->disableRefLog()Lorg/eclipse/jgit/lib/BatchRefUpdate;

    goto :goto_18

    :cond_8
    if-nez p1, :cond_14

    if-eqz p2, :cond_14

    const-string p1, ""

    .line 204
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogMessage:Ljava/lang/String;

    const/4 p1, 0x1

    .line 205
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogIncludeResult:Z

    goto :goto_18

    .line 207
    :cond_14
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogMessage:Ljava/lang/String;

    .line 208
    iput-boolean p2, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->refLogIncludeResult:Z

    :goto_18
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 715
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 716
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x5b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 717
    iget-object v1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/16 v2, 0x5d

    if-eqz v1, :cond_29

    .line 718
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_29
    const/16 v1, 0xa

    .line 720
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 721
    iget-object v1, p0, Lorg/eclipse/jgit/lib/BatchRefUpdate;->commands:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_34
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_43

    .line 730
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 721
    :cond_43
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/ReceiveCommand;

    const-string v4, "  "

    .line 722
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 723
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "  ("

    .line 724
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 725
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_71

    const-string v4, ": "

    .line 726
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_71
    const-string v3, ")\n"

    .line 728
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_34
.end method
