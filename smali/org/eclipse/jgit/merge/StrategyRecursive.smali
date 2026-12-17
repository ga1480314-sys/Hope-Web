###### Class org.eclipse.jgit.merge.StrategyRecursive (org.eclipse.jgit.merge.StrategyRecursive)
.class public Lorg/eclipse/jgit/merge/StrategyRecursive;
.super Lorg/eclipse/jgit/merge/StrategyResolve;
.source "StrategyRecursive.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Lorg/eclipse/jgit/merge/StrategyResolve;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "recursive"

    return-object v0
.end method

.method public bridge synthetic newMerger(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/Merger;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/merge/StrategyRecursive;->newMerger(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/ThreeWayMerger;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/Merger;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/merge/StrategyRecursive;->newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/ThreeWayMerger;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/Merger;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/merge/StrategyRecursive;->newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/ThreeWayMerger;

    move-result-object p1

    return-object p1
.end method

.method public newMerger(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/ThreeWayMerger;
    .registers 4

    .line 39
    new-instance v0, Lorg/eclipse/jgit/merge/RecursiveMerger;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/merge/RecursiveMerger;-><init>(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method public newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/ThreeWayMerger;
    .registers 4

    .line 27
    new-instance v0, Lorg/eclipse/jgit/merge/RecursiveMerger;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/merge/RecursiveMerger;-><init>(Lorg/eclipse/jgit/lib/Repository;Z)V

    return-object v0
.end method

.method public newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/ThreeWayMerger;
    .registers 4

    .line 33
    new-instance v0, Lorg/eclipse/jgit/merge/RecursiveMerger;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/merge/RecursiveMerger;-><init>(Lorg/eclipse/jgit/lib/Repository;Z)V

    return-object v0
.end method
