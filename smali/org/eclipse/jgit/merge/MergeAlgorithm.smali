###### Class org.eclipse.jgit.merge.MergeAlgorithm (org.eclipse.jgit.merge.MergeAlgorithm)
.class public final Lorg/eclipse/jgit/merge/MergeAlgorithm;
.super Ljava/lang/Object;
.source "MergeAlgorithm.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy:[I

.field private static final END_EDIT:Lorg/eclipse/jgit/diff/Edit;


# instance fields
.field private final diffAlg:Lorg/eclipse/jgit/diff/DiffAlgorithm;

.field private strategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy()[I
    .registers 3

    .line 31
    sget-object v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->values()[Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->CONFLICT:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->OURS:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->THEIRS:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 82
    new-instance v0, Lorg/eclipse/jgit/diff/Edit;

    const v1, 0x7fffffff

    invoke-direct {v0, v1, v1}, Lorg/eclipse/jgit/diff/Edit;-><init>(II)V

    sput-object v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->END_EDIT:Lorg/eclipse/jgit/diff/Edit;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 43
    new-instance v0, Lorg/eclipse/jgit/diff/HistogramDiff;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/HistogramDiff;-><init>()V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/merge/MergeAlgorithm;-><init>(Lorg/eclipse/jgit/diff/DiffAlgorithm;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/diff/DiffAlgorithm;)V
    .registers 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    sget-object v0, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->CONFLICT:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    iput-object v0, p0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->strategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    .line 53
    iput-object p1, p0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->diffAlg:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    return-void
.end method

.method private static isEndEdit(Lorg/eclipse/jgit/diff/Edit;)Z
    .registers 2

    .line 87
    sget-object v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->END_EDIT:Lorg/eclipse/jgit/diff/Edit;

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private static nextEdit(Ljava/util/Iterator;)Lorg/eclipse/jgit/diff/Edit;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/diff/Edit;",
            ">;)",
            "Lorg/eclipse/jgit/diff/Edit;"
        }
    .end annotation

    .line 357
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/diff/Edit;

    goto :goto_f

    :cond_d
    sget-object p0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->END_EDIT:Lorg/eclipse/jgit/diff/Edit;

    :goto_f
    return-object p0
.end method


# virtual methods
.method public getContentMergeStrategy()Lorg/eclipse/jgit/merge/ContentMergeStrategy;
    .registers 2

    .line 64
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->strategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-object v0
.end method

.method public merge(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/merge/MergeResult;
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(",
            "Lorg/eclipse/jgit/diff/SequenceComparator<",
            "TS;>;TS;TS;TS;)",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "TS;>;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    .line 101
    new-instance v5, Ljava/util/ArrayList;

    const/4 v6, 0x3

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 102
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    new-instance v7, Lorg/eclipse/jgit/merge/MergeResult;

    invoke-direct {v7, v5}, Lorg/eclipse/jgit/merge/MergeResult;-><init>(Ljava/util/List;)V

    .line 107
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v5

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-nez v5, :cond_74

    .line 108
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v3

    if-eqz v3, :cond_6e

    .line 109
    iget-object v3, v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->diffAlg:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    invoke-virtual {v3, v1, v2, v4}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->diff(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object v1

    .line 110
    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/EditList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_68

    .line 112
    invoke-static {}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy()[I

    move-result-object v1

    iget-object v2, v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->strategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v2}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v2

    aget v1, v1, v2

    if-eq v1, v8, :cond_62

    if-eq v1, v6, :cond_58

    .line 123
    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->FIRST_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 122
    invoke-virtual {v7, v9, v10, v10, v1}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    .line 124
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v1

    .line 125
    sget-object v2, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NEXT_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 124
    invoke-virtual {v7, v8, v10, v1, v2}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    goto :goto_73

    .line 117
    :cond_58
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v1

    .line 118
    sget-object v2, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 117
    invoke-virtual {v7, v8, v10, v1, v2}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    goto :goto_73

    .line 114
    :cond_62
    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v7, v9, v10, v10, v1}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    goto :goto_73

    .line 130
    :cond_68
    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v7, v9, v10, v10, v1}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    goto :goto_73

    .line 134
    :cond_6e
    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v7, v9, v10, v10, v1}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    :goto_73
    return-object v7

    .line 137
    :cond_74
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v5

    if-nez v5, :cond_bb

    .line 138
    iget-object v4, v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->diffAlg:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    invoke-virtual {v4, v1, v2, v3}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->diff(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object v1

    .line 139
    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/EditList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b5

    .line 141
    invoke-static {}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy()[I

    move-result-object v1

    iget-object v2, v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->strategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v2}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v2

    aget v1, v1, v2

    if-eq v1, v8, :cond_ab

    if-eq v1, v6, :cond_a5

    .line 150
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v1

    .line 151
    sget-object v2, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->FIRST_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 150
    invoke-virtual {v7, v9, v10, v1, v2}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    .line 152
    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NEXT_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v7, v8, v10, v10, v1}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    goto :goto_ba

    .line 146
    :cond_a5
    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v7, v8, v10, v10, v1}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    goto :goto_ba

    .line 143
    :cond_ab
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v1

    sget-object v2, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v7, v9, v10, v1, v2}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    goto :goto_ba

    .line 157
    :cond_b5
    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v7, v8, v10, v10, v1}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    :goto_ba
    return-object v7

    .line 162
    :cond_bb
    iget-object v5, v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->diffAlg:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    invoke-virtual {v5, v1, v2, v3}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->diff(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object v5

    .line 163
    invoke-virtual {v5}, Lorg/eclipse/jgit/diff/EditList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 164
    iget-object v11, v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->diffAlg:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    invoke-virtual {v11, v1, v2, v4}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->diff(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object v11

    .line 165
    invoke-virtual {v11}, Lorg/eclipse/jgit/diff/EditList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .line 168
    invoke-static {v5}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->nextEdit(Ljava/util/Iterator;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v12

    .line 169
    invoke-static {v11}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->nextEdit(Ljava/util/Iterator;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v13

    move v14, v10

    .line 174
    :goto_d8
    invoke-static {v13}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->isEndEdit(Lorg/eclipse/jgit/diff/Edit;)Z

    move-result v15

    if-eqz v15, :cond_f4

    invoke-static {v12}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->isEndEdit(Lorg/eclipse/jgit/diff/Edit;)Z

    move-result v15

    if-eqz v15, :cond_f4

    .line 340
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v1

    if-ge v14, v1, :cond_f3

    .line 341
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v1

    sget-object v2, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-virtual {v7, v10, v14, v1, v2}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    :cond_f3
    return-object v7

    .line 175
    :cond_f4
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v15

    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v6

    if-ge v15, v6, :cond_124

    .line 179
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v6

    if-eq v14, v6, :cond_10d

    .line 180
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v6

    .line 181
    sget-object v15, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 180
    invoke-virtual {v7, v10, v14, v6, v15}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    .line 183
    :cond_10d
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getBeginB()I

    move-result v6

    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v14

    .line 184
    sget-object v15, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 183
    invoke-virtual {v7, v9, v6, v14, v15}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    .line 185
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v14

    .line 186
    invoke-static {v5}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->nextEdit(Ljava/util/Iterator;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v12

    :goto_122
    const/4 v6, 0x3

    goto :goto_d8

    .line 187
    :cond_124
    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v6

    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v15

    if-ge v6, v15, :cond_153

    .line 191
    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v6

    if-eq v14, v6, :cond_13d

    .line 192
    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v6

    .line 193
    sget-object v15, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 192
    invoke-virtual {v7, v10, v14, v6, v15}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    .line 195
    :cond_13d
    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginB()I

    move-result v6

    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v14

    .line 196
    sget-object v15, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 195
    invoke-virtual {v7, v8, v6, v14, v15}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    .line 197
    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v14

    .line 198
    invoke-static {v11}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->nextEdit(Ljava/util/Iterator;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v13

    goto :goto_122

    .line 203
    :cond_153
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v6

    if-eq v6, v14, :cond_170

    .line 204
    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v6

    if-eq v6, v14, :cond_170

    .line 205
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v6

    .line 206
    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v15

    .line 205
    invoke-static {v6, v15}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 206
    sget-object v15, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 205
    invoke-virtual {v7, v10, v14, v6, v15}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    .line 211
    :cond_170
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getBeginB()I

    move-result v6

    .line 212
    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginB()I

    move-result v14

    .line 214
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v15

    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v10

    if-ge v15, v10, :cond_18d

    .line 215
    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v10

    .line 216
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v15

    sub-int/2addr v10, v15

    sub-int/2addr v14, v10

    goto :goto_197

    .line 218
    :cond_18d
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v10

    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v15

    sub-int/2addr v10, v15

    sub-int/2addr v6, v10

    .line 248
    :goto_197
    invoke-static {v5}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->nextEdit(Ljava/util/Iterator;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v10

    .line 249
    invoke-static {v11}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->nextEdit(Ljava/util/Iterator;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v15

    move-object/from16 v23, v15

    move-object v15, v13

    move-object/from16 v13, v23

    .line 251
    :goto_1a4
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v8

    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v9

    if-lt v8, v9, :cond_1b6

    .line 253
    invoke-static {v11}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->nextEdit(Ljava/util/Iterator;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v8

    move-object v15, v13

    const/4 v9, 0x1

    move-object v13, v8

    goto :goto_1a4

    .line 254
    :cond_1b6
    invoke-virtual {v15}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v8

    invoke-virtual {v10}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v9

    if-lt v8, v9, :cond_1c8

    .line 256
    invoke-static {v5}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->nextEdit(Ljava/util/Iterator;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v8

    move-object v12, v10

    const/4 v9, 0x1

    move-object v10, v8

    goto :goto_1a4

    .line 263
    :cond_1c8
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v8

    .line 264
    invoke-virtual {v15}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v9

    .line 265
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v2

    move-object/from16 v17, v5

    invoke-virtual {v15}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v5

    if-ge v2, v5, :cond_1e7

    .line 266
    invoke-virtual {v15}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v2

    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v5

    sub-int/2addr v2, v5

    add-int/2addr v8, v2

    goto :goto_1f1

    .line 268
    :cond_1e7
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v2

    invoke-virtual {v15}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v5

    sub-int/2addr v2, v5

    add-int/2addr v9, v2

    :goto_1f1
    sub-int v2, v8, v6

    sub-int v5, v9, v14

    sub-int v5, v2, v5

    if-lez v5, :cond_1fa

    sub-int/2addr v2, v5

    :cond_1fa
    move-object/from16 v18, v10

    const/4 v10, 0x0

    :goto_1fd
    move-object/from16 v19, v11

    if-ge v10, v2, :cond_215

    add-int v11, v6, v10

    move-object/from16 v20, v13

    add-int v13, v14, v10

    .line 288
    invoke-virtual {v1, v3, v11, v4, v13}, Lorg/eclipse/jgit/diff/SequenceComparator;->equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z

    move-result v11

    if-nez v11, :cond_20e

    goto :goto_217

    :cond_20e
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v11, v19

    move-object/from16 v13, v20

    goto :goto_1fd

    :cond_215
    move-object/from16 v20, v13

    :goto_217
    sub-int/2addr v2, v10

    const/4 v11, 0x0

    :goto_219
    if-ge v11, v2, :cond_233

    sub-int v13, v8, v11

    const/16 v16, 0x1

    add-int/lit8 v13, v13, -0x1

    sub-int v21, v9, v11

    move-object/from16 v22, v15

    add-int/lit8 v15, v21, -0x1

    .line 294
    invoke-virtual {v1, v3, v13, v4, v15}, Lorg/eclipse/jgit/diff/SequenceComparator;->equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z

    move-result v13

    if-nez v13, :cond_22e

    goto :goto_235

    :cond_22e
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v15, v22

    goto :goto_219

    :cond_233
    move-object/from16 v22, v15

    :goto_235
    sub-int/2addr v2, v11

    if-lez v10, :cond_240

    add-int v13, v6, v10

    .line 302
    sget-object v15, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    const/4 v1, 0x1

    .line 301
    invoke-virtual {v7, v1, v6, v13, v15}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    :cond_240
    if-gtz v2, :cond_249

    if-eqz v5, :cond_245

    goto :goto_249

    :cond_245
    const/4 v2, 0x2

    const/4 v5, 0x3

    :goto_247
    const/4 v10, 0x1

    goto :goto_27e

    .line 306
    :cond_249
    :goto_249
    invoke-static {}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy()[I

    move-result-object v1

    iget-object v2, v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->strategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v2}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_274

    const/4 v5, 0x3

    if-eq v1, v5, :cond_26c

    add-int/2addr v6, v10

    sub-int v1, v8, v11

    .line 320
    sget-object v13, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->FIRST_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    const/4 v15, 0x1

    .line 318
    invoke-virtual {v7, v15, v6, v1, v13}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    add-int/2addr v14, v10

    sub-int/2addr v9, v11

    .line 323
    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NEXT_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 321
    invoke-virtual {v7, v2, v14, v9, v1}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    goto :goto_247

    :cond_26c
    add-int/2addr v14, v10

    sub-int/2addr v9, v11

    .line 315
    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 313
    invoke-virtual {v7, v2, v14, v9, v1}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    goto :goto_247

    :cond_274
    const/4 v5, 0x3

    add-int/2addr v6, v10

    sub-int v1, v8, v11

    .line 310
    sget-object v9, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    const/4 v10, 0x1

    .line 308
    invoke-virtual {v7, v10, v6, v1, v9}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    :goto_27e
    if-lez v11, :cond_287

    sub-int v1, v8, v11

    .line 331
    sget-object v6, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 330
    invoke-virtual {v7, v10, v1, v8, v6}, Lorg/eclipse/jgit/merge/MergeResult;->add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    .line 333
    :cond_287
    invoke-virtual {v12}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v1

    invoke-virtual/range {v22 .. v22}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v14

    move-object/from16 v1, p1

    move v8, v2

    move v6, v5

    move v9, v10

    move-object/from16 v5, v17

    move-object/from16 v12, v18

    move-object/from16 v11, v19

    move-object/from16 v13, v20

    const/4 v10, 0x0

    move-object/from16 v2, p2

    goto/16 :goto_d8
.end method

.method public setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)V
    .registers 2

    if-nez p1, :cond_4

    .line 76
    sget-object p1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->CONFLICT:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/merge/MergeAlgorithm;->strategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-void
.end method
