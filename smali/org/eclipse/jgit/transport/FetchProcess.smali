###### Class org.eclipse.jgit.transport.FetchProcess (org.eclipse.jgit.transport.FetchProcess)
.class Lorg/eclipse/jgit/transport/FetchProcess;
.super Ljava/lang/Object;
.source "FetchProcess.java"


# instance fields
.field private final askFor:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private conn:Lorg/eclipse/jgit/transport/FetchConnection;

.field private final fetchHeadUpdates:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/eclipse/jgit/transport/FetchHeadRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final have:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private localRefs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private final localUpdates:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/eclipse/jgit/transport/TrackingRefUpdate;",
            ">;"
        }
    .end annotation
.end field

.field private final packLocks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/eclipse/jgit/internal/storage/file/PackLock;",
            ">;"
        }
    .end annotation
.end field

.field private final toFetch:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation
.end field

.field private final transport:Lorg/eclipse/jgit/transport/Transport;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/Transport;Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/Transport;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)V"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    .line 64
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->have:Ljava/util/HashSet;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->localUpdates:Ljava/util/ArrayList;

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->fetchHeadUpdates:Ljava/util/ArrayList;

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->packLocks:Ljava/util/ArrayList;

    .line 79
    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    .line 80
    iput-object p2, p0, Lorg/eclipse/jgit/transport/FetchProcess;->toFetch:Ljava/util/Collection;

    return-void
.end method

