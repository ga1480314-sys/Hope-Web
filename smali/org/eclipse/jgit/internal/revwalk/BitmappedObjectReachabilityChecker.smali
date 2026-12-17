###### Class org.eclipse.jgit.internal.revwalk.BitmappedObjectReachabilityChecker (org.eclipse.jgit.internal.revwalk.BitmappedObjectReachabilityChecker)
.class public Lorg/eclipse/jgit/internal/revwalk/BitmappedObjectReachabilityChecker;
.super Ljava/lang/Object;
.source "BitmappedObjectReachabilityChecker.java"

# interfaces
.implements Lorg/eclipse/jgit/revwalk/ObjectReachabilityChecker;


# instance fields
.field private final walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;)V
    .registers 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    return-void
.end method


# virtual methods
.method public areAllReachable(Ljava/util/Collection;Ljava/util/stream/Stream;)Ljava/util/Optional;
    .registers 9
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

    .line 60
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 61
    new-instance p1, Lorg/eclipse/jgit/revwalk/BitmapWalker;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedObjectReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    .line 62
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectReader;->getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;

    move-result-object v2

    const/4 v3, 0x0

    .line 61
    invoke-direct {p1, v1, v2, v3}, Lorg/eclipse/jgit/revwalk/BitmapWalker;-><init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/BitmapIndex;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 64
    invoke-interface {p2}, Ljava/util/stream/Stream;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 66
    :cond_19
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2b

    .line 78
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    :cond_2b
    const/4 v1, 0x1

    new-array v4, v1, [Lorg/eclipse/jgit/revwalk/RevObject;

    .line 67
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/revwalk/RevObject;

    aput-object v5, v4, v2

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 68
    invoke-virtual {p1, v2, v3, v1}, Lorg/eclipse/jgit/revwalk/BitmapWalker;->findObjects(Ljava/lang/Iterable;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Z)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object v1

    if-nez v3, :cond_41

    goto :goto_45

    .line 70
    :cond_41
    invoke-interface {v3, v1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object v1

    :goto_45
    move-object v3, v1

    .line 72
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lorg/eclipse/jgit/internal/revwalk/BitmappedObjectReachabilityChecker$$ExternalSyntheticLambda0;

    invoke-direct {v1, v3}, Lorg/eclipse/jgit/internal/revwalk/BitmappedObjectReachabilityChecker$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V

    invoke-interface {v0, v1}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 73
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 74
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1
    :try_end_5b
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_0 .. :try_end_5b} :catch_5e
    .catch Lorg/eclipse/jgit/errors/IncorrectObjectTypeException; {:try_start_0 .. :try_end_5b} :catch_5c

    return-object p1

    :catch_5c
    move-exception p1

    goto :goto_5f

    :catch_5e
    move-exception p1

    .line 80
    :goto_5f
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class org.eclipse.jgit.internal.revwalk.BitmappedObjectReachabilityChecker$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.revwalk.BitmappedObjectReachabilityChecker$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/revwalk/BitmappedObjectReachabilityChecker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedObjectReachabilityChecker$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedObjectReachabilityChecker$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method
