###### Class org.eclipse.jgit.diff.SubsequenceComparator (org.eclipse.jgit.diff.SubsequenceComparator)
.class public final Lorg/eclipse/jgit/diff/SubsequenceComparator;
.super Lorg/eclipse/jgit/diff/SequenceComparator;
.source "SubsequenceComparator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lorg/eclipse/jgit/diff/Sequence;",
        ">",
        "Lorg/eclipse/jgit/diff/SequenceComparator<",
        "Lorg/eclipse/jgit/diff/Subsequence<",
        "TS;>;>;"
    }
.end annotation


# instance fields
.field private final cmp:Lorg/eclipse/jgit/diff/SequenceComparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/SequenceComparator<",
            "-TS;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/diff/SequenceComparator;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/SequenceComparator<",
            "-TS;>;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/SequenceComparator;-><init>()V

    .line 36
    iput-object p1, p0, Lorg/eclipse/jgit/diff/SubsequenceComparator;->cmp:Lorg/eclipse/jgit/diff/SequenceComparator;

    return-void
.end method


# virtual methods
.method public bridge synthetic equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z
    .registers 5

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/Subsequence;

    check-cast p3, Lorg/eclipse/jgit/diff/Subsequence;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/diff/SubsequenceComparator;->equals(Lorg/eclipse/jgit/diff/Subsequence;ILorg/eclipse/jgit/diff/Subsequence;I)Z

    move-result p1

    return p1
.end method

.method public equals(Lorg/eclipse/jgit/diff/Subsequence;ILorg/eclipse/jgit/diff/Subsequence;I)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/Subsequence<",
            "TS;>;I",
            "Lorg/eclipse/jgit/diff/Subsequence<",
            "TS;>;I)Z"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SubsequenceComparator;->cmp:Lorg/eclipse/jgit/diff/SequenceComparator;

    iget-object v1, p1, Lorg/eclipse/jgit/diff/Subsequence;->base:Lorg/eclipse/jgit/diff/Sequence;

    iget p1, p1, Lorg/eclipse/jgit/diff/Subsequence;->begin:I

    add-int/2addr p2, p1

    iget-object p1, p3, Lorg/eclipse/jgit/diff/Subsequence;->base:Lorg/eclipse/jgit/diff/Sequence;

    iget p3, p3, Lorg/eclipse/jgit/diff/Subsequence;->begin:I

    add-int/2addr p4, p3

    invoke-virtual {v0, v1, p2, p1, p4}, Lorg/eclipse/jgit/diff/SequenceComparator;->equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic hash(Lorg/eclipse/jgit/diff/Sequence;I)I
    .registers 3

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/Subsequence;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/SubsequenceComparator;->hash(Lorg/eclipse/jgit/diff/Subsequence;I)I

    move-result p1

    return p1
.end method

.method public hash(Lorg/eclipse/jgit/diff/Subsequence;I)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/Subsequence<",
            "TS;>;I)I"
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SubsequenceComparator;->cmp:Lorg/eclipse/jgit/diff/SequenceComparator;

    iget-object v1, p1, Lorg/eclipse/jgit/diff/Subsequence;->base:Lorg/eclipse/jgit/diff/Sequence;

    iget p1, p1, Lorg/eclipse/jgit/diff/Subsequence;->begin:I

    add-int/2addr p2, p1

    invoke-virtual {v0, v1, p2}, Lorg/eclipse/jgit/diff/SequenceComparator;->hash(Lorg/eclipse/jgit/diff/Sequence;I)I

    move-result p1

    return p1
.end method
