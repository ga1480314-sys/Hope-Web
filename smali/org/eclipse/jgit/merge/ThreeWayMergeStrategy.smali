###### Class org.eclipse.jgit.merge.ThreeWayMergeStrategy (org.eclipse.jgit.merge.ThreeWayMergeStrategy)
.class public abstract Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;
.super Lorg/eclipse/jgit/merge/MergeStrategy;
.source "ThreeWayMergeStrategy.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lorg/eclipse/jgit/merge/MergeStrategy;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/Merger;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;->newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/ThreeWayMerger;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/Merger;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;->newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/ThreeWayMerger;

    move-result-object p1

    return-object p1
.end method

.method public abstract newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/ThreeWayMerger;
.end method

.method public abstract newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/ThreeWayMerger;
.end method
