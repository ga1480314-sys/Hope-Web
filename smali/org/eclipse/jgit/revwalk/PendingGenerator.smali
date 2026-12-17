###### Class org.eclipse.jgit.revwalk.PendingGenerator (org.eclipse.jgit.revwalk.PendingGenerator)
.class Lorg/eclipse/jgit/revwalk/PendingGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "PendingGenerator.java"


# static fields
.field private static final INIT_LAST:Lorg/eclipse/jgit/revwalk/RevCommit;

.field static final OVER_SCAN:I = 0x6

.field private static final PARSED:I = 0x1

.field private static final SEEN:I = 0x2

.field private static final UNINTERESTING:I = 0x4


# instance fields
.field canDispose:Z

.field private final filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

.field private last:Lorg/eclipse/jgit/revwalk/RevCommit;

.field private final output:I

.field private overScan:I

.field private final pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

.field private final walker:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 52
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->INIT_LAST:Lorg/eclipse/jgit/revwalk/RevCommit;

    const v1, 0x7fffffff

    .line 53
    iput v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/DateRevQueue;Lorg/eclipse/jgit/revwalk/filter/RevFilter;I)V
    .registers 6

    .line 79
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->isFirstParent()Z

    move-result v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    .line 65
    sget-object v0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->INIT_LAST:Lorg/eclipse/jgit/revwalk/RevCommit;

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->last:Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v0, 0x6

    .line 73
    iput v0, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->overScan:I

    .line 80
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 81
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    .line 82
    iput-object p3, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 83
    iput p4, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->output:I

    const/4 p1, 0x1

    .line 84
    iput-boolean p1, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->canDispose:Z

    return-void
.end method


# virtual methods
.method next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 97
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    if-nez v1, :cond_a

    return-object v0

    .line 103
    :cond_a
    iget v2, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    const/4 v3, 0x4

    and-int/2addr v2, v3

    const/4 v4, 0x0

    if-eqz v2, :cond_13

    move v2, v4

    goto :goto_28

    .line 106
    :cond_13
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->requiresCommitBody()Z

    move-result v2

    if-eqz v2, :cond_20

    .line 107
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseBody(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 108
    :cond_20
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    iget-object v5, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2, v5, v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v2

    .line 111
    :goto_28
    iget-object v5, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v5, v5

    if-lt v4, v5, :cond_76

    .line 125
    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v4, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlagsImpl(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 127
    iget v4, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v4, v3

    if-eqz v4, :cond_69

    .line 128
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->everbodyHasFlag(I)Z

    move-result v2

    const/4 v3, 0x6

    if-eqz v2, :cond_5f

    .line 129
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->peek()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    if-eqz v2, :cond_53

    .line 130
    iget v2, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->last:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v4, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    if-lt v2, v4, :cond_53

    .line 136
    iput v3, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->overScan:I

    goto :goto_61

    .line 137
    :cond_53
    iget v2, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->overScan:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->overScan:I

    if-eqz v2, :cond_5c

    goto :goto_61

    .line 138
    :cond_5c
    sget-object v1, Lorg/eclipse/jgit/errors/StopWalkException;->INSTANCE:Lorg/eclipse/jgit/errors/StopWalkException;

    throw v1

    .line 140
    :cond_5f
    iput v3, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->overScan:I

    .line 142
    :goto_61
    iget-boolean v2, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->canDispose:Z

    if-eqz v2, :cond_0

    .line 143
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->disposeBody()V

    goto :goto_0

    :cond_69
    if-eqz v2, :cond_6e

    .line 148
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->last:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object v1

    .line 149
    :cond_6e
    iget-boolean v2, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->canDispose:Z

    if-eqz v2, :cond_0

    .line 150
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->disposeBody()V

    goto :goto_0

    .line 112
    :cond_76
    iget-object v5, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object v5, v5, v4

    .line 115
    iget-boolean v6, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->firstParent:Z

    if-eqz v6, :cond_86

    if-lez v4, :cond_86

    iget v6, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v6, v3

    if-nez v6, :cond_86

    goto :goto_a3

    .line 118
    :cond_86
    iget v6, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_8d

    goto :goto_a3

    .line 120
    :cond_8d
    iget v6, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v6, v6, 0x1

    if-nez v6, :cond_98

    .line 121
    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 122
    :cond_98
    iget v6, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/lit8 v6, v6, 0x2

    iput v6, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 123
    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    :try_end_a3
    .catch Lorg/eclipse/jgit/errors/StopWalkException; {:try_start_1 .. :try_end_a3} :catch_a6

    :goto_a3
    add-int/lit8 v4, v4, 0x1

    goto :goto_28

    .line 153
    :catch_a6
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->clear()V

    return-object v0
.end method

.method outputType()I
    .registers 2

    .line 89
    iget v0, p0, Lorg/eclipse/jgit/revwalk/PendingGenerator;->output:I

    or-int/lit8 v0, v0, 0x1

    return v0
.end method
