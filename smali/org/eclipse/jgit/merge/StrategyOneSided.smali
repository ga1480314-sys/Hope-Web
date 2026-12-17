###### Class org.eclipse.jgit.merge.StrategyOneSided (org.eclipse.jgit.merge.StrategyOneSided)
.class public Lorg/eclipse/jgit/merge/StrategyOneSided;
.super Lorg/eclipse/jgit/merge/MergeStrategy;
.source "StrategyOneSided.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;
    }
.end annotation


# instance fields
.field private final strategyName:Ljava/lang/String;

.field private final treeIndex:I


# direct methods
.method protected constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 41
    invoke-direct {p0}, Lorg/eclipse/jgit/merge/MergeStrategy;-><init>()V

    .line 42
    iput-object p1, p0, Lorg/eclipse/jgit/merge/StrategyOneSided;->strategyName:Ljava/lang/String;

    .line 43
    iput p2, p0, Lorg/eclipse/jgit/merge/StrategyOneSided;->treeIndex:I

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 49
    iget-object v0, p0, Lorg/eclipse/jgit/merge/StrategyOneSided;->strategyName:Ljava/lang/String;

    return-object v0
.end method

.method public newMerger(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/Merger;
    .registers 4

    .line 67
    new-instance p2, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;

    iget v0, p0, Lorg/eclipse/jgit/merge/StrategyOneSided;->treeIndex:I

    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;-><init>(Lorg/eclipse/jgit/lib/ObjectInserter;I)V

    return-object p2
.end method

.method public newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/Merger;
    .registers 4

    .line 55
    new-instance v0, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;

    iget v1, p0, Lorg/eclipse/jgit/merge/StrategyOneSided;->treeIndex:I

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;-><init>(Lorg/eclipse/jgit/lib/Repository;I)V

    return-object v0
.end method

.method public newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/Merger;
    .registers 4

    .line 61
    new-instance p2, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;

    iget v0, p0, Lorg/eclipse/jgit/merge/StrategyOneSided;->treeIndex:I

    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;-><init>(Lorg/eclipse/jgit/lib/Repository;I)V

    return-object p2
.end method

###### Class org.eclipse.jgit.merge.StrategyOneSided.OneSide (org.eclipse.jgit.merge.StrategyOneSided$OneSide)
.class Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;
.super Lorg/eclipse/jgit/merge/Merger;
.source "StrategyOneSided.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/merge/StrategyOneSided;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "OneSide"
.end annotation


# instance fields
.field private final treeIndex:I


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/ObjectInserter;I)V
    .registers 3

    .line 79
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/Merger;-><init>(Lorg/eclipse/jgit/lib/ObjectInserter;)V

    .line 80
    iput p2, p0, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;->treeIndex:I

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;I)V
    .registers 3

    .line 74
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/Merger;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 75
    iput p2, p0, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;->treeIndex:I

    return-void
.end method


# virtual methods
.method public getBaseCommitId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3

    .line 90
    iget-object v0, p0, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;->sourceTrees:[Lorg/eclipse/jgit/revwalk/RevTree;

    iget v1, p0, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;->treeIndex:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method protected mergeImpl()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    iget v0, p0, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;->treeIndex:I

    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategyOneSided$OneSide;->sourceTrees:[Lorg/eclipse/jgit/revwalk/RevTree;

    array-length v1, v1

    if-ge v0, v1, :cond_9

    const/4 v0, 0x1

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method
