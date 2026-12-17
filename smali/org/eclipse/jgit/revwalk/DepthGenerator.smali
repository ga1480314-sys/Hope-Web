###### Class org.eclipse.jgit.revwalk.DepthGenerator (org.eclipse.jgit.revwalk.DepthGenerator)
.class Lorg/eclipse/jgit/revwalk/DepthGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "DepthGenerator.java"


# instance fields
.field private final DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final deepenSince:I

.field private final depth:I

.field private final pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

.field private final walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/DepthWalk;Lorg/eclipse/jgit/revwalk/Generator;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-boolean v0, p2, Lorg/eclipse/jgit/revwalk/Generator;->firstParent:Z

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    .line 66
    new-instance v0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    iget-boolean v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->firstParent:Z

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>(Z)V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    .line 67
    move-object v1, p1

    check-cast v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 69
    invoke-interface {p1}, Lorg/eclipse/jgit/revwalk/DepthWalk;->getDepth()I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->depth:I

    .line 70
    invoke-interface {p1}, Lorg/eclipse/jgit/revwalk/DepthWalk;->getDeepenSince()I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->deepenSince:I

    .line 71
    invoke-interface {p1}, Lorg/eclipse/jgit/revwalk/DepthWalk;->getUnshallowFlag()Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 72
    invoke-interface {p1}, Lorg/eclipse/jgit/revwalk/DepthWalk;->getReinterestingFlag()Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 73
    invoke-interface {p1}, Lorg/eclipse/jgit/revwalk/DepthWalk;->getDeepenNotFlag()Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 75
    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/Generator;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    .line 79
    new-instance v0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>()V

    .line 81
    :cond_39
    :goto_39
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    if-nez v1, :cond_99

    .line 93
    :goto_3f
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p2

    if-nez p2, :cond_93

    .line 106
    invoke-interface {p1}, Lorg/eclipse/jgit/revwalk/DepthWalk;->getDeepenNots()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catch_4d
    :goto_4d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_54

    return-void

    :cond_54
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 109
    :try_start_5a
    iget-object p2, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1
    :try_end_60
    .catch Lorg/eclipse/jgit/errors/IncorrectObjectTypeException; {:try_start_5a .. :try_end_60} :catch_4d

    .line 116
    new-instance p2, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-direct {p2}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>()V

    .line 117
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 118
    :goto_68
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    if-nez p1, :cond_6f

    goto :goto_4d

    .line 119
    :cond_6f
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-eqz v0, :cond_78

    goto :goto_68

    .line 123
    :cond_78
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 125
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    array-length v0, p1

    const/4 v2, 0x0

    :goto_88
    if-lt v2, v0, :cond_8b

    goto :goto_68

    :cond_8b
    aget-object v3, p1, v2

    .line 126
    invoke-virtual {p2, v3}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_88

    .line 97
    :cond_93
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->unpop(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_3f

    .line 84
    :cond_99
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v2

    if-eqz v2, :cond_a5

    .line 85
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_39

    .line 86
    :cond_a5
    move-object v2, v1

    check-cast v2, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->getDepth()I

    move-result v2

    if-nez v2, :cond_39

    .line 87
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_39
.end method


# virtual methods
.method next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;

    if-nez v0, :cond_c

    const/4 v0, 0x0

    return-object v0

    .line 154
    :cond_c
    iget v1, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->flags:I

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-nez v1, :cond_17

    .line 155
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 157
    :cond_17
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->getCommitTime()I

    move-result v1

    iget v3, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->deepenSince:I

    if-ge v1, v3, :cond_20

    goto :goto_0

    .line 161
    :cond_20
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v1

    if-eqz v1, :cond_29

    goto :goto_0

    .line 165
    :cond_29
    iget v1, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->depth:I

    add-int/2addr v1, v2

    const/4 v3, 0x0

    move v4, v3

    .line 167
    :goto_2e
    iget-object v5, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v5, v5

    if-lt v4, v5, :cond_34

    goto :goto_3a

    .line 168
    :cond_34
    iget-boolean v5, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->firstParent:Z

    if-eqz v5, :cond_56

    if-lez v4, :cond_56

    .line 219
    :goto_3a
    iget v1, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->flags:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_49

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v1

    if-nez v1, :cond_49

    move v2, v3

    .line 222
    :cond_49
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->getCommitTime()I

    move-result v1

    iget v4, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->deepenSince:I

    if-ge v1, v4, :cond_52

    goto :goto_53

    :cond_52
    move v3, v2

    :goto_53
    if-eqz v3, :cond_0

    return-object v0

    .line 171
    :cond_56
    iget-object v5, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object v5, v5, v4

    .line 172
    move-object v6, v5

    check-cast v6, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;

    .line 178
    iget v7, v6, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->depth:I

    const/4 v8, -0x1

    if-ne v7, v8, :cond_93

    .line 180
    iget v7, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->deepenSince:I

    if-eqz v7, :cond_7a

    .line 181
    iget v7, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v7, v2

    if-nez v7, :cond_70

    .line 182
    iget-object v7, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v5, v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 185
    :cond_70
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v7

    iget v8, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->deepenSince:I

    if-ge v7, v8, :cond_7a

    move v7, v2

    goto :goto_7b

    :cond_7a
    move v7, v3

    .line 188
    :goto_7b
    iput v1, v6, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->depth:I

    .line 192
    iget v8, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->depth:I

    if-gt v1, v8, :cond_91

    if-nez v7, :cond_91

    .line 193
    iget-object v7, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v5, v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v7

    if-nez v7, :cond_91

    .line 194
    iget-object v7, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v7, v5}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_93

    .line 196
    :cond_91
    iput-boolean v2, v6, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->makesChildBoundary:Z

    .line 200
    :cond_93
    :goto_93
    iget-boolean v6, v6, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->makesChildBoundary:Z

    if-eqz v6, :cond_99

    .line 201
    iput-boolean v2, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->isBoundary:Z

    .line 208
    :cond_99
    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v6

    if-nez v6, :cond_a9

    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v6

    if-eqz v6, :cond_b4

    .line 209
    :cond_a9
    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 210
    iget v6, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v6, v6, -0x5

    iput v6, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    :cond_b4
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2e
.end method

.method outputType()I
    .registers 2

    .line 134
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->outputType()I

    move-result v0

    or-int/lit8 v0, v0, 0x10

    return v0
.end method

.method shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V
    .registers 3

    .line 139
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthGenerator;->pending:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    return-void
.end method
