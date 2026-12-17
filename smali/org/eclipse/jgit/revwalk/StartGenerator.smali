###### Class org.eclipse.jgit.revwalk.StartGenerator (org.eclipse.jgit.revwalk.StartGenerator)
.class Lorg/eclipse/jgit/revwalk/StartGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "StartGenerator.java"


# instance fields
.field private final walker:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 3

    .line 37
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->isFirstParent()Z

    move-result v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    .line 38
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method


# virtual methods
.method next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 52
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getRevFilter()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v1

    .line 53
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getTreeFilter()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v2

    .line 54
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, v3, Lorg/eclipse/jgit/revwalk/RevWalk;->queue:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

    .line 56
    sget-object v4, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->MERGE_BASE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v1, v4, :cond_58

    .line 60
    sget-object v4, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    if-ne v2, v4, :cond_41

    .line 64
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->isFirstParent()Z

    move-result v1

    if-nez v1, :cond_35

    .line 69
    new-instance v1, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 70
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/RevWalk;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v2, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;->EMPTY_QUEUE:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

    iput-object v2, v0, Lorg/eclipse/jgit/revwalk/RevWalk;->queue:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

    .line 72
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->init(Lorg/eclipse/jgit/revwalk/AbstractRevQueue;)V

    .line 73
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0

    .line 65
    :cond_35
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 66
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotFindMergeBaseUsingFirstParent:Ljava/lang/String;

    .line 65
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 61
    :cond_41
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 62
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotCombineTreeFilterWithRevFilter:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v6

    aput-object v1, v4, v5

    .line 61
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_58
    const/4 v4, 0x4

    .line 76
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;->anybodyHasFlag(I)Z

    move-result v7

    .line 77
    iget-object v8, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v9, Lorg/eclipse/jgit/revwalk/RevSort;->BOUNDARY:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v8, v9}, Lorg/eclipse/jgit/revwalk/RevWalk;->hasRevSort(Lorg/eclipse/jgit/revwalk/RevSort;)Z

    move-result v8

    if-nez v8, :cond_6e

    .line 79
    iget-object v9, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    instance-of v9, v9, Lorg/eclipse/jgit/revwalk/ObjectWalk;

    if-eqz v9, :cond_6e

    goto :goto_6f

    :cond_6e
    move v5, v8

    :goto_6f
    if-eqz v5, :cond_74

    if-nez v7, :cond_74

    move v5, v6

    .line 96
    :cond_74
    instance-of v8, v3, Lorg/eclipse/jgit/revwalk/DateRevQueue;

    if-eqz v8, :cond_7c

    .line 97
    move-object v8, v3

    check-cast v8, Lorg/eclipse/jgit/revwalk/DateRevQueue;

    goto :goto_81

    .line 99
    :cond_7c
    new-instance v8, Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-direct {v8, v3}, Lorg/eclipse/jgit/revwalk/DateRevQueue;-><init>(Lorg/eclipse/jgit/revwalk/Generator;)V

    .line 100
    :goto_81
    sget-object v9, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    const/16 v10, 0x8

    if-eq v2, v9, :cond_9c

    .line 102
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getRewriteParents()Z

    move-result v9

    if-eqz v9, :cond_90

    const/4 v9, 0x6

    move v11, v10

    goto :goto_92

    :cond_90
    move v9, v6

    move v11, v9

    .line 107
    :goto_92
    new-instance v12, Lorg/eclipse/jgit/revwalk/TreeRevFilter;

    invoke-direct {v12, v0, v2, v11}, Lorg/eclipse/jgit/revwalk/TreeRevFilter;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;I)V

    invoke-static {v12, v1}, Lorg/eclipse/jgit/revwalk/filter/AndRevFilter;->create(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/filter/RevFilter;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v1

    goto :goto_9d

    :cond_9c
    move v9, v6

    .line 110
    :goto_9d
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    iput-object v3, v2, Lorg/eclipse/jgit/revwalk/RevWalk;->queue:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

    .line 112
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    instance-of v3, v2, Lorg/eclipse/jgit/revwalk/DepthWalk;

    if-eqz v3, :cond_af

    .line 113
    check-cast v2, Lorg/eclipse/jgit/revwalk/DepthWalk;

    .line 114
    new-instance v1, Lorg/eclipse/jgit/revwalk/DepthGenerator;

    invoke-direct {v1, v2, v8}, Lorg/eclipse/jgit/revwalk/DepthGenerator;-><init>(Lorg/eclipse/jgit/revwalk/DepthWalk;Lorg/eclipse/jgit/revwalk/Generator;)V

    goto :goto_c4

    .line 116
    :cond_af
    new-instance v2, Lorg/eclipse/jgit/revwalk/PendingGenerator;

    invoke-direct {v2, v0, v8, v1, v9}, Lorg/eclipse/jgit/revwalk/PendingGenerator;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/DateRevQueue;Lorg/eclipse/jgit/revwalk/filter/RevFilter;I)V

    .line 118
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->BOUNDARY:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->hasRevSort(Lorg/eclipse/jgit/revwalk/RevSort;)Z

    move-result v1

    if-eqz v1, :cond_c3

    .line 123
    move-object v1, v2

    check-cast v1, Lorg/eclipse/jgit/revwalk/PendingGenerator;

    iput-boolean v6, v2, Lorg/eclipse/jgit/revwalk/PendingGenerator;->canDispose:Z

    :cond_c3
    move-object v1, v2

    .line 127
    :goto_c4
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v2

    and-int/2addr v2, v4

    if-eqz v2, :cond_d5

    .line 133
    new-instance v2, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>(Lorg/eclipse/jgit/revwalk/Generator;)V

    .line 134
    new-instance v1, Lorg/eclipse/jgit/revwalk/RewriteGenerator;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RewriteGenerator;-><init>(Lorg/eclipse/jgit/revwalk/Generator;)V

    .line 137
    :cond_d5
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->hasRevSort(Lorg/eclipse/jgit/revwalk/RevSort;)Z

    move-result v2

    if-eqz v2, :cond_f6

    .line 138
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO_KEEP_BRANCH_TOGETHER:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->hasRevSort(Lorg/eclipse/jgit/revwalk/RevSort;)Z

    move-result v2

    if-nez v2, :cond_ea

    goto :goto_f6

    .line 139
    :cond_ea
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 140
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotCombineTopoSortWithTopoKeepBranchTogetherSort:Ljava/lang/String;

    .line 139
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 143
    :cond_f6
    :goto_f6
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->hasRevSort(Lorg/eclipse/jgit/revwalk/RevSort;)Z

    move-result v2

    if-eqz v2, :cond_10e

    .line 144
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v2

    and-int/2addr v2, v10

    if-nez v2, :cond_10e

    .line 145
    new-instance v2, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/revwalk/TopoSortGenerator;-><init>(Lorg/eclipse/jgit/revwalk/Generator;)V

    :goto_10c
    move-object v1, v2

    goto :goto_125

    .line 146
    :cond_10e
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO_KEEP_BRANCH_TOGETHER:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->hasRevSort(Lorg/eclipse/jgit/revwalk/RevSort;)Z

    move-result v2

    if-eqz v2, :cond_125

    .line 147
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v2

    and-int/2addr v2, v10

    if-nez v2, :cond_125

    .line 148
    new-instance v2, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/revwalk/TopoNonIntermixSortGenerator;-><init>(Lorg/eclipse/jgit/revwalk/Generator;)V

    goto :goto_10c

    .line 150
    :cond_125
    :goto_125
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/StartGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->REVERSE:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->hasRevSort(Lorg/eclipse/jgit/revwalk/RevSort;)Z

    move-result v2

    if-eqz v2, :cond_135

    .line 151
    new-instance v2, Lorg/eclipse/jgit/revwalk/LIFORevQueue;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/revwalk/LIFORevQueue;-><init>(Lorg/eclipse/jgit/revwalk/Generator;)V

    move-object v1, v2

    :cond_135
    if-eqz v5, :cond_13e

    .line 153
    new-instance v2, Lorg/eclipse/jgit/revwalk/BoundaryGenerator;

    invoke-direct {v2, v0, v1}, Lorg/eclipse/jgit/revwalk/BoundaryGenerator;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/Generator;)V

    :goto_13c
    move-object v1, v2

    goto :goto_152

    :cond_13e
    if-eqz v7, :cond_152

    .line 161
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->peek()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    if-eqz v2, :cond_14c

    .line 162
    new-instance v2, Lorg/eclipse/jgit/revwalk/DelayRevQueue;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/revwalk/DelayRevQueue;-><init>(Lorg/eclipse/jgit/revwalk/Generator;)V

    move-object v1, v2

    .line 163
    :cond_14c
    new-instance v2, Lorg/eclipse/jgit/revwalk/FixUninterestingGenerator;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/revwalk/FixUninterestingGenerator;-><init>(Lorg/eclipse/jgit/revwalk/Generator;)V

    goto :goto_13c

    .line 166
    :cond_152
    :goto_152
    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/RevWalk;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    .line 167
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0
.end method

.method outputType()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
