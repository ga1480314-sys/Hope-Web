###### Class org.eclipse.jgit.internal.revwalk.PedestrianReachabilityChecker (org.eclipse.jgit.internal.revwalk.PedestrianReachabilityChecker)
.class public Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;
.super Ljava/lang/Object;
.source "PedestrianReachabilityChecker.java"

# interfaces
.implements Lorg/eclipse/jgit/revwalk/ReachabilityChecker;


# instance fields
.field private final topoSort:Z

.field private final walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method public constructor <init>(ZLorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;->topoSort:Z

    .line 46
    iput-object p2, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method


# virtual methods
.method public areAllReachable(Ljava/util/Collection;Ljava/util/stream/Stream;)Ljava/util/Optional;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;",
            "Ljava/util/stream/Stream<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;)",
            "Ljava/util/Optional<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    .line 55
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;->topoSort:Z

    if-eqz v0, :cond_10

    .line 56
    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v1, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;)V

    .line 59
    :cond_10
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3b

    .line 63
    invoke-interface {p2}, Ljava/util/stream/Stream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 64
    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_2f

    .line 68
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 65
    :cond_2f
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_1e

    .line 59
    :cond_3b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 60
    iget-object v1, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_14
.end method
