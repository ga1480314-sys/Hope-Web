###### Class org.eclipse.jgit.diff.HistogramDiff (org.eclipse.jgit.diff.HistogramDiff)
.class public Lorg/eclipse/jgit/diff/HistogramDiff;
.super Lorg/eclipse/jgit/diff/LowLevelDiffAlgorithm;
.source "HistogramDiff.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/diff/HistogramDiff$State;
    }
.end annotation


# instance fields
.field fallback:Lorg/eclipse/jgit/diff/DiffAlgorithm;

.field maxChainLength:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 63
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/LowLevelDiffAlgorithm;-><init>()V

    .line 65
    sget-object v0, Lorg/eclipse/jgit/diff/MyersDiff;->INSTANCE:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    iput-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiff;->fallback:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    const/16 v0, 0x40

    .line 74
    iput v0, p0, Lorg/eclipse/jgit/diff/HistogramDiff;->maxChainLength:I

    return-void
.end method


# virtual methods
.method public diffNonCommon(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;)V
    .registers 13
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

    .line 106
    new-instance v6, Lorg/eclipse/jgit/diff/HistogramDiff$State;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/diff/HistogramDiff$State;-><init>(Lorg/eclipse/jgit/diff/HistogramDiff;Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;)V

    invoke-virtual {v6, p5}, Lorg/eclipse/jgit/diff/HistogramDiff$State;->diffRegion(Lorg/eclipse/jgit/diff/Edit;)V

    return-void
.end method

.method public setFallbackAlgorithm(Lorg/eclipse/jgit/diff/DiffAlgorithm;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lorg/eclipse/jgit/diff/HistogramDiff;->fallback:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    return-void
.end method

.method public setMaxChainLength(I)V
    .registers 2

    .line 98
    iput p1, p0, Lorg/eclipse/jgit/diff/HistogramDiff;->maxChainLength:I

    return-void
.end method

###### Class org.eclipse.jgit.diff.HistogramDiff.State (org.eclipse.jgit.diff.HistogramDiff$State)
.class Lorg/eclipse/jgit/diff/HistogramDiff$State;
.super Ljava/lang/Object;
.source "HistogramDiff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/HistogramDiff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lorg/eclipse/jgit/diff/Sequence;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$Edit$Type:[I


# instance fields
.field private final a:Lorg/eclipse/jgit/diff/HashedSequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;"
        }
    .end annotation
.end field

.field private final b:Lorg/eclipse/jgit/diff/HashedSequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;"
        }
    .end annotation
.end field

.field private final cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/HashedSequenceComparator<",
            "TS;>;"
        }
    .end annotation
.end field

.field final edits:Lorg/eclipse/jgit/diff/EditList;

