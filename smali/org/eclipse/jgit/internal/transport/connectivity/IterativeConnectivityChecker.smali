###### Class org.eclipse.jgit.internal.transport.connectivity.IterativeConnectivityChecker (org.eclipse.jgit.internal.transport.connectivity.IterativeConnectivityChecker)
.class public Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;
.super Ljava/lang/Object;
.source "IterativeConnectivityChecker.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/ConnectivityChecker;


# static fields
.field private static final MAXIMUM_PARENTS_TO_CHECK:I = 0x80


# instance fields
.field private final delegate:Lorg/eclipse/jgit/transport/ConnectivityChecker;

.field private forcedHaves:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/transport/ConnectivityChecker;)V
    .registers 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->forcedHaves:Ljava/util/Set;

    .line 53
    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->delegate:Lorg/eclipse/jgit/transport/ConnectivityChecker;

    return-void
.end method

.method private static extractAdvertisedParentCommits(Ljava/util/Set;Ljava/util/Set;Lorg/eclipse/jgit/revwalk/RevWalk;)Ljava/util/Set;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            ")",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 117
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_10

    return-object v0

    :cond_10
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 118
    invoke-virtual {p2, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    .line 119
    instance-of v2, v1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v2, :cond_9

    .line 121
    new-instance v2, Ljava/util/ArrayDeque;

    const/16 v3, 0x80

    invoke-direct {v2, v3}, Ljava/util/ArrayDeque;-><init>(I)V

    .line 124
    check-cast v1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    invoke-static {v1, p2}, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->parseParents([Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevWalk;)Ljava/util/List;

    move-result-object v1

    .line 123
    invoke-interface {v2, v1}, Ljava/util/Queue;->addAll(Ljava/util/Collection;)Z

    const/4 v1, 0x0

    .line 127
    :cond_33
    :goto_33
    invoke-interface {v2}, Ljava/util/Queue;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3a

    goto :goto_9

    .line 128
    :cond_3a
    invoke-interface {v2}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 129
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_52

    .line 130
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_33

    :cond_52
    if-ge v1, v3, :cond_33

    .line 132
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v4

    .line 133
    array-length v5, v4

    add-int/2addr v1, v5

    .line 134
    invoke-static {v4, p2}, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->parseParents([Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevWalk;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Queue;->addAll(Ljava/util/Collection;)Z

    goto :goto_33
.end method

.method private static getAllObjectIds(Ljava/util/List;)Ljava/util/stream/Stream;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)",
            "Ljava/util/stream/Stream<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 92
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$0(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 4

    .line 66
    invoke-interface {p0, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 67
    invoke-interface {p1, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 69
    :cond_a
    invoke-interface {p2, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_d
    return-void
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/util/stream/Stream;
    .registers 4

    .line 93
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2a

    .line 94
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v0, v1, :cond_12

    goto :goto_2a

    .line 96
    :cond_12
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v0, v1, :cond_23

    .line 97
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-static {p0}, Ljava/util/stream/Stream;->of(Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0

    :cond_23
    new-array p0, v2, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 99
    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0

    :cond_2a
    :goto_2a
    const/4 v0, 0x2

    new-array v0, v0, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 95
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    aput-object v1, v0, v2

    const/4 v1, 0x1

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    aput-object p0, v0, v1

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$2(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    .line 146
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 148
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static parseParents([Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevWalk;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation

    .line 144
    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 150
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public checkConnectivity(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Ljava/util/Set;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    :try_start_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 62
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 64
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->getCommands()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->getAllObjectIds(Ljava/util/List;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 65
    new-instance v3, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda2;

    invoke-direct {v3, p2, v1, v0}, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda2;-><init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 72
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2b

    .line 74
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->getWalk()Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object v2

    .line 73
    invoke-static {v0, p2, v2}, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->extractAdvertisedParentCommits(Ljava/util/Set;Ljava/util/Set;Lorg/eclipse/jgit/revwalk/RevWalk;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 77
    :cond_2b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->forcedHaves:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 79
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3c

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->delegate:Lorg/eclipse/jgit/transport/ConnectivityChecker;

    invoke-interface {v0, p1, v1, p3}, Lorg/eclipse/jgit/transport/ConnectivityChecker;->checkConnectivity(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Ljava/util/Set;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_3b
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_0 .. :try_end_3b} :catch_3c

    return-void

    .line 87
    :catch_3c
    :cond_3c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->delegate:Lorg/eclipse/jgit/transport/ConnectivityChecker;

    invoke-interface {v0, p1, p2, p3}, Lorg/eclipse/jgit/transport/ConnectivityChecker;->checkConnectivity(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Ljava/util/Set;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return-void
.end method

.method public setForcedHaves(Ljava/util/Set;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .line 110
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->forcedHaves:Ljava/util/Set;

    return-void
.end method

###### Class org.eclipse.jgit.internal.transport.connectivity.IterativeConnectivityChecker$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.transport.connectivity.IterativeConnectivityChecker$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda0;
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

    invoke-static {p1}, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->lambda$1(Lorg/eclipse/jgit/transport/ReceiveCommand;)Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.transport.connectivity.IterativeConnectivityChecker$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.transport.connectivity.IterativeConnectivityChecker$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->lambda$2(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.transport.connectivity.IterativeConnectivityChecker$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.transport.connectivity.IterativeConnectivityChecker$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;

.field public final synthetic f$1:Ljava/util/Set;

.field public final synthetic f$2:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda2;->f$0:Ljava/util/Set;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda2;->f$1:Ljava/util/Set;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda2;->f$2:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda2;->f$0:Ljava/util/Set;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda2;->f$1:Ljava/util/Set;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker$$ExternalSyntheticLambda2;->f$2:Ljava/util/Set;

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, v1, v2, p1}, Lorg/eclipse/jgit/internal/transport/connectivity/IterativeConnectivityChecker;->lambda$0(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method
