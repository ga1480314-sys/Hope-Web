###### Class org.eclipse.jgit.transport.WalkFetchConnection (org.eclipse.jgit.transport.WalkFetchConnection)
.class Lorg/eclipse/jgit/transport/WalkFetchConnection;
.super Lorg/eclipse/jgit/transport/BaseFetchConnection;
.source "WalkFetchConnection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;
    }
.end annotation


# instance fields
.field private final COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final IN_WORK_QUEUE:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final LOCALLY_SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final fetchErrors:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;>;"
        }
    .end annotation
.end field

.field private final idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

.field final inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

.field private lastRemoteIdx:I

.field final local:Lorg/eclipse/jgit/lib/Repository;

.field private final localCommitQueue:Lorg/eclipse/jgit/revwalk/DateRevQueue;

.field lockMessage:Ljava/lang/String;

.field private final noAlternatesYet:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;",
            ">;"
        }
    .end annotation
.end field

.field private final noPacksYet:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;",
            ">;"
        }
    .end annotation
.end field

.field final objCheck:Lorg/eclipse/jgit/lib/ObjectChecker;

.field final packLocks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/file/PackLock;",
            ">;"
        }
    .end annotation
.end field

.field private final packsConsidered:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private final remotes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;",
            ">;"
        }
    .end annotation
.end field

.field private final revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

.field private final treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

.field private final unfetchedPacks:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;",
            ">;"
        }
    .end annotation
.end field