.method private addUpdateBatchCommands(Lorg/eclipse/jgit/transport/FetchResult;Lorg/eclipse/jgit/lib/BatchRefUpdate;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 255
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 256
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->localUpdates:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_12

    return-void

    :cond_12
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    .line 258
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->getLocalName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/ObjectId;

    if-nez v3, :cond_3a

    .line 260
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->getLocalName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/transport/FetchResult;->add(Lorg/eclipse/jgit/transport/TrackingRefUpdate;)V

    .line 262
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->asReceiveCommand()Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object v2

    invoke-virtual {p2, v2}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->addCommand(Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    goto :goto_b

    .line 263
    :cond_3a
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_45

    goto :goto_b

    .line 264
    :cond_45
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    .line 265
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->duplicateRef:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->getLocalName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 264
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private askForIsComplete()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 375
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/ObjectWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_59

    .line 376
    :try_start_a
    iget-object v2, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_46

    .line 378
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->localRefs()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_26
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_34

    .line 380
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->checkConnectivity()V
    :try_end_2f
    .catchall {:try_start_a .. :try_end_2f} :catchall_54

    .line 381
    :try_start_2f
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_59

    const/4 v0, 0x1

    return v0

    .line 378
    :cond_34
    :try_start_34
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/Ref;

    .line 379
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_26

    .line 376
    :cond_46
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/ObjectId;

    .line 377
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_53
    .catchall {:try_start_34 .. :try_end_53} :catchall_54

    goto :goto_14

    :catchall_54
    move-exception v0

    .line 381
    :try_start_55
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V

    throw v0
    :try_end_59
    .catchall {:try_start_55 .. :try_end_59} :catchall_59

    :catchall_59
    move-exception v1

    if-eqz v0, :cond_62

    if-eq v0, v1, :cond_63

    :try_start_5e
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_63

    :cond_62
    move-object v0, v1

    :cond_63
    :goto_63
    throw v0
    :try_end_64
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_5e .. :try_end_64} :catch_71
    .catch Ljava/io/IOException; {:try_start_5e .. :try_end_64} :catch_64

    :catch_64
    move-exception v0

    .line 386
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unableToCheckConnectivity:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_71
    const/4 v0, 0x0

    return v0
.end method

.method private closeConnection(Lorg/eclipse/jgit/transport/FetchResult;)V
    .registers 3

    .line 285
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    if-eqz v0, :cond_13

    .line 286
    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FetchConnection;->close()V

    .line 287
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FetchConnection;->getMessages()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/FetchResult;->addMessages(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 288
    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    :cond_13
    return-void
.end method

.method private createUpdate(Lorg/eclipse/jgit/transport/RefSpec;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/TrackingRefUpdate;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 506
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->localRefs()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    if-eqz v0, :cond_1b

    .line 507
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_1b

    .line 508
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    goto :goto_1f

    .line 509
    :cond_1b
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    :goto_1f
    move-object v5, v0

    .line 510
    new-instance v0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    .line 511
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isForceUpdate()Z

    move-result v2

    .line 512
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v3

    .line 513
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v4

    move-object v1, v0

    move-object v6, p2

    .line 510
    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;-><init>(ZLjava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method private deleteStaleTrackingRefs(Lorg/eclipse/jgit/transport/FetchResult;Lorg/eclipse/jgit/lib/BatchRefUpdate;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 532
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 533
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->localRefs()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_18

    return-void

    :cond_18
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 534
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v3

    if-eqz v3, :cond_25

    goto :goto_11

    .line 537
    :cond_25
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    .line 538
    iget-object v4, p0, Lorg/eclipse/jgit/transport/FetchProcess;->toFetch:Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2f
    :goto_2f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_36

    goto :goto_11

    :cond_36
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/transport/RefSpec;

    .line 539
    invoke-virtual {v5, v3}, Lorg/eclipse/jgit/transport/RefSpec;->matchDestination(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2f

    .line 540
    invoke-virtual {v5, v3}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromDestination(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v5

    .line 541
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Lorg/eclipse/jgit/transport/FetchResult;->getAdvertisedRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    if-nez v6, :cond_2f

    .line 542
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2f

    .line 543
    invoke-direct {p0, p1, p2, v5, v2}, Lorg/eclipse/jgit/transport/FetchProcess;->deleteTrackingRef(Lorg/eclipse/jgit/transport/FetchResult;Lorg/eclipse/jgit/lib/BatchRefUpdate;Lorg/eclipse/jgit/transport/RefSpec;Lorg/eclipse/jgit/lib/Ref;)V

    goto :goto_2f
.end method

.method private deleteTrackingRef(Lorg/eclipse/jgit/transport/FetchResult;Lorg/eclipse/jgit/lib/BatchRefUpdate;Lorg/eclipse/jgit/transport/RefSpec;Lorg/eclipse/jgit/lib/Ref;)V
    .registers 12

    .line 552
    invoke-interface {p4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 554
    :cond_7
    new-instance v0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    const/4 v2, 0x1

    .line 556
    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v3

    .line 557
    invoke-interface {p4}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v4

    .line 558
    invoke-interface {p4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 559
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    move-object v1, v0

    .line 554
    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;-><init>(ZLjava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 560
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/FetchResult;->add(Lorg/eclipse/jgit/transport/TrackingRefUpdate;)V

    .line 561
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->asReceiveCommand()Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->addCommand(Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    return-void
.end method

.method private executeImp(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/transport/FetchResult;Ljava/lang/String;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const-string v0, "HEAD"

    .line 128
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/Transport;->getTagOpt()Lorg/eclipse/jgit/transport/TagOpt;

    move-result-object v1

    .line 129
    sget-object v2, Lorg/eclipse/jgit/transport/TagOpt;->NO_TAGS:Lorg/eclipse/jgit/transport/TagOpt;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_f

    move-object v2, v3

    goto :goto_11

    :cond_f
    const-string v2, "refs/tags/"

    .line 134
    :goto_11
    :try_start_11
    iget-object v4, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v4, v4, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    if-eqz v4, :cond_20

    .line 135
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    goto :goto_21

    :cond_20
    move-object v4, v3

    :goto_21
    if-eqz v4, :cond_2f

    .line 136
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_2b} :catch_2e

    if-eqz v4, :cond_2e

    goto :goto_2f

    :catch_2e
    :cond_2e
    move-object v0, v3

    .line 142
    :cond_2f
    :goto_2f
    iget-object v4, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v5, p0, Lorg/eclipse/jgit/transport/FetchProcess;->toFetch:Ljava/util/Collection;

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v2, v7, v8

    const/4 v2, 0x1

    aput-object v0, v7, v2

    invoke-virtual {v4, v5, v7}, Lorg/eclipse/jgit/transport/Transport;->openFetch(Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    .line 144
    :try_start_42
    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FetchConnection;->getRefsMap()Ljava/util/Map;

    move-result-object v0

    .line 145
    invoke-direct {p0, v0, p3}, Lorg/eclipse/jgit/transport/FetchProcess;->isInitialBranchMissing(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_227

    .line 149
    iget-object p3, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/Transport;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object p3

    invoke-virtual {p2, p3, v0}, Lorg/eclipse/jgit/transport/FetchResult;->setAdvertisedRefs(Lorg/eclipse/jgit/transport/URIish;Ljava/util/Map;)V

    .line 150
    iget-object p3, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {p3}, Lorg/eclipse/jgit/transport/FetchConnection;->getPeerUserAgent()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lorg/eclipse/jgit/transport/FetchResult;->peerUserAgent:Ljava/lang/String;

    .line 151
    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    .line 152
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->toFetch:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_68
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1f7

    .line 163
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p3

    .line 164
    sget-object v0, Lorg/eclipse/jgit/transport/TagOpt;->AUTO_FOLLOW:Lorg/eclipse/jgit/transport/TagOpt;

    if-ne v1, v0, :cond_7b

    .line 165
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->expandAutoFollowTags()Ljava/util/Collection;

    move-result-object p3

    goto :goto_82

    .line 166
    :cond_7b
    sget-object v0, Lorg/eclipse/jgit/transport/TagOpt;->FETCH_TAGS:Lorg/eclipse/jgit/transport/TagOpt;

    if-ne v1, v0, :cond_82

    .line 167
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->expandFetchTags()V

    .line 170
    :cond_82
    :goto_82
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9d

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->askForIsComplete()Z

    move-result v0

    if-nez v0, :cond_9d

    .line 171
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/FetchProcess;->fetchObjects(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 172
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FetchConnection;->didFetchIncludeTags()Z

    move-result v0

    .line 177
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/FetchProcess;->closeConnection(Lorg/eclipse/jgit/transport/FetchResult;)V

    goto :goto_9e

    :cond_9d
    move v0, v8

    .line 182
    :goto_9e
    sget-object v4, Lorg/eclipse/jgit/transport/TagOpt;->AUTO_FOLLOW:Lorg/eclipse/jgit/transport/TagOpt;

    if-ne v1, v4, :cond_fb

    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_fb

    .line 186
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->have:Ljava/util/HashSet;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 187
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 188
    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_bc
    :goto_bc
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e1

    .line 196
    iget-object p3, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {p3}, Ljava/util/HashMap;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_fb

    if-eqz v0, :cond_d2

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->askForIsComplete()Z

    move-result p3

    if-nez p3, :cond_fb

    .line 197
    :cond_d2
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->reopenConnection()V

    .line 198
    iget-object p3, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {p3}, Ljava/util/HashMap;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_fb

    .line 199
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/FetchProcess;->fetchObjects(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    goto :goto_fb

    .line 188
    :cond_e1
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 189
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    if-nez v4, :cond_f1

    .line 191
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 192
    :cond_f1
    invoke-direct {p0, v4}, Lorg/eclipse/jgit/transport/FetchProcess;->localHasObject(Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result v4

    if-eqz v4, :cond_bc

    .line 193
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/FetchProcess;->wantTag(Lorg/eclipse/jgit/lib/Ref;)V
    :try_end_fa
    .catchall {:try_start_42 .. :try_end_fa} :catchall_23b

    goto :goto_bc

    .line 203
    :cond_fb
    :goto_fb
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/FetchProcess;->closeConnection(Lorg/eclipse/jgit/transport/FetchResult;)V

    .line 206
    iget-object p3, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object p3, p3, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object p3

    .line 207
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/RefDatabase;->newBatchUpdate()Lorg/eclipse/jgit/lib/BatchRefUpdate;

    move-result-object p3

    .line 208
    invoke-virtual {p3, v2}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->setAllowNonFastForwards(Z)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    move-result-object p3

    const-string v0, "fetch"

    .line 209
    invoke-virtual {p3, v0, v2}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->setRefLogMessage(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    move-result-object p3

    .line 210
    :try_start_114
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_11d
    .catchall {:try_start_114 .. :try_end_11d} :catchall_1cc

    .line 211
    :try_start_11d
    invoke-virtual {v0, v8}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 212
    instance-of v1, p1, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;

    if-eqz v1, :cond_12e

    .line 213
    move-object v1, p1

    check-cast v1, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;

    .line 214
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v9, 0xfa

    .line 213
    invoke-virtual {v1, v9, v10, v4}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->setDelayStart(JLjava/util/concurrent/TimeUnit;)V

    .line 216
    :cond_12e
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/Transport;->isRemoveDeletedRefs()Z

    move-result v1

    if-eqz v1, :cond_139

    .line 217
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/transport/FetchProcess;->deleteStaleTrackingRefs(Lorg/eclipse/jgit/transport/FetchResult;Lorg/eclipse/jgit/lib/BatchRefUpdate;)V

    .line 219
    :cond_139
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/transport/FetchProcess;->addUpdateBatchCommands(Lorg/eclipse/jgit/transport/FetchResult;Lorg/eclipse/jgit/lib/BatchRefUpdate;)V

    .line 220
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->getCommands()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_144
    :goto_144
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1a1

    .line 227
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/Transport;->isDryRun()Z

    move-result v1

    if-eqz v1, :cond_175

    .line 228
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->getCommands()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_15a
    :goto_15a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_161

    goto :goto_178

    :cond_161
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 229
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v4

    sget-object v5, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v4, v5, :cond_15a

    .line 230
    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_15a

    .line 233
    :cond_175
    invoke-virtual {p3, v0, p1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_178
    .catchall {:try_start_11d .. :try_end_178} :catchall_1c6

    .line 235
    :goto_178
    :try_start_178
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_17b
    .catchall {:try_start_178 .. :try_end_17b} :catchall_1cc

    .line 243
    iget-object p1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->fetchHeadUpdates:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1a0

    .line 245
    :try_start_183
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/FetchProcess;->updateFETCH_HEAD(Lorg/eclipse/jgit/transport/FetchResult;)V
    :try_end_186
    .catch Ljava/io/IOException; {:try_start_183 .. :try_end_186} :catch_187

    goto :goto_1a0

    :catch_187
    move-exception p1

    .line 247
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    .line 248
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->failureUpdatingFETCH_HEAD:Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v8

    .line 247
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_1a0
    :goto_1a0
    return-void

    .line 220
    :cond_1a1
    :try_start_1a1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 221
    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->updateType(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 222
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v5

    sget-object v7, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v5, v7, :cond_144

    .line 223
    instance-of v5, v4, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;

    if-eqz v5, :cond_144

    .line 224
    move-object v5, v4

    check-cast v5, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;

    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->canForceUpdate()Z

    move-result v5

    if-nez v5, :cond_144

    .line 225
    sget-object v5, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V
    :try_end_1c4
    .catchall {:try_start_1a1 .. :try_end_1c4} :catchall_1c6

    goto/16 :goto_144

    :catchall_1c6
    move-exception p1

    move-object v3, p1

    .line 235
    :try_start_1c8
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v3
    :try_end_1cc
    .catchall {:try_start_1c8 .. :try_end_1cc} :catchall_1cc

    :catchall_1cc
    move-exception p1

    if-eqz v3, :cond_1d5

    if-eq v3, p1, :cond_1d4

    :try_start_1d1
    invoke-virtual {v3, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d4
    move-object p1, v3

    :cond_1d5
    throw p1
    :try_end_1d6
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_1d1 .. :try_end_1d6} :catch_1f5
    .catch Ljava/io/IOException; {:try_start_1d1 .. :try_end_1d6} :catch_1d6

    :catch_1d6
    move-exception p1

    .line 238
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    .line 239
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->failureUpdatingTrackingRef:Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/Object;

    .line 240
    invoke-static {p3}, Lorg/eclipse/jgit/transport/FetchProcess;->getFirstFailedRefName(Lorg/eclipse/jgit/lib/BatchRefUpdate;)Ljava/lang/String;

    move-result-object p3

    aput-object p3, v1, v8

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p3

    aput-object p3, v1, v2

    .line 238
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_1f5
    move-exception p1

    .line 236
    throw p1

    .line 152
    :cond_1f7
    :try_start_1f7
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/transport/RefSpec;

    .line 153
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_213

    .line 157
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard()Z

    move-result v5

    if-eqz v5, :cond_20e

    .line 158
    invoke-direct {p0, v4, p3}, Lorg/eclipse/jgit/transport/FetchProcess;->expandWildcard(Lorg/eclipse/jgit/transport/RefSpec;Ljava/util/Set;)V

    goto/16 :goto_68

    .line 160
    :cond_20e
    invoke-direct {p0, v4, p3}, Lorg/eclipse/jgit/transport/FetchProcess;->expandSingle(Lorg/eclipse/jgit/transport/RefSpec;Ljava/util/Set;)V

    goto/16 :goto_68

    .line 154
    :cond_213
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    .line 155
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->sourceRefNotSpecifiedForRefspec:Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object v4, v0, v8

    .line 154
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p3}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 146
    :cond_227
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    .line 147
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->remoteBranchNotFound:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p3, v1, v8

    .line 146
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p3}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_23b
    .catchall {:try_start_1f7 .. :try_end_23b} :catchall_23b

    :catchall_23b
    move-exception p1

    .line 203
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/FetchProcess;->closeConnection(Lorg/eclipse/jgit/transport/FetchResult;)V

    .line 204
    throw p1
.end method

.method private expandAutoFollowTags()Ljava/util/Collection;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 428
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 429
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->localRefs()Ljava/util/Map;

    move-result-object v1

    .line 430
    iget-object v2, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {v2}, Lorg/eclipse/jgit/transport/FetchConnection;->getRefs()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1a

    return-object v0

    :cond_1a
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/Ref;

    .line 431
    invoke-static {v3}, Lorg/eclipse/jgit/transport/FetchProcess;->isTag(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v4

    if-nez v4, :cond_27

    goto :goto_13

    .line 434
    :cond_27
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/Ref;

    if-eqz v4, :cond_34

    goto :goto_13

    .line 440
    :cond_34
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    if-nez v4, :cond_3e

    .line 442
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 444
    :cond_3e
    iget-object v5, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_51

    invoke-direct {p0, v4}, Lorg/eclipse/jgit/transport/FetchProcess;->localHasObject(Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result v4

    if-eqz v4, :cond_4d

    goto :goto_51

    .line 447
    :cond_4d
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 445
    :cond_51
    :goto_51
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/transport/FetchProcess;->wantTag(Lorg/eclipse/jgit/lib/Ref;)V

    goto :goto_13
.end method

.method private expandFetchTags()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 453
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->localRefs()Ljava/util/Map;

    move-result-object v0

    .line 454
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {v1}, Lorg/eclipse/jgit/transport/FetchConnection;->getRefs()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_15

    return-void

    :cond_15
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 455
    invoke-static {v2}, Lorg/eclipse/jgit/transport/FetchProcess;->isTag(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v3

    if-nez v3, :cond_22

    goto :goto_e

    .line 458
    :cond_22
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    if-nez v3, :cond_29

    goto :goto_e

    .line 462
    :cond_29
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/Ref;

    if-eqz v4, :cond_3f

    .line 463
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 464
    :cond_3f
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/FetchProcess;->wantTag(Lorg/eclipse/jgit/lib/Ref;)V

    goto :goto_e
.end method

.method private expandSingle(Lorg/eclipse/jgit/transport/RefSpec;Ljava/util/Set;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 400
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v0

    .line 401
    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 402
    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/FetchProcess;->want(Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void

    .line 406
    :cond_12
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {v1, v0}, Lorg/eclipse/jgit/transport/FetchConnection;->getRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 410
    invoke-interface {p2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_23

    .line 411
    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/transport/FetchProcess;->want(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/transport/RefSpec;)V

    :cond_23
    return-void

    .line 408
    :cond_24
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->remoteDoesNotHaveSpec:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {p2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private expandWildcard(Lorg/eclipse/jgit/transport/RefSpec;Ljava/util/Set;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 392
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FetchConnection;->getRefs()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_11

    return-void

    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 393
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/RefSpec;->matchSource(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {p2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 394
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromSource(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/transport/FetchProcess;->want(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/transport/RefSpec;)V

    goto :goto_a
.end method

.method private fetchObjects(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 273
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "jgit fetch "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/transport/FetchConnection;->setPackLockMessage(Ljava/lang/String;)V

    .line 274
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/transport/FetchProcess;->have:Ljava/util/HashSet;

    invoke-interface {v0, p1, v1, v2}, Lorg/eclipse/jgit/transport/FetchConnection;->fetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/util/Set;)V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_5a

    .line 276
    iget-object p1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->packLocks:Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FetchConnection;->getPackLocks()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 278
    iget-object p1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->isCheckFetchedObjects()Z

    move-result p1

    if-eqz p1, :cond_59

    .line 279
    iget-object p1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {p1}, Lorg/eclipse/jgit/transport/FetchConnection;->didFetchTestConnectivity()Z

    move-result p1

    if-nez p1, :cond_59

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->askForIsComplete()Z

    move-result p1

    if-eqz p1, :cond_47

    goto :goto_59

    .line 280
    :cond_47
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/Transport;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object v0

    .line 281
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->peerDidNotSupplyACompleteObjectGraph:Ljava/lang/String;

    .line 280
    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    :cond_59
    :goto_59
    return-void

    :catchall_5a
    move-exception p1

    .line 276
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->packLocks:Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {v1}, Lorg/eclipse/jgit/transport/FetchConnection;->getPackLocks()Ljava/util/Collection;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 277
    throw p1
.end method

.method private static getFirstFailedRefName(Lorg/eclipse/jgit/lib/BatchRefUpdate;)Ljava/lang/String;
    .registers 4

    .line 573
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->getCommands()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_11

    const-string p0, ""

    return-object p0

    :cond_11
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 574
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eq v1, v2, :cond_8

    .line 575
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private isInitialBranchMissing(Ljava/util/Map;Ljava/lang/String;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 114
    invoke-static {p2}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_41

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_41

    .line 117
    :cond_e
    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "refs/heads/"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "refs/tags/"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3f

    goto :goto_41

    :cond_3f
    const/4 p1, 0x1

    return p1

    :cond_41
    :goto_41
    return v1
.end method

.method private static isTag(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "refs/tags/"

    .line 569
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isTag(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 1

    .line 565
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/transport/FetchProcess;->isTag(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private localHasObject(Lorg/eclipse/jgit/lib/ObjectId;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 417
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectDatabase;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c} :catch_d

    return p1

    :catch_d
    move-exception p1

    .line 419
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    .line 421
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->readingObjectsFromLocalRepositoryFailed:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 422
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 420
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 419
    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private localRefs()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 519
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->localRefs:Ljava/util/Map;

    if-nez v0, :cond_22

    .line 521
    :try_start_4
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    const-string v1, ""

    .line 522
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 521
    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->localRefs:Ljava/util/Map;
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_14} :catch_15

    goto :goto_22

    :catch_15
    move-exception v0

    .line 524
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotListRefs:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 527
    :cond_22
    :goto_22
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->localRefs:Ljava/util/Map;

    return-object v0
.end method

.method private removeFetchHeadRecord(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 4

    .line 344
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->fetchHeadUpdates:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 345
    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    .line 346
    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/FetchHeadRecord;

    .line 347
    iget-object v1, v1, Lorg/eclipse/jgit/transport/FetchHeadRecord;->newValue:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 348
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_6
.end method

.method private removeTrackingRefUpdate(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 4

    .line 335
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->localUpdates:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 336
    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    .line 337
    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    .line 338
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 339
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_6
.end method

.method private reopenConnection()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 294
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    if-eqz v0, :cond_5

    return-void

    .line 298
    :cond_5
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 299
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_98

    .line 306
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    .line 307
    invoke-interface {v0, v3}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 306
    invoke-virtual {v1, v2, v0}, Lorg/eclipse/jgit/transport/Transport;->openFetch(Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    .line 317
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 318
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->conn:Lorg/eclipse/jgit/transport/FetchConnection;

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FetchConnection;->getRefs()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_8a

    .line 321
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 322
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 323
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_5f

    return-void

    :cond_5f
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 324
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/Ref;

    if-eqz v3, :cond_7b

    .line 326
    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_58

    .line 328
    :cond_7b
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-direct {p0, v3}, Lorg/eclipse/jgit/transport/FetchProcess;->removeFetchHeadRecord(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 329
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/FetchProcess;->removeTrackingRefUpdate(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_58

    .line 318
    :cond_8a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    .line 319
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3e

    .line 299
    :cond_98
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 300
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    .line 301
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 302
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "refs/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 303
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "refs/heads/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 304
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "refs/tags/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_14
.end method

.method private updateFETCH_HEAD(Lorg/eclipse/jgit/transport/FetchResult;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 353
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    .line 356
    :cond_b
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    new-instance v2, Ljava/io/File;

    const-string v3, "FETCH_HEAD"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 358
    :try_start_17
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v0
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_5d

    if-eqz v0, :cond_59

    const/4 v0, 0x0

    .line 359
    :try_start_1e
    new-instance v2, Ljava/io/OutputStreamWriter;

    .line 360
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 359
    invoke-direct {v2, v3, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_29
    .catchall {:try_start_1e .. :try_end_29} :catchall_4f

    .line 361
    :try_start_29
    iget-object v3, p0, Lorg/eclipse/jgit/transport/FetchProcess;->fetchHeadUpdates:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_33
    .catchall {:try_start_29 .. :try_end_33} :catchall_49

    if-nez v4, :cond_3c

    .line 365
    :try_start_35
    invoke-virtual {v2}, Ljava/io/Writer;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_4f

    .line 366
    :try_start_38
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_5d

    goto :goto_59

    .line 361
    :cond_3c
    :try_start_3c
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/transport/FetchHeadRecord;

    .line 362
    invoke-virtual {v4, v2}, Lorg/eclipse/jgit/transport/FetchHeadRecord;->write(Ljava/io/Writer;)V

    .line 363
    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/transport/FetchResult;->add(Lorg/eclipse/jgit/transport/FetchHeadRecord;)V
    :try_end_48
    .catchall {:try_start_3c .. :try_end_48} :catchall_49

    goto :goto_2f

    :catchall_49
    move-exception p1

    move-object v0, p1

    .line 365
    :try_start_4b
    invoke-virtual {v2}, Ljava/io/Writer;->close()V

    throw v0
    :try_end_4f
    .catchall {:try_start_4b .. :try_end_4f} :catchall_4f

    :catchall_4f
    move-exception p1

    if-eqz v0, :cond_58

    if-eq v0, p1, :cond_57

    :try_start_54
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_57
    move-object p1, v0

    :cond_58
    throw p1
    :try_end_59
    .catchall {:try_start_54 .. :try_end_59} :catchall_5d

    .line 369
    :cond_59
    :goto_59
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return-void

    :catchall_5d
    move-exception p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 370
    throw p1
.end method

.method private want(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 6

    .line 500
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    .line 501
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3, p1}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 500
    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private want(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/transport/RefSpec;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 476
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4b

    .line 482
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_22

    .line 483
    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/transport/FetchProcess;->createUpdate(Lorg/eclipse/jgit/transport/RefSpec;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    move-result-object v3

    .line 484
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->getOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-eqz v4, :cond_1d

    return-void

    .line 486
    :cond_1d
    iget-object v4, p0, Lorg/eclipse/jgit/transport/FetchProcess;->localUpdates:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 489
    :cond_22
    iget-object v3, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v3, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 491
    new-instance v3, Lorg/eclipse/jgit/transport/FetchHeadRecord;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/FetchHeadRecord;-><init>()V

    .line 492
    iput-object v0, v3, Lorg/eclipse/jgit/transport/FetchHeadRecord;->newValue:Lorg/eclipse/jgit/lib/ObjectId;

    .line 493
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_35

    move v1, v2

    :cond_35
    iput-boolean v1, v3, Lorg/eclipse/jgit/transport/FetchHeadRecord;->notForMerge:Z

    .line 494
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Lorg/eclipse/jgit/transport/FetchHeadRecord;->sourceName:Ljava/lang/String;

    .line 495
    iget-object p1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object p1

    iput-object p1, v3, Lorg/eclipse/jgit/transport/FetchHeadRecord;->sourceURI:Lorg/eclipse/jgit/transport/URIish;

    .line 496
    iget-object p1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->fetchHeadUpdates:Ljava/util/ArrayList;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 478
    :cond_4b
    new-instance p2, Ljava/lang/NullPointerException;

    .line 479
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportProvidedRefWithNoObjectId:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 480
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v1

    .line 478
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private wantTag(Lorg/eclipse/jgit/lib/Ref;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 470
    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/RefSpec;-><init>()V

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/RefSpec;->setSource(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v0

    .line 471
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/RefSpec;->setDestination(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/RefSpec;->setForceUpdate(Z)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v0

    .line 470
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/FetchProcess;->want(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/transport/RefSpec;)V

    return-void
.end method


# virtual methods
.method execute(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/transport/FetchResult;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->askFor:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 87
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->localUpdates:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->fetchHeadUpdates:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 89
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->packLocks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 90
    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchProcess;->localRefs:Ljava/util/Map;

    .line 94
    :try_start_17
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/FetchProcess;->executeImp(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/transport/FetchResult;Ljava/lang/String;)V
    :try_end_1a
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_17 .. :try_end_1a} :catch_40
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_17 .. :try_end_1a} :catch_3e
    .catchall {:try_start_17 .. :try_end_1a} :catchall_3c

    .line 100
    :try_start_1a
    iget-object p1, p0, Lorg/eclipse/jgit/transport/FetchProcess;->packLocks:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_20
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_27

    return-void

    :cond_27
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/internal/storage/file/PackLock;

    .line 101
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/PackLock;->unlock()V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_30} :catch_31

    goto :goto_20

    :catch_31
    move-exception p1

    .line 107
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catchall_3c
    move-exception p1

    goto :goto_43

    :catch_3e
    move-exception p1

    goto :goto_41

    :catch_40
    move-exception p1

    :goto_41
    move-object v0, p1

    .line 97
    :try_start_42
    throw v0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_3c

    .line 100
    :goto_43
    :try_start_43
    iget-object p2, p0, Lorg/eclipse/jgit/transport/FetchProcess;->packLocks:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_49
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_59

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/eclipse/jgit/internal/storage/file/PackLock;

    .line 101
    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/file/PackLock;->unlock()V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_58} :catch_5a

    goto :goto_49

    .line 109
    :cond_59
    throw p1

    :catch_5a
    move-exception p1

    if-eqz v0, :cond_60

    .line 105
    invoke-virtual {p1, v0}, Ljava/io/IOException;->addSuppressed(Ljava/lang/Throwable;)V

    .line 107
    :cond_60
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method
