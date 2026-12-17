###### Class org.eclipse.jgit.diff.HistogramDiffIndex (org.eclipse.jgit.diff.HistogramDiffIndex)
.class final Lorg/eclipse/jgit/diff/HistogramDiffIndex;
.super Ljava/lang/Object;
.source "HistogramDiffIndex.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lorg/eclipse/jgit/diff/Sequence;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final MAX_CNT:I = 0xff

.field private static final MAX_PTR:I = 0xfffffff

.field private static final REC_CNT_MASK:I = 0xff

.field private static final REC_NEXT_SHIFT:I = 0x24

.field private static final REC_PTR_MASK:I = 0xfffffff

.field private static final REC_PTR_SHIFT:I = 0x8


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

.field private cnt:I

.field private hasCommon:Z

.field private final keyShift:I

.field private lcs:Lorg/eclipse/jgit/diff/Edit;

.field private final maxChainLength:I

.field private next:[I

.field private ptrShift:I

.field private recCnt:I

.field private recIdx:[I

.field private recs:[J

.field private final region:Lorg/eclipse/jgit/diff/Edit;

.field private final table:[I


# direct methods
.method constructor <init>(ILorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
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

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput p1, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->maxChainLength:I

    .line 117
    iput-object p2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    .line 118
    iput-object p3, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    .line 119
    iput-object p4, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    .line 120
    iput-object p5, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->region:Lorg/eclipse/jgit/diff/Edit;

    .line 122
    iget p1, p5, Lorg/eclipse/jgit/diff/Edit;->endA:I

    const p2, 0xfffffff

    if-ge p1, p2, :cond_3e

    .line 126
    invoke-virtual {p5}, Lorg/eclipse/jgit/diff/Edit;->getLengthA()I

    move-result p1

    .line 127
    invoke-static {p1}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->tableBits(I)I

    move-result p2

    const/4 p3, 0x1

    shl-int/2addr p3, p2

    .line 128
    new-array p3, p3, [I

    iput-object p3, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->table:[I

    rsub-int/lit8 p2, p2, 0x20

    .line 129
    iput p2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->keyShift:I

    .line 130
    iget p2, p5, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iput p2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->ptrShift:I

    ushr-int/lit8 p2, p1, 0x3

    const/4 p3, 0x4

    .line 132
    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    new-array p2, p2, [J

    iput-object p2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recs:[J

    .line 133
    new-array p2, p1, [I

    iput-object p2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->next:[I

    .line 134
    new-array p1, p1, [I

    iput-object p1, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recIdx:[I

    return-void

    .line 123
    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 124
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->sequenceTooLargeForDiffAlgorithm:Ljava/lang/String;

    .line 123
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private hash(Lorg/eclipse/jgit/diff/HashedSequence;I)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;I)I"
        }
    .end annotation

    .line 277
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->hash(Lorg/eclipse/jgit/diff/HashedSequence;I)I

    move-result p1

    const p2, -0x61c8ffff

    mul-int/2addr p1, p2

    iget p2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->keyShift:I

    ushr-int/2addr p1, p2

    return p1
.end method

.method private static recCnt(J)I
    .registers 2

    long-to-int p0, p0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static recCreate(III)J
    .registers 6

    int-to-long v0, p0

    const/16 p0, 0x24

    shl-long/2addr v0, p0

    int-to-long p0, p1

    const/16 v2, 0x8

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    int-to-long v0, p2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static recNext(J)I
    .registers 3

    const/16 v0, 0x24

    ushr-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method private static recPtr(J)I
    .registers 3

    const/16 v0, 0x8

    ushr-long/2addr p0, v0

    long-to-int p0, p0

    const p1, 0xfffffff

    and-int/2addr p0, p1

    return p0
.end method

.method private scanA()Z
    .registers 13

    .line 156
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->region:Lorg/eclipse/jgit/diff/Edit;

    iget v0, v0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_6
    iget-object v2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->region:Lorg/eclipse/jgit/diff/Edit;

    iget v2, v2, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    if-le v2, v0, :cond_d

    return v1

    .line 157
    :cond_d
    iget-object v2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-direct {p0, v2, v0}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->hash(Lorg/eclipse/jgit/diff/HashedSequence;I)I

    move-result v2

    .line 160
    iget-object v3, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->table:[I

    aget v3, v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_19
    if-nez v3, :cond_5a

    .line 179
    iget v3, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->maxChainLength:I

    if-ne v5, v3, :cond_20

    return v4

    .line 185
    :cond_20
    iget v3, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recCnt:I

    add-int/2addr v3, v1

    iput v3, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recCnt:I

    .line 186
    iget-object v5, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recs:[J

    array-length v6, v5

    if-ne v3, v6, :cond_41

    .line 187
    array-length v5, v5

    shl-int/2addr v5, v1

    iget-object v6, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->region:Lorg/eclipse/jgit/diff/Edit;

    invoke-virtual {v6}, Lorg/eclipse/jgit/diff/Edit;->getLengthA()I

    move-result v6

    add-int/2addr v6, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 188
    new-array v5, v5, [J

    .line 189
    iget-object v6, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recs:[J

    array-length v7, v6

    invoke-static {v6, v4, v5, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 190
    iput-object v5, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recs:[J

    .line 193
    :cond_41
    iget-object v4, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recs:[J

    iget-object v5, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->table:[I

    aget v5, v5, v2

    invoke-static {v5, v0, v1}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recCreate(III)J

    move-result-wide v5

    aput-wide v5, v4, v3

    .line 194
    iget-object v4, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recIdx:[I

    iget v5, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->ptrShift:I

    sub-int v5, v0, v5

    aput v3, v4, v5

    .line 195
    iget-object v4, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->table:[I

    aput v3, v4, v2

    goto :goto_98

    .line 161
    :cond_5a
    iget-object v6, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recs:[J

    aget-wide v7, v6, v3

    .line 162
    iget-object v6, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    iget-object v9, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-static {v7, v8}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recPtr(J)I

    move-result v10

    iget-object v11, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-virtual {v6, v9, v10, v11, v0}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->equals(Lorg/eclipse/jgit/diff/HashedSequence;ILorg/eclipse/jgit/diff/HashedSequence;I)Z

    move-result v6

    if-eqz v6, :cond_9c

    .line 166
    invoke-static {v7, v8}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recCnt(J)I

    move-result v2

    add-int/2addr v2, v1

    const/16 v4, 0xff

    if-ge v4, v2, :cond_78

    move v2, v4

    .line 169
    :cond_78
    iget-object v4, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recs:[J

    invoke-static {v7, v8}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recNext(J)I

    move-result v5

    invoke-static {v5, v0, v2}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recCreate(III)J

    move-result-wide v5

    aput-wide v5, v4, v3

    .line 170
    iget-object v2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->next:[I

    iget v4, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->ptrShift:I

    sub-int v4, v0, v4

    invoke-static {v7, v8}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recPtr(J)I

    move-result v5

    aput v5, v2, v4

    .line 171
    iget-object v2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recIdx:[I

    iget v4, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->ptrShift:I

    sub-int v4, v0, v4

    aput v3, v2, v4

    :goto_98
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_6

    .line 175
    :cond_9c
    invoke-static {v7, v8}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recNext(J)I

    move-result v3

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_19
.end method

.method private static tableBits(I)I
    .registers 3

    .line 299
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    rsub-int/lit8 v0, v0, 0x1f

    const/4 v1, 0x1

    if-nez v0, :cond_a

    move v0, v1

    :cond_a
    shl-int/2addr v1, v0

    if-ge v1, p0, :cond_f

    add-int/lit8 v0, v0, 0x1

    :cond_f
    return v0
.end method

.method private tryLongestCommonSequence(I)I
    .registers 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    add-int/lit8 v2, v1, 0x1

    .line 202
    iget-object v3, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->table:[I

    iget-object v4, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-direct {v0, v4, v1}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->hash(Lorg/eclipse/jgit/diff/HashedSequence;I)I

    move-result v4

    aget v3, v3, v4

    move v4, v2

    :goto_11
    if-nez v3, :cond_14

    return v4

    .line 204
    :cond_14
    iget-object v5, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recs:[J

    aget-wide v6, v5, v3

    .line 207
    invoke-static {v6, v7}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recCnt(J)I

    move-result v3

    iget v5, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cnt:I

    if-le v3, v5, :cond_36

    .line 208
    iget-boolean v3, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->hasCommon:Z

    if-nez v3, :cond_100

    .line 209
    iget-object v3, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    iget-object v5, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-static {v6, v7}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recPtr(J)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-virtual {v3, v5, v8, v9, v1}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->equals(Lorg/eclipse/jgit/diff/HashedSequence;ILorg/eclipse/jgit/diff/HashedSequence;I)Z

    move-result v3

    iput-boolean v3, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->hasCommon:Z

    goto/16 :goto_100

    .line 213
    :cond_36
    invoke-static {v6, v7}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recPtr(J)I

    move-result v3

    .line 214
    iget-object v5, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    iget-object v8, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    iget-object v9, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-virtual {v5, v8, v3, v9, v1}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->equals(Lorg/eclipse/jgit/diff/HashedSequence;ILorg/eclipse/jgit/diff/HashedSequence;I)Z

    move-result v5

    if-nez v5, :cond_48

    goto/16 :goto_100

    :cond_48
    const/4 v5, 0x1

    .line 217
    iput-boolean v5, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->hasCommon:Z

    .line 219
    :goto_4b
    iget-object v8, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->next:[I

    iget v9, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->ptrShift:I

    sub-int v9, v3, v9

    aget v8, v8, v9

    add-int/lit8 v9, v3, 0x1

    .line 223
    invoke-static {v6, v7}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recCnt(J)I

    move-result v10

    move v11, v1

    .line 225
    :cond_5a
    :goto_5a
    iget-object v12, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->region:Lorg/eclipse/jgit/diff/Edit;

    iget v12, v12, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    if-ge v12, v3, :cond_94

    iget-object v12, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->region:Lorg/eclipse/jgit/diff/Edit;

    iget v12, v12, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    if-ge v12, v11, :cond_94

    .line 226
    iget-object v12, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    iget-object v13, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    add-int/lit8 v14, v3, -0x1

    iget-object v15, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    add-int/lit8 v5, v11, -0x1

    invoke-virtual {v12, v13, v14, v15, v5}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->equals(Lorg/eclipse/jgit/diff/HashedSequence;ILorg/eclipse/jgit/diff/HashedSequence;I)Z

    move-result v5

    if-nez v5, :cond_77

    goto :goto_94

    :cond_77
    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v11, v11, -0x1

    const/4 v5, 0x1

    if-ge v5, v10, :cond_5a

    .line 230
    iget-object v5, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recs:[J

    iget-object v12, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recIdx:[I

    iget v13, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->ptrShift:I

    sub-int v13, v3, v13

    aget v12, v12, v13

    aget-wide v12, v5, v12

    invoke-static {v12, v13}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recCnt(J)I

    move-result v5

    invoke-static {v10, v5}, Ljava/lang/Math;->min(II)I

    move-result v10

    const/4 v5, 0x1

    goto :goto_5a

    :cond_94
    :goto_94
    move v5, v2

    .line 232
    :goto_95
    iget-object v12, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->region:Lorg/eclipse/jgit/diff/Edit;

    iget v12, v12, Lorg/eclipse/jgit/diff/Edit;->endA:I

    if-ge v9, v12, :cond_ca

    iget-object v12, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->region:Lorg/eclipse/jgit/diff/Edit;

    iget v12, v12, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-ge v5, v12, :cond_ca

    .line 233
    iget-object v12, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    iget-object v13, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    iget-object v14, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-virtual {v12, v13, v9, v14, v5}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->equals(Lorg/eclipse/jgit/diff/HashedSequence;ILorg/eclipse/jgit/diff/HashedSequence;I)Z

    move-result v12

    if-nez v12, :cond_ae

    goto :goto_ca

    :cond_ae
    const/4 v12, 0x1

    if-ge v12, v10, :cond_c5

    .line 235
    iget-object v13, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recs:[J

    iget-object v14, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recIdx:[I

    iget v15, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->ptrShift:I

    sub-int v15, v9, v15

    aget v14, v14, v15

    aget-wide v14, v13, v14

    invoke-static {v14, v15}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recCnt(J)I

    move-result v13

    invoke-static {v10, v13}, Ljava/lang/Math;->min(II)I

    move-result v10

    :cond_c5
    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_95

    :cond_ca
    :goto_ca
    const/4 v12, 0x1

    if-ge v4, v5, :cond_ce

    move v4, v5

    .line 242
    :cond_ce
    iget-object v13, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->lcs:Lorg/eclipse/jgit/diff/Edit;

    invoke-virtual {v13}, Lorg/eclipse/jgit/diff/Edit;->getLengthA()I

    move-result v13

    sub-int v14, v9, v3

    if-lt v13, v14, :cond_dc

    iget v13, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cnt:I

    if-ge v10, v13, :cond_ee

    .line 246
    :cond_dc
    iget-object v13, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->lcs:Lorg/eclipse/jgit/diff/Edit;

    iput v3, v13, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    .line 247
    iget-object v3, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->lcs:Lorg/eclipse/jgit/diff/Edit;

    iput v11, v3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    .line 248
    iget-object v3, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->lcs:Lorg/eclipse/jgit/diff/Edit;

    iput v9, v3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    .line 249
    iget-object v3, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->lcs:Lorg/eclipse/jgit/diff/Edit;

    iput v5, v3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    .line 250
    iput v10, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cnt:I

    :cond_ee
    if-nez v8, :cond_f1

    goto :goto_100

    :cond_f1
    move v3, v8

    :cond_f2
    if-lt v3, v9, :cond_f7

    move v5, v12

    goto/16 :goto_4b

    .line 265
    :cond_f7
    iget-object v5, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->next:[I

    iget v8, v0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->ptrShift:I

    sub-int/2addr v3, v8

    aget v3, v5, v3

    if-nez v3, :cond_f2

    .line 203
    :cond_100
    :goto_100
    invoke-static {v6, v7}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->recNext(J)I

    move-result v3

    goto/16 :goto_11
.end method


# virtual methods
.method findLongestCommonSequence()Lorg/eclipse/jgit/diff/Edit;
    .registers 4

    .line 138
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->scanA()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 141
    :cond_8
    new-instance v0, Lorg/eclipse/jgit/diff/Edit;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2}, Lorg/eclipse/jgit/diff/Edit;-><init>(II)V

    iput-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->lcs:Lorg/eclipse/jgit/diff/Edit;

    .line 142
    iget v0, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->maxChainLength:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cnt:I

    .line 144
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->region:Lorg/eclipse/jgit/diff/Edit;

    iget v0, v0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    :goto_1a
    iget-object v2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->region:Lorg/eclipse/jgit/diff/Edit;

    iget v2, v2, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-lt v0, v2, :cond_2e

    .line 147
    iget-boolean v0, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->hasCommon:Z

    if-eqz v0, :cond_2b

    iget v0, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->maxChainLength:I

    iget v2, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->cnt:I

    if-ge v0, v2, :cond_2b

    goto :goto_2d

    :cond_2b
    iget-object v1, p0, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->lcs:Lorg/eclipse/jgit/diff/Edit;

    :goto_2d
    return-object v1

    .line 145
    :cond_2e
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/diff/HistogramDiffIndex;->tryLongestCommonSequence(I)I

    move-result v0

    goto :goto_1a
.end method