.field private workQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/WalkTransport;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;)V
    .registers 4

    .line 157
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BaseFetchConnection;-><init>()V

    .line 136
    new-instance v0, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    .line 158
    check-cast p1, Lorg/eclipse/jgit/transport/Transport;

    .line 159
    iget-object v0, p1, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    .line 160
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->getObjectChecker()Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->objCheck:Lorg/eclipse/jgit/lib/ObjectChecker;

    .line 161
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    .line 162
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->remotes:Ljava/util/List;

    .line 165
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->unfetchedPacks:Ljava/util/LinkedList;

    .line 168
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->packsConsidered:Ljava/util/Set;

    .line 170
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->noPacksYet:Ljava/util/LinkedList;

    .line 171
    invoke-virtual {v0, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 173
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->noAlternatesYet:Ljava/util/LinkedList;

    .line 174
    invoke-virtual {v0, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 176
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->fetchErrors:Ljava/util/HashMap;

    .line 177
    new-instance p2, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->packLocks:Ljava/util/List;

    .line 179
    new-instance p2, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object p2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    const/4 v0, 0x0

    .line 180
    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 181
    new-instance v0, Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const-string p1, "COMPLETE"

    .line 182
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string p1, "IN_WORK_QUEUE"

    .line 183
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->IN_WORK_QUEUE:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string p1, "LOCALLY_SEEN"

    .line 184
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->LOCALLY_SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 186
    new-instance p1, Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-direct {p1}, Lorg/eclipse/jgit/revwalk/DateRevQueue;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->localCommitQueue:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    .line 187
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->workQueue:Ljava/util/LinkedList;

    return-void
.end method

.method private alreadyHave(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 467
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_7

    return p1

    :catch_7
    move-exception v0

    .line 469
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    .line 470
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotReadObject:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    .line 469
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private downloadLooseObject(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 582
    :try_start_2
    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->open(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->toArray()[B

    move-result-object p2

    .line 583
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->verifyAndInsertLooseObject(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V
    :try_end_d
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_d} :catch_27
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_d} :catch_e

    return v0

    :catch_e
    move-exception p2

    .line 592
    new-instance p3, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotDownload:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    :catch_27
    move-exception p2

    .line 589
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->recordError(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/Throwable;)V

    return v1
.end method

.method private downloadObject(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 377
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->alreadyHave(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 385
    :cond_7
    :goto_7
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->downloadPackedObject(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_e

    return-void

    .line 391
    :cond_e
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 392
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 393
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 394
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 396
    iget v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->lastRemoteIdx:I

    :goto_35
    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->remotes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_128

    move v2, v1

    .line 402
    :goto_3e
    iget v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->lastRemoteIdx:I

    if-lt v2, v3, :cond_113

    .line 411
    :cond_42
    :goto_42
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->noPacksYet:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b8

    .line 439
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->expandOneAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/Collection;

    move-result-object v0

    if-eqz v0, :cond_77

    .line 440
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_77

    .line 441
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_61

    goto :goto_7

    :cond_61
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    .line 442
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->remotes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 443
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->noPacksYet:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 444
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->noAlternatesYet:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_5a

    .line 451
    :cond_77
    iget-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->fetchErrors:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 454
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotGet:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v4, v1

    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_b7

    .line 455
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_b7

    .line 456
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-ne p2, v3, :cond_af

    .line 457
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/errors/TransportException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    goto :goto_b7

    .line 459
    :cond_af
    new-instance p2, Lorg/eclipse/jgit/errors/CompoundException;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/errors/CompoundException;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/errors/TransportException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 461
    :cond_b7
    :goto_b7
    throw v0

    .line 412
    :cond_b8
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->noPacksYet:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    .line 415
    :try_start_c0
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->listingPacks:Ljava/lang/String;

    invoke-interface {p1, v2, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 417
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->getPackNames()Ljava/util/Collection;

    move-result-object v2
    :try_end_cd
    .catch Ljava/io/IOException; {:try_start_c0 .. :try_end_cd} :catch_106
    .catchall {:try_start_c0 .. :try_end_cd} :catchall_104

    .line 424
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    if-eqz v2, :cond_42

    .line 427
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_da

    goto/16 :goto_42

    .line 429
    :cond_da
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_de
    :goto_de
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_eb

    .line 433
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->downloadPackedObject(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_42

    return-void

    .line 429
    :cond_eb
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 430
    iget-object v4, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->packsConsidered:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_de

    .line 431
    iget-object v4, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->unfetchedPacks:Ljava/util/LinkedList;

    new-instance v5, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;

    invoke-direct {v5, p0, v0, v3}, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;-><init>(Lorg/eclipse/jgit/transport/WalkFetchConnection;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_de

    :catchall_104
    move-exception p2

    goto :goto_10f

    :catch_106
    move-exception v0

    .line 421
    :try_start_107
    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->recordError(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/Throwable;)V
    :try_end_10a
    .catchall {:try_start_107 .. :try_end_10a} :catchall_104

    .line 424
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    goto/16 :goto_42

    :goto_10f
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 425
    throw p2

    .line 403
    :cond_113
    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->remotes:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-direct {p0, p2, v0, v3}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->downloadLooseObject(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;)Z

    move-result v3

    if-eqz v3, :cond_124

    .line 404
    iput v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->lastRemoteIdx:I

    return-void

    :cond_124
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3e

    .line 397
    :cond_128
    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->remotes:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-direct {p0, p2, v0, v3}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->downloadLooseObject(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;)Z

    move-result v3

    if-eqz v3, :cond_139

    .line 398
    iput v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->lastRemoteIdx:I

    return-void

    :cond_139
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_35
.end method

.method private downloadPackedObject(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 479
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->unfetchedPacks:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 480
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_d8

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v1

    if-eqz v1, :cond_15

    goto/16 :goto_d8

    .line 481
    :cond_15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;

    .line 483
    :try_start_1b
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->openIndex(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1e} :catch_cf

    .line 495
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v3

    if-eqz v3, :cond_25

    return v2

    .line 503
    :cond_25
    iget-object v3, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    invoke-virtual {v3, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->hasObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-nez v3, :cond_2e

    goto :goto_6

    .line 515
    :cond_2e
    :try_start_2e
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->downloadPack(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_97
    .catchall {:try_start_2e .. :try_end_31} :catchall_95

    .line 533
    :try_start_31
    iget-object v3, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    if-eqz v3, :cond_3a

    .line 534
    iget-object v3, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    invoke-static {v3}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_3a} :catch_8a

    .line 541
    :cond_3a
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 544
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->alreadyHave(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_64

    .line 549
    new-instance v3, Ljava/io/FileNotFoundException;

    .line 550
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->objectNotFoundIn:Ljava/lang/String;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v2

    iget-object v1, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->packName:Ljava/lang/String;

    aput-object v1, v6, v4

    .line 549
    invoke-static {v5, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p2, v3}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->recordError(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/Throwable;)V

    goto :goto_6

    .line 556
    :cond_64
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->swapFetchQueue()Ljava/util/Iterator;

    move-result-object p1

    .line 557
    :goto_68
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_6f

    return v4

    .line 558
    :cond_6f
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/lib/ObjectId;

    .line 559
    iget-object v0, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->hasObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_84

    .line 560
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 561
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->process(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_68

    .line 563
    :cond_84
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->workQueue:Ljava/util/LinkedList;

    invoke-virtual {v0, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_68

    :catch_8a
    move-exception p1

    .line 539
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catchall_95
    move-exception p1

    goto :goto_b7

    :catch_97
    move-exception v2

    .line 522
    :try_start_98
    invoke-direct {p0, p2, v2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->recordError(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/Throwable;)V
    :try_end_9b
    .catchall {:try_start_98 .. :try_end_9b} :catchall_95

    .line 533
    :try_start_9b
    iget-object v3, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    if-eqz v3, :cond_a4

    .line 534
    iget-object v1, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V
    :try_end_a4
    .catch Ljava/io/IOException; {:try_start_9b .. :try_end_a4} :catch_a9

    .line 541
    :cond_a4
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto/16 :goto_6

    :catch_a9
    move-exception p1

    .line 537
    invoke-virtual {p1, v2}, Ljava/io/IOException;->addSuppressed(Ljava/lang/Throwable;)V

    .line 539
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 533
    :goto_b7
    :try_start_b7
    iget-object p2, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    if-eqz p2, :cond_c0

    .line 534
    iget-object p2, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    invoke-static {p2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V
    :try_end_c0
    .catch Ljava/io/IOException; {:try_start_b7 .. :try_end_c0} :catch_c4

    .line 541
    :cond_c0
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 542
    throw p1

    :catch_c4
    move-exception p1

    .line 539
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_cf
    move-exception v1

    .line 490
    invoke-direct {p0, p2, v1}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->recordError(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/Throwable;)V

    .line 491
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto/16 :goto_6

    :cond_d8
    :goto_d8
    return v2
.end method

.method private expandOneAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/Collection;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;",
            ">;"
        }
    .end annotation

    .line 642
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->noAlternatesYet:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x0

    return-object p1

    .line 643
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->noAlternatesYet:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    .line 645
    :try_start_12
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->listingAlternates:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {p2, v1, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 647
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->getAlternates()Ljava/util/Collection;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 648
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_26} :catch_2e
    .catchall {:try_start_12 .. :try_end_26} :catchall_2c

    if-nez v1, :cond_32

    .line 655
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-object v0

    :catchall_2c
    move-exception p1

    goto :goto_36

    :catch_2e
    move-exception v0

    .line 653
    :try_start_2f
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->recordError(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/Throwable;)V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_2c

    .line 655
    :cond_32
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    goto :goto_0

    :goto_36
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 656
    throw p1
.end method

.method private markLocalCommitsComplete(I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 708
    :goto_0
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->localCommitQueue:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->peek()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 709
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v1

    if-ge v1, p1, :cond_f

    goto :goto_2c

    .line 711
    :cond_f
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->localCommitQueue:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 713
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->markTreeComplete(Lorg/eclipse/jgit/revwalk/RevTree;)V

    .line 714
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_21
    if-lt v2, v1, :cond_24

    goto :goto_0

    :cond_24
    aget-object v3, v0, v2

    .line 715
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->pushLocalCommit(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_29} :catch_2d

    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    :cond_2c
    :goto_2c
    return-void

    :catch_2d
    move-exception p1

    .line 718
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->localObjectsIncomplete:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private markLocalObjComplete(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 685
    :goto_0
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_27

    .line 691
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_21

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1b

    const/4 v1, 0x3

    if-eq v0, v1, :cond_15

    goto :goto_26

    .line 693
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    goto :goto_26

    .line 699
    :cond_1b
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevTree;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->markTreeComplete(Lorg/eclipse/jgit/revwalk/RevTree;)V

    goto :goto_26

    .line 696
    :cond_21
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->pushLocalCommit(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    :goto_26
    return-void

    .line 686
    :cond_27
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 687
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevTag;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevTag;->getObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    .line 688
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_0
.end method

.method private markLocalRefsComplete(Ljava/util/Set;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 664
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_77

    .line 668
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_4a

    .line 675
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_21

    return-void

    :cond_21
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    .line 677
    :try_start_27
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->markLocalObjComplete(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_30} :catch_31

    goto :goto_1a

    :catch_31
    move-exception p1

    .line 679
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->transportExceptionMissingAssumed:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v2

    invoke-static {v4, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 668
    :cond_4a
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 670
    :try_start_50
    iget-object v4, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->markLocalObjComplete(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_50 .. :try_end_5d} :catch_5e

    goto :goto_e

    :catch_5e
    move-exception p1

    .line 672
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->localRefIsMissingObjects:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v2

    invoke-static {v4, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_77
    move-exception p1

    .line 666
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private markTreeComplete(Lorg/eclipse/jgit/revwalk/RevTree;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 734
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevTree;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 736
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevTree;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 737
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 738
    :cond_13
    :goto_13
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v0

    if-nez v0, :cond_1c

    return-void

    .line 739
    :cond_1c
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    .line 740
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/FileMode;->getObjectType()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_7e

    const/4 v4, 0x3

    if-eq v2, v4, :cond_69

    .line 758
    sget-object v2, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    goto :goto_13

    .line 760
    :cond_36
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v5, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v2, v5, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V

    .line 761
    new-instance v2, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidMode3:Ljava/lang/String;

    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v0, v6, v1

    .line 762
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;->name()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v6, v1

    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v3

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevTree;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v6, v4

    .line 761
    invoke-static {v5, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 744
    :cond_69
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0, v3, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V

    .line 745
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupAny(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    goto :goto_13

    .line 749
    :cond_7e
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0, v3, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V

    .line 750
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupAny(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 751
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v1

    if-nez v1, :cond_13

    .line 752
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 753
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->enterSubtree()V

    goto/16 :goto_13
.end method

.method private needs(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3

    .line 367
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 369
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->IN_WORK_QUEUE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 370
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->IN_WORK_QUEUE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 371
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->workQueue:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_1b
    return-void
.end method

.method private process(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 272
    :try_start_2
    instance-of v2, p1, Lorg/eclipse/jgit/revwalk/RevObject;

    if-eqz v2, :cond_18

    .line 273
    move-object v2, p1

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 274
    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v3

    if-eqz v3, :cond_12

    return-void

    .line 276
    :cond_12
    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_27

    .line 278
    :cond_18
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    .line 279
    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v3
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_24} :catch_63

    if-eqz v3, :cond_27

    return-void

    .line 286
    :cond_27
    :goto_27
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v3

    if-eq v3, v1, :cond_5a

    const/4 v4, 0x2

    if-eq v3, v4, :cond_56

    const/4 v4, 0x3

    if-eq v3, v4, :cond_52

    const/4 v4, 0x4

    if-ne v3, v4, :cond_3a

    .line 297
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->processTag(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_5d

    .line 300
    :cond_3a
    new-instance v2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    invoke-static {v3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 288
    :cond_52
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->processBlob(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_5d

    .line 291
    :cond_56
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->processTree(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_5d

    .line 294
    :cond_5a
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->processCommit(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 306
    :goto_5d
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->fetchErrors:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catch_63
    move-exception v2

    .line 283
    new-instance v3, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->cannotRead:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1, v2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private processBlob(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 311
    :try_start_2
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 v3, 0x3

    invoke-virtual {v2, p1, v3}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;I)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 312
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    return-void

    .line 314
    :cond_11
    new-instance v2, Lorg/eclipse/jgit/errors/TransportException;

    .line 315
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotReadBlob:Ljava/lang/String;

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->name()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    .line 314
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 316
    new-instance v4, Lorg/eclipse/jgit/errors/MissingObjectException;

    const-string v5, "blob"

    invoke-direct {v4, p1, v5}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    .line 314
    invoke-direct {v2, v3, v4}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_30} :catch_30

    :catch_30
    move-exception v2

    .line 318
    new-instance v3, Lorg/eclipse/jgit/errors/TransportException;

    .line 319
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->cannotReadBlob:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    .line 318
    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1, v2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private processCommit(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 352
    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 353
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->markLocalCommitsComplete(I)V

    .line 354
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->needs(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 355
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_17
    if-lt v2, v1, :cond_1f

    .line 357
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    return-void

    .line 355
    :cond_1f
    aget-object v3, v0, v2

    .line 356
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->needs(Lorg/eclipse/jgit/revwalk/RevObject;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_17
.end method

.method private processTag(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3

    .line 361
    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevTag;

    .line 362
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevTag;->getObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->needs(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 363
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    return-void
.end method

.method private processTree(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 325
    :try_start_2
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 326
    :goto_7
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v2
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_d} :catch_77

    if-nez v2, :cond_15

    .line 348
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    return-void

    .line 327
    :cond_15
    :try_start_15
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v2

    .line 328
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/FileMode;->getObjectType()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_64

    const/4 v5, 0x3

    if-eq v3, v5, :cond_64

    .line 338
    sget-object v3, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    goto :goto_7

    .line 340
    :cond_2e
    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v6, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v3, v6, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V

    .line 341
    new-instance v3, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->invalidModeFor:Ljava/lang/String;

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v1

    .line 342
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/MutableObjectId;->name()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v7, v0

    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v7, v4

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v7, v5

    .line 341
    invoke-static {v6, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 333
    :cond_64
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v2, v4, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V

    .line 334
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v2, v4, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupAny(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->needs(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_76
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_76} :catch_77

    goto :goto_7

    :catch_77
    move-exception v2

    .line 346
    new-instance v3, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->cannotReadTree:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    invoke-static {v4, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1, v2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private pushLocalCommit(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 724
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->LOCALLY_SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 726
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 727
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->LOCALLY_SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 728
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 729
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 730
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->localCommitQueue:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-void
.end method

.method private queueWants(Ljava/util/Collection;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 245
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 246
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_10

    return-void

    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 247
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_63

    .line 253
    :try_start_1e
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->revWalk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    .line 254
    iget-object v5, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v1, v5}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v5

    if-eqz v5, :cond_2d

    goto :goto_9

    .line 256
    :cond_2d
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 257
    iget-object v5, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->IN_WORK_QUEUE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v1, v5}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 258
    iget-object v5, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->workQueue:Ljava/util/LinkedList;

    invoke-virtual {v5, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_3d
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_1e .. :try_end_3d} :catch_57
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_3d} :catch_3e

    goto :goto_9

    :catch_3e
    move-exception p1

    .line 264
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotRead:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v3

    invoke-static {v1, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 261
    :catch_57
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 262
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->workQueue:Ljava/util/LinkedList;

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 249
    :cond_63
    new-instance p1, Ljava/lang/NullPointerException;

    .line 250
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportProvidedRefWithNoObjectId:Ljava/lang/String;

    new-array v2, v4, [Ljava/lang/Object;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v3

    .line 249
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private recordError(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/Throwable;)V
    .registers 5

    .line 768
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 769
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->fetchErrors:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_19

    .line 771
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 772
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->fetchErrors:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 774
    :cond_19
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private swapFetchQueue()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 573
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->workQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 574
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->workQueue:Ljava/util/LinkedList;

    return-object v0
.end method

.method private verifyAndInsertLooseObject(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 600
    :try_start_0
    invoke-static {p2, p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->parse([BLorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0
    :try_end_4
    .catch Lorg/eclipse/jgit/errors/CorruptObjectException; {:try_start_0 .. :try_end_4} :catch_76

    .line 619
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getType()I

    move-result v1

    .line 620
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object v0

    .line 621
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->objCheck:Lorg/eclipse/jgit/lib/ObjectChecker;

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_3d

    .line 623
    :try_start_14
    invoke-virtual {v2, p1, v1, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->check(Lorg/eclipse/jgit/lib/AnyObjectId;I[B)V
    :try_end_17
    .catch Lorg/eclipse/jgit/errors/CorruptObjectException; {:try_start_14 .. :try_end_17} :catch_18

    goto :goto_3d

    :catch_18
    move-exception p2

    .line 625
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    .line 626
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->transportExceptionInvalid:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    .line 627
    invoke-static {v1}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v6

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v5

    invoke-virtual {p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    .line 625
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 631
    :cond_3d
    :goto_3d
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {v2, v1, v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 632
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_4a

    return-void

    .line 633
    :cond_4a
    new-instance v2, Lorg/eclipse/jgit/errors/TransportException;

    .line 634
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v7

    iget-object v7, v7, Lorg/eclipse/jgit/internal/JGitText;->incorrectHashFor:Ljava/lang/String;

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v8, v6

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v8, v5

    .line 635
    invoke-static {v1}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v8, v4

    .line 636
    array-length p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v8, v3

    .line 633
    invoke-static {v7, v8}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw v2

    :catch_76
    move-exception p2

    .line 614
    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    .line 615
    invoke-virtual {v0, p2}, Ljava/io/FileNotFoundException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 616
    throw v0
.end method


# virtual methods
.method public close()V
    .registers 4

    .line 233
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    .line 234
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    .line 235
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->unfetchedPacks:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2d

    .line 239
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->remotes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_23

    return-void

    :cond_23
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    .line 240
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->close()V

    goto :goto_1c

    .line 235
    :cond_2d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;

    .line 236
    iget-object v2, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    if-eqz v2, :cond_10

    .line 237
    iget-object v1, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_10
.end method

.method public didFetchTestConnectivity()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method protected doFetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 201
    invoke-direct {p0, p3}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->markLocalRefsComplete(Ljava/util/Set;)V

    .line 202
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->queueWants(Ljava/util/Collection;)V

    .line 204
    :goto_6
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result p2

    if-nez p2, :cond_33

    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->workQueue:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_15

    goto :goto_33

    .line 205
    :cond_15
    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->workQueue:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/lib/ObjectId;

    .line 206
    instance-of p3, p2, Lorg/eclipse/jgit/revwalk/RevObject;

    if-eqz p3, :cond_2c

    move-object p3, p2

    check-cast p3, Lorg/eclipse/jgit/revwalk/RevObject;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->COMPLETE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p3

    if-nez p3, :cond_2f

    .line 207
    :cond_2c
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->downloadObject(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 208
    :cond_2f
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->process(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_6

    .line 212
    :cond_33
    :goto_33
    :try_start_33
    iget-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_38} :catch_39

    return-void

    :catch_39
    move-exception p1

    .line 214
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public getPackLocks()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/PackLock;",
            ">;"
        }
    .end annotation

    .line 221
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->packLocks:Ljava/util/List;

    return-object v0
.end method

.method public setPackLockMessage(Ljava/lang/String;)V
    .registers 2

    .line 227
    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection;->lockMessage:Ljava/lang/String;

    return-void
.end method

###### Class org.eclipse.jgit.transport.WalkFetchConnection.RemotePack (org.eclipse.jgit.transport.WalkFetchConnection$RemotePack)
.class Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;
.super Ljava/lang/Object;
.source "WalkFetchConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/WalkFetchConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RemotePack"
.end annotation


# instance fields
.field final connection:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

.field final idxName:Ljava/lang/String;

.field index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

.field final packName:Ljava/lang/String;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/WalkFetchConnection;

.field tmpIdx:Ljava/io/File;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/WalkFetchConnection;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;Ljava/lang/String;)V
    .registers 7

    .line 788
    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->this$0:Lorg/eclipse/jgit/transport/WalkFetchConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 789
    iput-object p2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->connection:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    .line 790
    iput-object p3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->packName:Ljava/lang/String;

    .line 791
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x5

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    invoke-virtual {p3, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p3, ".idx"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->idxName:Ljava/lang/String;

    const-string v0, "pack-"

    .line 794
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 795
    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 796
    :cond_35
    invoke-virtual {p2, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_45

    .line 797
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    add-int/lit8 p3, p3, -0x4

    invoke-virtual {p2, v2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 799
    :cond_45
    iget-object p3, p1, Lorg/eclipse/jgit/transport/WalkFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object p3

    instance-of p3, p3, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    if-eqz p3, :cond_77

    .line 800
    new-instance p3, Ljava/io/File;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/WalkFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    .line 801
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getDirectory()Ljava/io/File;

    move-result-object p1

    .line 802
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "walk-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ".walkidx"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 800
    iput-object p3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    :cond_77
    return-void
.end method


# virtual methods
.method downloadPack(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 854
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pack/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->packName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 855
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->connection:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->open(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;

    move-result-object v0

    .line 857
    :try_start_17
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->this$0:Lorg/eclipse/jgit/transport/WalkFetchConnection;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    iget-object v2, v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;

    move-result-object v1

    const/4 v2, 0x0

    .line 858
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/PackParser;->setAllowThin(Z)V

    .line 859
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->this$0:Lorg/eclipse/jgit/transport/WalkFetchConnection;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/WalkFetchConnection;->objCheck:Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/PackParser;->setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V

    .line 860
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->this$0:Lorg/eclipse/jgit/transport/WalkFetchConnection;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/WalkFetchConnection;->lockMessage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/PackParser;->setLockMessage(Ljava/lang/String;)V

    .line 861
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/PackParser;->parse(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;

    move-result-object p1

    if-eqz p1, :cond_40

    .line 863
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->this$0:Lorg/eclipse/jgit/transport/WalkFetchConnection;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/WalkFetchConnection;->packLocks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_40
    .catchall {:try_start_17 .. :try_end_40} :catchall_46

    .line 865
    :cond_40
    iget-object p1, v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_46
    move-exception p1

    iget-object v0, v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 866
    throw p1
.end method

.method openIndex(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 807
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    if-eqz v0, :cond_5

    return-void

    .line 809
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    if-nez v0, :cond_14

    const-string v0, "jgit-walk-"

    const-string v1, ".idx"

    .line 810
    invoke-static {v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    goto :goto_23

    .line 811
    :cond_14
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 813
    :try_start_1a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->open(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    :try_end_22
    .catch Ljava/io/FileNotFoundException; {:try_start_1a .. :try_end_22} :catch_23

    return-void

    .line 821
    :catch_23
    :cond_23
    :goto_23
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->connection:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pack/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->idxName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->open(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;

    move-result-object v0

    .line 822
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Get "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->idxName:Ljava/lang/String;

    const/16 v3, 0xc

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "..idx"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 823
    iget-wide v2, v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->length:J

    const-wide/16 v5, 0x0

    cmp-long v2, v2, v5

    if-gez v2, :cond_62

    move v2, v4

    goto :goto_68

    .line 824
    :cond_62
    iget-wide v2, v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->length:J

    const-wide/16 v5, 0x400

    div-long/2addr v2, v5

    long-to-int v2, v2

    .line 822
    :goto_68
    invoke-interface {p1, v1, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    const/4 v1, 0x0

    .line 825
    :try_start_6c
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_73
    .catchall {:try_start_6c .. :try_end_73} :catchall_bc

    const/16 v3, 0x800

    :try_start_75
    new-array v3, v3, [B

    .line 828
    :goto_77
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v5

    if-nez v5, :cond_8f

    iget-object v5, v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-virtual {v5, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-gez v5, :cond_86

    goto :goto_8f

    .line 829
    :cond_86
    invoke-virtual {v2, v3, v4, v5}, Ljava/io/FileOutputStream;->write([BII)V

    .line 830
    div-int/lit16 v5, v5, 0x400

    invoke-interface {p1, v5}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V
    :try_end_8e
    .catchall {:try_start_75 .. :try_end_8e} :catchall_b6

    goto :goto_77

    .line 832
    :cond_8f
    :goto_8f
    :try_start_8f
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_92
    .catchall {:try_start_8f .. :try_end_92} :catchall_bc

    .line 836
    iget-object v0, v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 838
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 840
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_a6

    .line 841
    iget-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    return-void

    .line 846
    :cond_a6
    :try_start_a6
    iget-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->open(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    :try_end_ae
    .catch Ljava/io/IOException; {:try_start_a6 .. :try_end_ae} :catch_af

    return-void

    :catch_af
    move-exception p1

    .line 848
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    .line 849
    throw p1

    :catchall_b6
    move-exception p1

    move-object v1, p1

    .line 832
    :try_start_b8
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    throw v1
    :try_end_bc
    .catchall {:try_start_b8 .. :try_end_bc} :catchall_bc

    :catchall_bc
    move-exception p1

    if-eqz v1, :cond_c5

    if-eq v1, p1, :cond_c4

    :try_start_c1
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c4
    move-object p1, v1

    :cond_c5
    throw p1
    :try_end_c6
    .catch Ljava/io/IOException; {:try_start_c1 .. :try_end_c6} :catch_c8
    .catchall {:try_start_c1 .. :try_end_c6} :catchall_c6

    :catchall_c6
    move-exception p1

    goto :goto_cf

    :catch_c8
    move-exception p1

    .line 833
    :try_start_c9
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkFetchConnection$RemotePack;->tmpIdx:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    .line 834
    throw p1
    :try_end_cf
    .catchall {:try_start_c9 .. :try_end_cf} :catchall_c6

    .line 836
    :goto_cf
    iget-object v0, v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 837
    throw p1
.end method
