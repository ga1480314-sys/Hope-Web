###### Class org.eclipse.jgit.revwalk.TopoNonIntermixSortGenerator (org.eclipse.jgit.revwalk.TopoNonIntermixSortGenerator)
.class Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "TopoNonIntermixSortGenerator.java"


# static fields
.field private static final TOPO_QUEUED:I = 0x40


# instance fields
.field private final outputType:I

.field private final pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/Generator;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    iget-boolean v0, p1, Lorg/eclipse/jgit/revwalk/Generator;->firstParent:Z

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    .line 42
    new-instance v0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    iget-boolean v1, p0, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;->firstParent:Z

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>(Z)V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    .line 43
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v1

    or-int/lit8 v1, v1, 0x8

    iput v1, p0, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;->outputType:I

    .line 44
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/Generator;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    .line 46
    :goto_19
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_20

    return-void

    .line 50
    :cond_20
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v1, v1, 0x40

    if-nez v1, :cond_3d

    .line 51
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_2a
    if-lt v3, v2, :cond_2d

    goto :goto_3d

    :cond_2d
    aget-object v4, v1, v3

    .line 52
    iget v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    .line 54
    iget-boolean v4, p0, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;->firstParent:Z

    if-eqz v4, :cond_3a

    goto :goto_3d

    :cond_3a
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    .line 59
    :cond_3d
    :goto_3d
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/lit8 v1, v1, 0x40

    iput v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 60
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_19
.end method


# virtual methods
.method next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 83
    :cond_a
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    if-lez v1, :cond_f

    goto :goto_0

    .line 90
    :cond_f
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v1, v1, 0x40

    if-nez v1, :cond_16

    goto :goto_0

    .line 97
    :cond_16
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1a
    if-lt v3, v2, :cond_1d

    goto :goto_36

    :cond_1d
    aget-object v4, v1, v3

    .line 98
    iget v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    if-nez v5, :cond_32

    iget v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v5, v5, 0x40

    if-eqz v5, :cond_32

    .line 106
    iget-object v5, p0, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->unpop(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 108
    :cond_32
    iget-boolean v4, p0, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;->firstParent:Z

    if-eqz v4, :cond_3d

    .line 113
    :goto_36
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v1, v1, -0x41

    iput v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    return-object v0

    :cond_3d
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a
.end method

.method outputType()I
    .registers 2

    .line 66
    iget v0, p0, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;->outputType:I

    return v0
.end method

.method shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V
    .registers 3

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    return-void
.end method
