###### Class org.eclipse.jgit.revwalk.ObjectReachabilityChecker (org.eclipse.jgit.revwalk.ObjectReachabilityChecker)
.class public interface abstract Lorg/eclipse/jgit/revwalk/ObjectReachabilityChecker;
.super Ljava/lang/Object;
.source "ObjectReachabilityChecker.java"


# virtual methods
.method public abstract areAllReachable(Ljava/util/Collection;Ljava/util/stream/Stream;)Ljava/util/Optional;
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
.end method
