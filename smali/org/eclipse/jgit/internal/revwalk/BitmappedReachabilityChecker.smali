###### Class org.eclipse.jgit.internal.revwalk.BitmappedReachabilityChecker (org.eclipse.jgit.internal.revwalk.BitmappedReachabilityChecker)
.class public Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;
.super Ljava/lang/Object;
.source "BitmappedReachabilityChecker.java"

# interfaces
.implements Lorg/eclipse/jgit/revwalk/ReachabilityChecker;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;
    }
.end annotation


# instance fields
.field private final walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 53
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;

    move-result-object p1

    if-eqz p1, :cond_10

    return-void

    .line 54
    :cond_10
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "Trying to use bitmapped reachability check on a repository without bitmaps"

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method


# virtual methods
.method public areAllReachable(Ljava/util/Collection;Ljava/util/stream/Stream;)Ljava/util/Optional;
    .registers 6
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

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 73
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    .line 74
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v1, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;)V

    .line 79
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;

    move-result-object p1

    .line 80
    new-instance v1, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;-><init>(Lorg/eclipse/jgit/lib/BitmapIndex;)V

    .line 81
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 83
    invoke-interface {p2}, Ljava/util/stream/Stream;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 84
    :goto_29
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_3b

    const/4 p1, 0x0

    .line 96
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 85
    :cond_3b
    iget-object p2, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p2, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 86
    :cond_46
    iget-object p2, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p2

    if-nez p2, :cond_54

    .line 93
    iget-object p2, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    goto :goto_29

    .line 87
    :cond_54
    new-instance p2, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$$ExternalSyntheticLambda0;

    invoke-direct {p2, v1}, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;)V

    invoke-interface {v0, p2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 89
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_46

    .line 90
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.revwalk.BitmappedReachabilityChecker.ReachedFilter (org.eclipse.jgit.internal.revwalk.BitmappedReachabilityChecker$ReachedFilter)
.class Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "BitmappedReachabilityChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ReachedFilter"
.end annotation


# instance fields
.field private final reached:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

.field private final repoBitmaps:Lorg/eclipse/jgit/lib/BitmapIndex;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/BitmapIndex;)V
    .registers 2

    .line 117
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    .line 118
    iput-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->repoBitmaps:Lorg/eclipse/jgit/lib/BitmapIndex;

    .line 119
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/BitmapIndex;->newBitmapBuilder()Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->reached:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    return-void
.end method

.method private static final dontFollow(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 5

    .line 147
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-lt v1, v0, :cond_9

    return-void

    :cond_9
    aget-object v2, p0, v1

    .line 148
    sget-object v3, Lorg/eclipse/jgit/revwalk/RevFlag;->SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public final clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 155
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public final include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 5

    .line 127
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->reached:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-interface {p1, p2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 129
    invoke-static {p2}, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->dontFollow(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    const/4 p1, 0x0

    return p1

    .line 133
    :cond_d
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->repoBitmaps:Lorg/eclipse/jgit/lib/BitmapIndex;

    invoke-interface {p1, p2}, Lorg/eclipse/jgit/lib/BitmapIndex;->getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1f

    .line 134
    iget-object v1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->reached:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-interface {v1, p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    .line 137
    invoke-static {p2}, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->dontFollow(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return v0

    .line 142
    :cond_1f
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->reached:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-interface {p1, p2, v0}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->addObject(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    return v0
.end method

.method isReachable(Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3

    .line 165
    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->reached:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method

.method public final requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.internal.revwalk.BitmappedReachabilityChecker$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.revwalk.BitmappedReachabilityChecker$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker$ReachedFilter;->isReachable(Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result p1

    return p1
.end method
