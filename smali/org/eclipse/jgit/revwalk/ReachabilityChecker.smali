###### Class org.eclipse.jgit.revwalk.ReachabilityChecker (org.eclipse.jgit.revwalk.ReachabilityChecker)
.class public interface abstract Lorg/eclipse/jgit/revwalk/ReachabilityChecker;
.super Ljava/lang/Object;
.source "ReachabilityChecker.java"


# virtual methods
.method public areAllReachable(Ljava/util/Collection;Ljava/util/Collection;)Ljava/util/Optional;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;",
            "Ljava/util/Collection<",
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

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 60
    invoke-interface {p2}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/ReachabilityChecker;->areAllReachable(Ljava/util/Collection;Ljava/util/stream/Stream;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public abstract areAllReachable(Ljava/util/Collection;Ljava/util/stream/Stream;)Ljava/util/Optional;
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
.end method
