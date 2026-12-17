###### Class org.eclipse.jgit.diff.SimilarityRenameDetector (org.eclipse.jgit.diff.SimilarityRenameDetector)
.class Lorg/eclipse/jgit/diff/SimilarityRenameDetector;
.super Ljava/lang/Object;
.source "SimilarityRenameDetector.java"


# static fields
.field private static final BITS_PER_INDEX:I = 0x1c

.field private static final INDEX_MASK:I = 0xfffffff

.field private static final SCORE_SHIFT:I = 0x38


# instance fields
.field private bigFileThreshold:I

.field private dsts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation
.end field

.field private matrix:[J

.field private out:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation
.end field

.field private reader:Lorg/eclipse/jgit/diff/ContentSource$Pair;

.field private renameScore:I

.field private skipBinaryFiles:Z

.field private srcs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation
.end field

.field private tableOverflow:Z


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/diff/ContentSource$Pair;Ljava/util/List;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/ContentSource$Pair;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;)V"
        }
    .end annotation

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3c

    .line 83
    iput v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->renameScore:I

    const/high16 v0, 0x3200000

    .line 89
    iput v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->bigFileThreshold:I

    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->skipBinaryFiles:Z

    .line 101
    iput-object p1, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->reader:Lorg/eclipse/jgit/diff/ContentSource$Pair;

    .line 102
    iput-object p2, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcs:Ljava/util/List;

    .line 103
    iput-object p3, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    return-void
.end method

