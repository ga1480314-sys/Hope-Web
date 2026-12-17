###### Class org.eclipse.jgit.diff.LowLevelDiffAlgorithm (org.eclipse.jgit.diff.LowLevelDiffAlgorithm)
.class public abstract Lorg/eclipse/jgit/diff/LowLevelDiffAlgorithm;
.super Lorg/eclipse/jgit/diff/DiffAlgorithm;
.source "LowLevelDiffAlgorithm.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/DiffAlgorithm;-><init>()V

    return-void
.end method


# virtual methods
.method public diffNonCommon(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(",
            "Lorg/eclipse/jgit/diff/SequenceComparator<",
            "-TS;>;TS;TS;)",
            "Lorg/eclipse/jgit/diff/EditList;"
        }
    .end annotation

    .line 21
    new-instance v0, Lorg/eclipse/jgit/diff/HashedSequencePair;

    invoke-direct {v0, p1, p2, p3}, Lorg/eclipse/jgit/diff/HashedSequencePair;-><init>(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)V

    .line 22
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/HashedSequencePair;->getComparator()Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    move-result-object v3

    .line 23
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/HashedSequencePair;->getA()Lorg/eclipse/jgit/diff/HashedSequence;

    move-result-object v4

    .line 24
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/HashedSequencePair;->getB()Lorg/eclipse/jgit/diff/HashedSequence;

    move-result-object v5

    .line 27
    new-instance p1, Lorg/eclipse/jgit/diff/EditList;

    invoke-direct {p1}, Lorg/eclipse/jgit/diff/EditList;-><init>()V

    .line 28
    new-instance v6, Lorg/eclipse/jgit/diff/Edit;

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result p2

    invoke-virtual {p3}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result p3

    const/4 v0, 0x0

    invoke-direct {v6, v0, p2, v0, p3}, Lorg/eclipse/jgit/diff/Edit;-><init>(IIII)V

    move-object v1, p0

    move-object v2, p1

    .line 29
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/diff/LowLevelDiffAlgorithm;->diffNonCommon(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;)V

    return-object p1
.end method

.method public abstract diffNonCommon(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(",
            "Lorg/eclipse/jgit/diff/EditList;",
            "Lorg/eclipse/jgit/diff/HashedSequenceComparator<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/Edit;",
            ")V"
        }
    .end annotation
.end method
