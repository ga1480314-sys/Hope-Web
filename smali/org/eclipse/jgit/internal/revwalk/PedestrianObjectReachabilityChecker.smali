###### Class org.eclipse.jgit.internal.revwalk.PedestrianObjectReachabilityChecker (org.eclipse.jgit.internal.revwalk.PedestrianObjectReachabilityChecker)
.class public Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;
.super Ljava/lang/Object;
.source "PedestrianObjectReachabilityChecker.java"

# interfaces
.implements Lorg/eclipse/jgit/revwalk/ObjectReachabilityChecker;


# instance fields
.field private final walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    return-void
.end method


# virtual methods
.method public areAllReachable(Ljava/util/Collection;Ljava/util/stream/Stream;)Ljava/util/Optional;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/revwalk/RevObject;",
            ">;",
            "Ljava/util/stream/Stream<",
            "Lorg/eclipse/jgit/revwalk/RevObject;",
            ">;)",
            "Ljava/util/Optional<",
            "Lorg/eclipse/jgit/revwalk/RevObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->reset()V

    .line 52
    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    sget-object v1, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;)V

    .line 53
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_60

    .line 57
    invoke-interface {p2}, Ljava/util/stream/Stream;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 58
    :cond_1a
    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_3f

    .line 72
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    if-eqz p1, :cond_2d

    .line 74
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 77
    :cond_2d
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->nextObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    if-eqz p1, :cond_3a

    .line 79
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 82
    :cond_3a
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 59
    :cond_3f
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p2

    .line 63
    instance-of v0, p2, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_1a

    .line 68
    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    check-cast p2, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_1a

    .line 53
    :cond_60
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 54
    iget-object v1, p0, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_6b
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_0 .. :try_end_6b} :catch_6e
    .catch Ljava/io/InvalidObjectException; {:try_start_0 .. :try_end_6b} :catch_6c

    goto :goto_10

    :catch_6c
    move-exception p1

    goto :goto_6f

    :catch_6e
    move-exception p1

    .line 84
    :goto_6f
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