.method private buildMatrix(Lorg/eclipse/jgit/lib/ProgressMonitor;)I
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 209
    iget-object v2, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    mul-int/2addr v2, v3

    new-array v2, v2, [J

    iput-object v2, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->matrix:[J

    .line 211
    iget-object v2, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [J

    .line 212
    iget-object v3, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [J

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    const/4 v8, 0x0

    .line 220
    :goto_29
    iget-object v9, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcs:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-lt v6, v9, :cond_37

    .line 334
    iget-object v1, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->matrix:[J

    invoke-static {v1, v5, v7}, Ljava/util/Arrays;->sort([JII)V

    return v7

    .line 221
    :cond_37
    iget-object v9, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcs:Ljava/util/List;

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 222
    iget-object v10, v9, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    invoke-static {v10}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->isFile(Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v10

    if-nez v10, :cond_52

    .line 223
    iget-object v9, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-interface {v1, v9}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto/16 :goto_105

    :cond_52
    move v10, v5

    const/4 v11, 0x0

    .line 229
    :goto_54
    iget-object v12, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-lt v10, v12, :cond_5e

    goto/16 :goto_105

    .line 230
    :cond_5e
    invoke-interface/range {p1 .. p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v12

    if-nez v12, :cond_16d

    .line 238
    iget-object v12, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 240
    iget-object v13, v12, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    invoke-static {v13}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->isFile(Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v13

    const/4 v14, 0x1

    if-nez v13, :cond_7a

    .line 241
    invoke-interface {v1, v14}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto/16 :goto_168

    .line 245
    :cond_7a
    iget-object v13, v9, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v15, v12, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    invoke-static {v13, v15}, Lorg/eclipse/jgit/diff/RenameDetector;->sameType(Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v13

    if-nez v13, :cond_89

    .line 246
    invoke-interface {v1, v14}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto/16 :goto_168

    :cond_89
    if-eqz v8, :cond_96

    .line 250
    invoke-virtual {v8, v10}, Ljava/util/BitSet;->get(I)Z

    move-result v13

    if-eqz v13, :cond_96

    .line 251
    invoke-interface {v1, v14}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto/16 :goto_168

    .line 255
    :cond_96
    aget-wide v15, v2, v6

    const-wide/16 v17, 0x0

    cmp-long v13, v15, v17

    const-wide/16 v19, 0x1

    if-nez v13, :cond_aa

    .line 257
    sget-object v13, Lorg/eclipse/jgit/diff/DiffEntry$Side;->OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-direct {v0, v13, v9}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->size(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)J

    move-result-wide v15

    add-long v15, v15, v19

    .line 258
    aput-wide v15, v2, v6

    :cond_aa
    move-wide v4, v15

    .line 261
    aget-wide v15, v3, v10

    cmp-long v17, v15, v17

    if-nez v17, :cond_bb

    .line 263
    sget-object v15, Lorg/eclipse/jgit/diff/DiffEntry$Side;->NEW:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-direct {v0, v15, v12}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->size(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)J

    move-result-wide v15

    add-long v15, v15, v19

    .line 264
    aput-wide v15, v3, v10

    :cond_bb
    move-wide v13, v15

    .line 267
    invoke-static {v4, v5, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v15

    .line 268
    invoke-static {v4, v5, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    const-wide/16 v13, 0x64

    mul-long/2addr v4, v13

    .line 269
    div-long/2addr v4, v15

    iget v13, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->renameScore:I

    int-to-long v13, v13

    cmp-long v4, v4, v13

    if-gez v4, :cond_d5

    const/4 v4, 0x1

    .line 271
    invoke-interface {v1, v4}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto/16 :goto_168

    :cond_d5
    const/4 v4, 0x1

    .line 275
    iget v5, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->bigFileThreshold:I

    int-to-long v13, v5

    cmp-long v5, v15, v13

    if-lez v5, :cond_e2

    .line 276
    invoke-interface {v1, v4}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto/16 :goto_168

    :cond_e2
    if-nez v11, :cond_10a

    .line 282
    :try_start_e4
    iget-object v4, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->reader:Lorg/eclipse/jgit/diff/ContentSource$Pair;

    sget-object v5, Lorg/eclipse/jgit/diff/DiffEntry$Side;->OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-virtual {v4, v5, v9}, Lorg/eclipse/jgit/diff/ContentSource$Pair;->open(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v4

    .line 283
    iget-boolean v5, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->skipBinaryFiles:Z

    if-eqz v5, :cond_fd

    invoke-static {v4}, Lorg/eclipse/jgit/diff/SimilarityIndex;->isBinary(Lorg/eclipse/jgit/lib/ObjectLoader;)Z

    move-result v5
    :try_end_f4
    .catch Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException; {:try_start_e4 .. :try_end_f4} :catch_102

    if-eqz v5, :cond_fd

    const/4 v5, 0x1

    .line 284
    :try_start_f7
    invoke-interface {v1, v5}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V
    :try_end_fa
    .catch Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException; {:try_start_f7 .. :try_end_fa} :catch_fb

    goto :goto_105

    :catch_fb
    move v4, v5

    goto :goto_103

    .line 287
    :cond_fd
    :try_start_fd
    invoke-direct {v0, v4}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->hash(Lorg/eclipse/jgit/lib/ObjectLoader;)Lorg/eclipse/jgit/diff/SimilarityIndex;

    move-result-object v11
    :try_end_101
    .catch Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException; {:try_start_fd .. :try_end_101} :catch_102

    goto :goto_10a

    :catch_102
    const/4 v4, 0x1

    .line 289
    :goto_103
    iput-boolean v4, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->tableOverflow:Z

    :goto_105
    add-int/lit8 v6, v6, 0x1

    const/4 v5, 0x0

    goto/16 :goto_29

    .line 296
    :cond_10a
    :goto_10a
    :try_start_10a
    iget-object v4, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->reader:Lorg/eclipse/jgit/diff/ContentSource$Pair;

    sget-object v5, Lorg/eclipse/jgit/diff/DiffEntry$Side;->NEW:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-virtual {v4, v5, v12}, Lorg/eclipse/jgit/diff/ContentSource$Pair;->open(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v4

    .line 297
    iget-boolean v5, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->skipBinaryFiles:Z

    if-eqz v5, :cond_121

    invoke-static {v4}, Lorg/eclipse/jgit/diff/SimilarityIndex;->isBinary(Lorg/eclipse/jgit/lib/ObjectLoader;)Z

    move-result v5

    if-eqz v5, :cond_121

    const/4 v5, 0x1

    .line 298
    invoke-interface {v1, v5}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_168

    .line 301
    :cond_121
    invoke-direct {v0, v4}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->hash(Lorg/eclipse/jgit/lib/ObjectLoader;)Lorg/eclipse/jgit/diff/SimilarityIndex;

    move-result-object v4
    :try_end_125
    .catch Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException; {:try_start_10a .. :try_end_125} :catch_152

    const/16 v5, 0x2710

    .line 311
    invoke-virtual {v11, v4, v5}, Lorg/eclipse/jgit/diff/SimilarityIndex;->score(Lorg/eclipse/jgit/diff/SimilarityIndex;I)I

    move-result v4

    .line 316
    iget-object v13, v9, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    iget-object v12, v12, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    invoke-static {v13, v12}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->nameScore(Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    mul-int/lit8 v12, v12, 0x64

    mul-int/lit8 v4, v4, 0x63

    const/4 v13, 0x1

    mul-int/2addr v12, v13

    add-int/2addr v4, v12

    .line 318
    div-int/2addr v4, v5

    .line 320
    iget v5, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->renameScore:I

    if-ge v4, v5, :cond_143

    .line 321
    invoke-interface {v1, v13}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_168

    .line 325
    :cond_143
    iget-object v5, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->matrix:[J

    add-int/lit8 v12, v7, 0x1

    invoke-static {v4, v6, v10}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->encode(III)J

    move-result-wide v14

    aput-wide v14, v5, v7

    .line 326
    invoke-interface {v1, v13}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    move v7, v12

    goto :goto_168

    :catch_152
    if-nez v8, :cond_15f

    .line 304
    new-instance v8, Ljava/util/BitSet;

    iget-object v4, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v8, v4}, Ljava/util/BitSet;-><init>(I)V

    .line 305
    :cond_15f
    invoke-virtual {v8, v10}, Ljava/util/BitSet;->set(I)V

    const/4 v4, 0x1

    .line 306
    iput-boolean v4, v0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->tableOverflow:Z

    .line 307
    invoke-interface {v1, v4}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    :goto_168
    add-int/lit8 v10, v10, 0x1

    const/4 v5, 0x0

    goto/16 :goto_54

    .line 234
    :cond_16d
    new-instance v1, Lorg/eclipse/jgit/errors/CancelledException;

    .line 235
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->renameCancelled:Ljava/lang/String;

    .line 234
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/errors/CancelledException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static compactDstList(Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .line 196
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 197
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_14

    return-object v0

    :cond_14
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/diff/DiffEntry;

    if-eqz v1, :cond_d

    .line 199
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d
.end method

.method private static compactSrcList(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .line 187
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 188
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_14

    return-object v0

    :cond_14
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 189
    iget-object v2, v1, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    sget-object v3, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v2, v3, :cond_d

    .line 190
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d
.end method

.method private static decodeFile(I)I
    .registers 2

    const v0, 0xfffffff

    sub-int/2addr v0, p0

    return v0
.end method

.method static dstFile(J)I
    .registers 2

    long-to-int p0, p0

    const p1, 0xfffffff

    and-int/2addr p0, p1

    .line 406
    invoke-static {p0}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->decodeFile(I)I

    move-result p0

    return p0
.end method

.method static encode(III)J
    .registers 6

    int-to-long v0, p0

    const/16 p0, 0x38

    shl-long/2addr v0, p0

    .line 411
    invoke-static {p1}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->encodeFile(I)J

    move-result-wide p0

    const/16 v2, 0x1c

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    .line 412
    invoke-static {p2}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->encodeFile(I)J

    move-result-wide v0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static encodeFile(I)J
    .registers 3

    const v0, 0xfffffff

    sub-int/2addr v0, p0

    int-to-long v0, v0

    return-wide v0
.end method

.method private hash(Lorg/eclipse/jgit/lib/ObjectLoader;)Lorg/eclipse/jgit/diff/SimilarityIndex;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
        }
    .end annotation

    .line 387
    new-instance v0, Lorg/eclipse/jgit/diff/SimilarityIndex;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;-><init>()V

    .line 388
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->hash(Lorg/eclipse/jgit/lib/ObjectLoader;)V

    .line 389
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->sort()V

    return-object v0
.end method

.method private static isFile(Lorg/eclipse/jgit/lib/FileMode;)Z
    .registers 2

    .line 428
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result p0

    const v0, 0xf000

    and-int/2addr p0, v0

    const v0, 0x8000

    if-ne p0, v0, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method static nameScore(Ljava/lang/String;Ljava/lang/String;)I
    .registers 14

    const/16 v0, 0x2f

    .line 339
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 340
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 342
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 343
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v4, 0x0

    const/16 v5, 0x64

    if-nez v3, :cond_1e

    move v8, v5

    move v9, v8

    goto :goto_4c

    :cond_1e
    move v6, v4

    :goto_1f
    if-lt v6, v2, :cond_22

    goto :goto_2c

    .line 354
    :cond_22
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-eq v7, v8, :cond_93

    :goto_2c
    mul-int/2addr v6, v5

    .line 357
    div-int v7, v6, v3

    if-ne v7, v5, :cond_34

    move v8, v5

    :goto_32
    move v9, v7

    goto :goto_4c

    :cond_34
    move v6, v4

    :goto_35
    if-lt v6, v2, :cond_38

    goto :goto_48

    :cond_38
    add-int/lit8 v8, v1, -0x1

    sub-int/2addr v8, v6

    .line 363
    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    add-int/lit8 v9, v0, -0x1

    sub-int/2addr v9, v6

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-eq v8, v9, :cond_90

    :goto_48
    mul-int/2addr v6, v5

    .line 367
    div-int/2addr v6, v3

    move v8, v6

    goto :goto_32

    .line 371
    :goto_4c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 372
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v11

    :goto_68
    if-lt v4, v10, :cond_6b

    goto :goto_83

    .line 376
    :cond_6b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, v4

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, v4

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v0, v1, :cond_8d

    :goto_83
    mul-int/2addr v4, v5

    .line 380
    div-int/2addr v4, v11

    add-int/2addr v9, v8

    mul-int/lit8 v9, v9, 0x19

    mul-int/lit8 v4, v4, 0x32

    add-int/2addr v9, v4

    .line 382
    div-int/2addr v9, v5

    return v9

    :cond_8d
    add-int/lit8 v4, v4, 0x1

    goto :goto_68

    :cond_90
    add-int/lit8 v6, v6, 0x1

    goto :goto_35

    :cond_93
    add-int/lit8 v6, v6, 0x1

    goto :goto_1f
.end method

.method private static score(J)I
    .registers 3

    const/16 v0, 0x38

    ushr-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method private size(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 394
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->reader:Lorg/eclipse/jgit/diff/ContentSource$Pair;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/diff/ContentSource$Pair;->size(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)J

    move-result-wide p1

    return-wide p1
.end method

.method static srcFile(J)I
    .registers 3

    const/16 v0, 0x1c

    ushr-long/2addr p0, v0

    long-to-int p0, p0

    const p1, 0xfffffff

    and-int/2addr p0, p1

    .line 402
    invoke-static {p0}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->decodeFile(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method compute(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    if-nez p1, :cond_4

    .line 120
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 122
    :cond_4
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->renamesFindingByContent:Ljava/lang/String;

    .line 123
    iget-object v1, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    mul-int/2addr v1, v2

    .line 122
    invoke-interface {p1, v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 125
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->buildMatrix(Lorg/eclipse/jgit/lib/ProgressMonitor;)I

    move-result v0

    .line 126
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->out:Ljava/util/List;

    :goto_31
    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_49

    .line 165
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcs:Ljava/util/List;

    invoke-static {v0}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->compactSrcList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcs:Ljava/util/List;

    .line 166
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    invoke-static {v0}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->compactDstList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    .line 167
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    .line 132
    :cond_49
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v1

    if-nez v1, :cond_98

    .line 137
    iget-object v1, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->matrix:[J

    aget-wide v2, v1, v0

    .line 138
    invoke-static {v2, v3}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcFile(J)I

    move-result v1

    .line 139
    invoke-static {v2, v3}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dstFile(J)I

    move-result v4

    .line 140
    iget-object v5, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcs:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 141
    iget-object v5, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/diff/DiffEntry;

    const/4 v6, 0x1

    if-nez v5, :cond_72

    .line 144
    invoke-interface {p1, v6}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_31

    .line 149
    :cond_72
    iget-object v7, v1, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    sget-object v8, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v7, v8, :cond_7f

    .line 154
    sget-object v7, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v7, v1, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 155
    sget-object v7, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    goto :goto_81

    .line 157
    :cond_7f
    sget-object v7, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 160
    :goto_81
    iget-object v8, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->out:Ljava/util/List;

    invoke-static {v2, v3}, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->score(J)I

    move-result v2

    invoke-static {v7, v1, v5, v2}, Lorg/eclipse/jgit/diff/DiffEntry;->pair(Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;I)Lorg/eclipse/jgit/diff/DiffEntry;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    iget-object v1, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v4, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 162
    invoke-interface {p1, v6}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_31

    .line 135
    :cond_98
    new-instance p1, Lorg/eclipse/jgit/errors/CancelledException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->renameCancelled:Ljava/lang/String;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/CancelledException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method getLeftOverDestinations()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->dsts:Ljava/util/List;

    return-object v0
.end method

.method getLeftOverSources()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->srcs:Ljava/util/List;

    return-object v0
.end method

.method getMatches()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->out:Ljava/util/List;

    return-object v0
.end method

.method isTableOverflow()Z
    .registers 2

    .line 183
    iget-boolean v0, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->tableOverflow:Z

    return v0
.end method

.method setBigFileThreshold(I)V
    .registers 2

    .line 111
    iput p1, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->bigFileThreshold:I

    return-void
.end method

.method setRenameScore(I)V
    .registers 2

    .line 107
    iput p1, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->renameScore:I

    return-void
.end method

.method setSkipBinaryFiles(Z)V
    .registers 2

    .line 115
    iput-boolean p1, p0, Lorg/eclipse/jgit/diff/SimilarityRenameDetector;->skipBinaryFiles:Z

    return-void
.end method
