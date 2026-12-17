###### Class org.eclipse.jgit.diff.HashedSequenceComparator (org.eclipse.jgit.diff.HashedSequenceComparator)
.class public final Lorg/eclipse/jgit/diff/HashedSequenceComparator;
.super Lorg/eclipse/jgit/diff/SequenceComparator;
.source "HashedSequenceComparator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lorg/eclipse/jgit/diff/Sequence;",
        ">",
        "Lorg/eclipse/jgit/diff/SequenceComparator<",
        "Lorg/eclipse/jgit/diff/HashedSequence<",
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
.method constructor <init>(Lorg/eclipse/jgit/diff/SequenceComparator;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/SequenceComparator<",
            "-TS;>;)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/SequenceComparator;-><init>()V

    .line 33
    iput-object p1, p0, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->cmp:Lorg/eclipse/jgit/diff/SequenceComparator;

    return-void
.end method


# virtual methods
.method public equals(Lorg/eclipse/jgit/diff/HashedSequence;ILorg/eclipse/jgit/diff/HashedSequence;I)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;I",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;I)Z"
        }
    .end annotation

    .line 40
    iget-object v0, p1, Lorg/eclipse/jgit/diff/HashedSequence;->hashes:[I

    aget v0, v0, p2

    iget-object v1, p3, Lorg/eclipse/jgit/diff/HashedSequence;->hashes:[I

    aget v1, v1, p4

    if-ne v0, v1, :cond_18

    .line 41
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->cmp:Lorg/eclipse/jgit/diff/SequenceComparator;

    iget-object p1, p1, Lorg/eclipse/jgit/diff/HashedSequence;->base:Lorg/eclipse/jgit/diff/Sequence;

    iget-object p3, p3, Lorg/eclipse/jgit/diff/HashedSequence;->base:Lorg/eclipse/jgit/diff/Sequence;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/eclipse/jgit/diff/SequenceComparator;->equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z
    .registers 5

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/HashedSequence;

    check-cast p3, Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->equals(Lorg/eclipse/jgit/diff/HashedSequence;ILorg/eclipse/jgit/diff/HashedSequence;I)Z

    move-result p1

    return p1
.end method

.method public hash(Lorg/eclipse/jgit/diff/HashedSequence;I)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;I)I"
        }
    .end annotation

    .line 47
    iget-object p1, p1, Lorg/eclipse/jgit/diff/HashedSequence;->hashes:[I

    aget p1, p1, p2

    return p1
.end method

.method public bridge synthetic hash(Lorg/eclipse/jgit/diff/Sequence;I)I
    .registers 3

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->hash(Lorg/eclipse/jgit/diff/HashedSequence;I)I

    move-result p1

    return p1
.end method