.field private final queue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/Edit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/eclipse/jgit/diff/HistogramDiff;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$Edit$Type()[I
    .registers 3

    .line 109
    sget-object v0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->$SWITCH_TABLE$org$eclipse$jgit$diff$Edit$Type:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/diff/Edit$Type;->values()[Lorg/eclipse/jgit/diff/Edit$Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/diff/Edit$Type;->DELETE:Lorg/eclipse/jgit/diff/Edit$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/Edit$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/diff/Edit$Type;->EMPTY:Lorg/eclipse/jgit/diff/Edit$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/Edit$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/diff/Edit$Type;->INSERT:Lorg/eclipse/jgit/diff/Edit$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/Edit$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/diff/Edit$Type;->REPLACE:Lorg/eclipse/jgit/diff/Edit$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/Edit$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->$SWITCH_TABLE$org$eclipse$jgit$diff$Edit$Type:[I

    return-object v0
.end method

.method constructor <init>(Lorg/eclipse/jgit/diff/HistogramDiff;Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/EditList;",
            "Lorg/eclipse/jgit/diff/HashedSequenceComparator<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;)V"
        }
    .end annotation

    .line 119
    iput-object p1, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->this$0:Lorg/eclipse/jgit/diff/HistogramDiff;

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->queue:Ljava/util/List;

    .line 120
    iput-object p3, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    .line 121
    iput-object p4, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    .line 122
    iput-object p5, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    .line 123
    iput-object p2, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->edits:Lorg/eclipse/jgit/diff/EditList;

    return-void
.end method

.method private diff(Lorg/eclipse/jgit/diff/Edit;)V
    .registers 5

    .line 166
    invoke-static {}, Lorg/eclipse/jgit/diff/HistogramDiff$State;->$SWITCH_TABLE$org$eclipse$jgit$diff$Edit$Type()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/Edit;->getType()Lorg/eclipse/jgit/diff/Edit$Type;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/Edit$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_33

    const/4 v2, 0x2

    if-eq v0, v2, :cond_33

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2d

    .line 173
    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/Edit;->getLengthA()I

    move-result v0

    if-ne v0, v1, :cond_29

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/Edit;->getLengthB()I

    move-result v0

    if-ne v0, v1, :cond_29

    .line 174
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->edits:Lorg/eclipse/jgit/diff/EditList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/diff/EditList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    .line 176
    :cond_29
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/HistogramDiff$State;->diffReplace(Lorg/eclipse/jgit/diff/Edit;)V

    goto :goto_38

    .line 181
    :cond_2d
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 169
    :cond_33
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->edits:Lorg/eclipse/jgit/diff/EditList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/diff/EditList;->add(Ljava/lang/Object;)Z

    :goto_38
    return-void
.end method

.method private diffReplace(Lorg/eclipse/jgit/diff/Edit;)V
    .registers 9

    .line 133
    new-instance v6, Lorg/eclipse/jgit/diff/HistogramDiffIndex;

    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->this$0:Lorg/eclipse/jgit/diff/HistogramDiff;

    iget v1, v0, Lorg/eclipse/jgit/diff/HistogramDiff;->maxChainLength:I

    iget-object v2, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    iget-object v3, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    iget-object v4, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;-><init>(ILorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;)V

    .line 134
    invoke-virtual {v6}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->findLongestCommonSequence()Lorg/eclipse/jgit/diff/Edit;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 138
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/Edit;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 142
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->edits:Lorg/eclipse/jgit/diff/EditList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/diff/EditList;->add(Ljava/lang/Object;)Z

    goto :goto_7f

    .line 144
    :cond_23
    iget-object v1, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->queue:Ljava/util/List;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/diff/Edit;->after(Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    iget-object v1, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->queue:Ljava/util/List;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/diff/Edit;->before(Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7f

    .line 148
    :cond_36
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->this$0:Lorg/eclipse/jgit/diff/HistogramDiff;

    iget-object v0, v0, Lorg/eclipse/jgit/diff/HistogramDiff;->fallback:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    instance-of v0, v0, Lorg/eclipse/jgit/diff/LowLevelDiffAlgorithm;

    if-eqz v0, :cond_52

    .line 149
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->this$0:Lorg/eclipse/jgit/diff/HistogramDiff;

    iget-object v0, v0, Lorg/eclipse/jgit/diff/HistogramDiff;->fallback:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    move-object v1, v0

    check-cast v1, Lorg/eclipse/jgit/diff/LowLevelDiffAlgorithm;

    .line 150
    iget-object v2, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->edits:Lorg/eclipse/jgit/diff/EditList;

    iget-object v3, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    iget-object v4, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    iget-object v5, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/diff/LowLevelDiffAlgorithm;->diffNonCommon(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;)V

    goto :goto_7f

    .line 152
    :cond_52
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->this$0:Lorg/eclipse/jgit/diff/HistogramDiff;

    iget-object v0, v0, Lorg/eclipse/jgit/diff/HistogramDiff;->fallback:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    if-eqz v0, :cond_7a

    .line 153
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/HistogramDiff$State;->subcmp()Lorg/eclipse/jgit/diff/SubsequenceComparator;

    move-result-object v0

    .line 154
    iget-object v1, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-static {v1, p1}, Lorg/eclipse/jgit/diff/Subsequence;->a(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Subsequence;

    move-result-object v1

    .line 155
    iget-object v2, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-static {v2, p1}, Lorg/eclipse/jgit/diff/Subsequence;->b(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Subsequence;

    move-result-object p1

    .line 157
    iget-object v2, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->this$0:Lorg/eclipse/jgit/diff/HistogramDiff;

    iget-object v2, v2, Lorg/eclipse/jgit/diff/HistogramDiff;->fallback:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    invoke-virtual {v2, v0, v1, p1}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->diffNonCommon(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object v0

    .line 158
    iget-object v2, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->edits:Lorg/eclipse/jgit/diff/EditList;

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/diff/Subsequence;->toBase(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/Subsequence;Lorg/eclipse/jgit/diff/Subsequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/diff/EditList;->addAll(Ljava/util/Collection;)Z

    goto :goto_7f

    .line 161
    :cond_7a
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->edits:Lorg/eclipse/jgit/diff/EditList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/diff/EditList;->add(Ljava/lang/Object;)Z

    :goto_7f
    return-void
.end method

.method private subcmp()Lorg/eclipse/jgit/diff/SubsequenceComparator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/diff/SubsequenceComparator<",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;>;"
        }
    .end annotation

    .line 186
    new-instance v0, Lorg/eclipse/jgit/diff/SubsequenceComparator;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/diff/SubsequenceComparator;-><init>(Lorg/eclipse/jgit/diff/SequenceComparator;)V

    return-object v0
.end method


# virtual methods
.method diffRegion(Lorg/eclipse/jgit/diff/Edit;)V
    .registers 3

    .line 127
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/HistogramDiff$State;->diffReplace(Lorg/eclipse/jgit/diff/Edit;)V

    .line 128
    :goto_3
    iget-object p1, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->queue:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    return-void

    .line 129
    :cond_c
    iget-object p1, p0, Lorg/eclipse/jgit/diff/HistogramDiff$State;->queue:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/diff/Edit;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/HistogramDiff$State;->diff(Lorg/eclipse/jgit/diff/Edit;)V

    goto :goto_3
.end method
