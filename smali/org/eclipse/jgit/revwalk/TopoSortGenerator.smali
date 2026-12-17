###### Class org.eclipse.jgit.revwalk.TopoSortGenerator (org.eclipse.jgit.revwalk.TopoSortGenerator)
.class Lorg/eclipse/jgit/revwalk/TopoSortGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "TopoSortGenerator.java"


# static fields
.field private static final TOPO_DELAY:I = 0x20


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

    iget-boolean v1, p0, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;->firstParent:Z

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>(Z)V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    .line 43
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v1

    or-int/lit8 v1, v1, 0x8

    iput v1, p0, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;->outputType:I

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
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_24
    if-lt v3, v2, :cond_27

    goto :goto_33

    :cond_27
    aget-object v4, v1, v3

    .line 51
    iget v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    .line 52
    iget-boolean v4, p0, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;->firstParent:Z

    if-eqz v4, :cond_39

    .line 56
    :goto_33
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_19

    :cond_39
    add-int/lit8 v3, v3, 0x1

    goto :goto_24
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

    .line 74
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 78
    :cond_a
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    if-lez v1, :cond_15

    .line 82
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/lit8 v1, v1, 0x20

    iput v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    goto :goto_0

    .line 89
    :cond_15
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_19
    if-lt v3, v2, :cond_1c

    goto :goto_3b

    :cond_1c
    aget-object v4, v1, v3

    .line 90
    iget v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    if-nez v5, :cond_37

    iget v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v5, v5, 0x20

    if-eqz v5, :cond_37

    .line 95
    iget v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v5, v5, -0x21

    iput v5, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 96
    iget-object v5, p0, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->unpop(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 98
    :cond_37
    iget-boolean v4, p0, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;->firstParent:Z

    if-eqz v4, :cond_3c

    :goto_3b
    return-object v0

    :cond_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_19
.end method

.method outputType()I
    .registers 2

    .line 62
    iget v0, p0, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;->outputType:I

    return v0
.end method

.method shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V
    .registers 3

    .line 67
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    return-void
.end method
