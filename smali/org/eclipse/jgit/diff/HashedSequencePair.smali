###### Class org.eclipse.jgit.diff.HashedSequencePair (org.eclipse.jgit.diff.HashedSequencePair)
.class public Lorg/eclipse/jgit/diff/HashedSequencePair;
.super Ljava/lang/Object;
.source "HashedSequencePair.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lorg/eclipse/jgit/diff/Sequence;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final baseA:Lorg/eclipse/jgit/diff/Sequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TS;"
        }
    .end annotation
.end field

.field private final baseB:Lorg/eclipse/jgit/diff/Sequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TS;"
        }
    .end annotation
.end field

.field private cachedA:Lorg/eclipse/jgit/diff/HashedSequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;"
        }
    .end annotation
.end field

.field private cachedB:Lorg/eclipse/jgit/diff/HashedSequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;"
        }
    .end annotation
.end field

.field private final cmp:Lorg/eclipse/jgit/diff/SequenceComparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/SequenceComparator<",
            "-TS;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/SequenceComparator<",
            "-TS;>;TS;TS;)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->cmp:Lorg/eclipse/jgit/diff/SequenceComparator;

    .line 46
    iput-object p2, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->baseA:Lorg/eclipse/jgit/diff/Sequence;

    .line 47
    iput-object p3, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->baseB:Lorg/eclipse/jgit/diff/Sequence;

    return-void
.end method

.method private wrap(Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/HashedSequence;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;)",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;"
        }
    .end annotation

    .line 82
    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v0

    .line 83
    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_7
    if-lt v2, v0, :cond_f

    .line 86
    new-instance v0, Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/diff/HashedSequence;-><init>(Lorg/eclipse/jgit/diff/Sequence;[I)V

    return-object v0

    .line 85
    :cond_f
    iget-object v3, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->cmp:Lorg/eclipse/jgit/diff/SequenceComparator;

    invoke-virtual {v3, p1, v2}, Lorg/eclipse/jgit/diff/SequenceComparator;->hash(Lorg/eclipse/jgit/diff/Sequence;I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7
.end method


# virtual methods
.method public getA()Lorg/eclipse/jgit/diff/HashedSequence;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->cachedA:Lorg/eclipse/jgit/diff/HashedSequence;

    if-nez v0, :cond_c

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->baseA:Lorg/eclipse/jgit/diff/Sequence;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/diff/HashedSequencePair;->wrap(Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/HashedSequence;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->cachedA:Lorg/eclipse/jgit/diff/HashedSequence;

    .line 67
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->cachedA:Lorg/eclipse/jgit/diff/HashedSequence;

    return-object v0
.end method

.method public getB()Lorg/eclipse/jgit/diff/HashedSequence;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->cachedB:Lorg/eclipse/jgit/diff/HashedSequence;

    if-nez v0, :cond_c

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->baseB:Lorg/eclipse/jgit/diff/Sequence;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/diff/HashedSequencePair;->wrap(Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/HashedSequence;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->cachedB:Lorg/eclipse/jgit/diff/HashedSequence;

    .line 78
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->cachedB:Lorg/eclipse/jgit/diff/HashedSequence;

    return-object v0
.end method

.method public getComparator()Lorg/eclipse/jgit/diff/HashedSequenceComparator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/diff/HashedSequenceComparator<",
            "TS;>;"
        }
    .end annotation

    .line 56
    new-instance v0, Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/HashedSequencePair;->cmp:Lorg/eclipse/jgit/diff/SequenceComparator;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;-><init>(Lorg/eclipse/jgit/diff/SequenceComparator;)V

    return-object v0
.end method
