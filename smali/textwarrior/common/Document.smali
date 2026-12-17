###### Class textwarrior.common.Document (textwarrior.common.Document)
.class public Ltextwarrior/common/Document;
.super Ltextwarrior/common/TextBuffer;
.source "Document.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/common/Document$TextFieldMetrics;
    }
.end annotation


# instance fields
.field private _isWordWrap:Z

.field private _metrics:Ltextwarrior/common/Document$TextFieldMetrics;

.field private _rowTable:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ltextwarrior/common/Document$TextFieldMetrics;)V
    .registers 3

    .line 32
    invoke-direct {p0}, Ltextwarrior/common/TextBuffer;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Ltextwarrior/common/Document;->_isWordWrap:Z

    .line 33
    iput-object p1, p0, Ltextwarrior/common/Document;->_metrics:Ltextwarrior/common/Document$TextFieldMetrics;

    .line 34
    invoke-direct {p0}, Ltextwarrior/common/Document;->resetRowTable()V

    return-void
.end method

.method private adjustOffsetOfRowsFrom(II)V
    .registers 5

    .line 188
    :goto_0
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1f

    .line 190
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1f
    return-void
.end method

.method private analyzeWordWrap(III)V
    .registers 15

    .line 224
    iget-boolean v0, p0, Ltextwarrior/common/Document;->_isWordWrap:Z

    const/16 v1, 0xa

    const/4 v2, 0x1

    if-nez v0, :cond_37

    .line 226
    invoke-virtual {p0, p2}, Ltextwarrior/common/Document;->logicalToRealIndex(I)I

    move-result p2

    .line 227
    invoke-virtual {p0, p3}, Ltextwarrior/common/Document;->logicalToRealIndex(I)I

    move-result p3

    .line 228
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_14
    if-ge p2, p3, :cond_31

    .line 233
    iget v3, p0, Ltextwarrior/common/Document;->_gapStartIndex:I

    if-ne p2, v3, :cond_1c

    .line 235
    iget p2, p0, Ltextwarrior/common/Document;->_gapEndIndex:I

    .line 237
    :cond_1c
    iget-object v3, p0, Ltextwarrior/common/Document;->_contents:[C

    aget-char v3, v3, p2

    if-ne v3, v1, :cond_2e

    .line 241
    invoke-virtual {p0, p2}, Ltextwarrior/common/Document;->realToLogicalIndex(I)I

    move-result v3

    add-int/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2e
    add-int/lit8 p2, p2, 0x1

    goto :goto_14

    .line 246
    :cond_31
    iget-object p2, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {p2, p1, v0}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    return-void

    .line 249
    :cond_37
    invoke-direct {p0}, Ltextwarrior/common/Document;->hasMinimumWidthForWordWrap()Z

    move-result v0

    if-nez v0, :cond_43

    const-string p1, "Not enough space to do word wrap"

    .line 251
    invoke-static {p1}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    return-void

    .line 255
    :cond_43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 256
    invoke-virtual {p0, p2}, Ltextwarrior/common/Document;->logicalToRealIndex(I)I

    move-result v3

    .line 257
    invoke-virtual {p0, p3}, Ltextwarrior/common/Document;->logicalToRealIndex(I)I

    move-result p3

    .line 260
    iget-object v4, p0, Ltextwarrior/common/Document;->_metrics:Ltextwarrior/common/Document$TextFieldMetrics;

    invoke-interface {v4}, Ltextwarrior/common/Document$TextFieldMetrics;->getRowWidth()I

    move-result v4

    const/4 v5, 0x0

    move v8, p2

    move v7, v4

    move v6, v5

    :goto_5a
    if-ge v3, p3, :cond_f2

    .line 266
    iget v9, p0, Ltextwarrior/common/Document;->_gapStartIndex:I

    if-ne v3, v9, :cond_62

    .line 268
    iget v3, p0, Ltextwarrior/common/Document;->_gapEndIndex:I

    .line 271
    :cond_62
    iget-object v9, p0, Ltextwarrior/common/Document;->_contents:[C

    aget-char v9, v9, v3

    .line 272
    iget-object v10, p0, Ltextwarrior/common/Document;->_metrics:Ltextwarrior/common/Document$TextFieldMetrics;

    invoke-interface {v10, v9}, Ltextwarrior/common/Document$TextFieldMetrics;->getAdvance(C)I

    move-result v10

    add-int/2addr v6, v10

    const/16 v10, 0x20

    if-eq v9, v10, :cond_7f

    const/16 v10, 0x9

    if-eq v9, v10, :cond_7f

    if-eq v9, v1, :cond_7f

    const v10, 0xffff

    if-ne v9, v10, :cond_7d

    goto :goto_7f

    :cond_7d
    move v10, v5

    goto :goto_80

    :cond_7f
    :goto_7f
    move v10, v2

    :goto_80
    if-eqz v10, :cond_e4

    if-gt v6, v7, :cond_86

    sub-int/2addr v7, v6

    goto :goto_dd

    :cond_86
    if-le v6, v4, :cond_d3

    .line 287
    invoke-virtual {p0, v8}, Ltextwarrior/common/Document;->logicalToRealIndex(I)I

    move-result v6

    if-eq v8, p2, :cond_ac

    .line 291
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_a5

    .line 292
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v2

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-eq v8, v7, :cond_ac

    .line 294
    :cond_a5
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_ac
    move v7, v4

    :goto_ad
    if-gt v6, v3, :cond_dd

    .line 300
    iget v8, p0, Ltextwarrior/common/Document;->_gapStartIndex:I

    if-ne v6, v8, :cond_b5

    .line 302
    iget v6, p0, Ltextwarrior/common/Document;->_gapEndIndex:I

    .line 305
    :cond_b5
    iget-object v8, p0, Ltextwarrior/common/Document;->_metrics:Ltextwarrior/common/Document$TextFieldMetrics;

    iget-object v10, p0, Ltextwarrior/common/Document;->_contents:[C

    aget-char v10, v10, v6

    invoke-interface {v8, v10}, Ltextwarrior/common/Document$TextFieldMetrics;->getAdvance(C)I

    move-result v8

    if-le v8, v7, :cond_cf

    .line 308
    invoke-virtual {p0, v6}, Ltextwarrior/common/Document;->realToLogicalIndex(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sub-int v7, v4, v8

    goto :goto_d0

    :cond_cf
    sub-int/2addr v7, v8

    :goto_d0
    add-int/lit8 v6, v6, 0x1

    goto :goto_ad

    .line 323
    :cond_d3
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sub-int v6, v4, v6

    move v7, v6

    .line 328
    :cond_dd
    :goto_dd
    invoke-virtual {p0, v3}, Ltextwarrior/common/Document;->realToLogicalIndex(I)I

    move-result v6

    add-int/lit8 v8, v6, 0x1

    move v6, v5

    :cond_e4
    if-ne v9, v1, :cond_ee

    .line 334
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v7, v4

    :cond_ee
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_5a

    .line 342
    :cond_f2
    iget-object p2, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {p2, p1, v0}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    return-void
.end method

.method private findNextLineFrom(I)I
    .registers 4

    .line 133
    invoke-virtual {p0, p1}, Ltextwarrior/common/Document;->logicalToRealIndex(I)I

    move-result p1

    .line 135
    :goto_4
    iget-object v0, p0, Ltextwarrior/common/Document;->_contents:[C

    array-length v0, v0

    if-ge p1, v0, :cond_24

    .line 138
    iget v0, p0, Ltextwarrior/common/Document;->_gapStartIndex:I

    if-ne p1, v0, :cond_f

    .line 140
    iget p1, p0, Ltextwarrior/common/Document;->_gapEndIndex:I

    .line 143
    :cond_f
    iget-object v0, p0, Ltextwarrior/common/Document;->_contents:[C

    aget-char v0, v0, p1

    const/16 v1, 0xa

    if-eq v0, v1, :cond_24

    iget-object v0, p0, Ltextwarrior/common/Document;->_contents:[C

    aget-char v0, v0, p1

    const v1, 0xffff

    if-ne v0, v1, :cond_21

    goto :goto_24

    :cond_21
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 152
    :cond_24
    :goto_24
    invoke-virtual {p0, p1}, Ltextwarrior/common/Document;->realToLogicalIndex(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private hasMinimumWidthForWordWrap()Z
    .registers 4

    .line 214
    iget-object v0, p0, Ltextwarrior/common/Document;->_metrics:Ltextwarrior/common/Document$TextFieldMetrics;

    invoke-interface {v0}, Ltextwarrior/common/Document$TextFieldMetrics;->getRowWidth()I

    move-result v0

    .line 216
    iget-object v1, p0, Ltextwarrior/common/Document;->_metrics:Ltextwarrior/common/Document$TextFieldMetrics;

    const/16 v2, 0x4d

    invoke-interface {v1, v2}, Ltextwarrior/common/Document$TextFieldMetrics;->getAdvance(C)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    if-lt v0, v1, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method private removeRowMetadata(II)V
    .registers 4

    .line 179
    :goto_0
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1c

    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    .line 180
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gt v0, p2, :cond_1c

    .line 182
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :cond_1c
    return-void
.end method

.method private resetRowTable()V
    .registers 3

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 54
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    iput-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    return-void
.end method

.method private updateWordWrapAfterEdit(III)V
    .registers 6

    if-lez p1, :cond_4

    add-int/lit8 p1, p1, -0x1

    .line 163
    :cond_4
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    sub-int v1, p2, p3

    .line 166
    invoke-direct {p0, p1, v1}, Ltextwarrior/common/Document;->removeRowMetadata(II)V

    .line 167
    invoke-direct {p0, p1, p3}, Ltextwarrior/common/Document;->adjustOffsetOfRowsFrom(II)V

    .line 168
    invoke-direct {p0, p1, v0, p2}, Ltextwarrior/common/Document;->analyzeWordWrap(III)V

    return-void
.end method


# virtual methods
.method public analyzeWordWrap()V
    .registers 4

    .line 197
    invoke-direct {p0}, Ltextwarrior/common/Document;->resetRowTable()V

    .line 199
    iget-boolean v0, p0, Ltextwarrior/common/Document;->_isWordWrap:Z

    if-eqz v0, :cond_1b

    invoke-direct {p0}, Ltextwarrior/common/Document;->hasMinimumWidthForWordWrap()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 201
    iget-object v0, p0, Ltextwarrior/common/Document;->_metrics:Ltextwarrior/common/Document$TextFieldMetrics;

    invoke-interface {v0}, Ltextwarrior/common/Document$TextFieldMetrics;->getRowWidth()I

    move-result v0

    if-lez v0, :cond_1a

    const-string v0, "Text field has non-zero width but still too small for word wrap"

    .line 203
    invoke-static {v0}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    :cond_1a
    return-void

    :cond_1b
    const/4 v0, 0x0

    .line 209
    invoke-virtual {p0}, Ltextwarrior/common/Document;->getTextLength()I

    move-result v1

    const/4 v2, 0x1

    invoke-direct {p0, v2, v0, v1}, Ltextwarrior/common/Document;->analyzeWordWrap(III)V

    return-void
.end method

.method public declared-synchronized delete(IIJZ)V
    .registers 6

    monitor-enter p0

    .line 90
    :try_start_1
    invoke-super/range {p0 .. p5}, Ltextwarrior/common/TextBuffer;->delete(IIJZ)V

    .line 92
    invoke-virtual {p0, p1}, Ltextwarrior/common/Document;->findRowNumber(I)I

    move-result p3

    .line 93
    invoke-direct {p0, p1}, Ltextwarrior/common/Document;->findNextLineFrom(I)I

    move-result p1

    neg-int p2, p2

    .line 94
    invoke-direct {p0, p3, p1, p2}, Ltextwarrior/common/Document;->updateWordWrapAfterEdit(III)V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 95
    monitor-exit p0

    return-void

    :catchall_12
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public findRowNumber(I)I
    .registers 9

    .line 403
    invoke-virtual {p0, p1}, Ltextwarrior/common/Document;->isValid(I)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_8

    return v1

    .line 409
    :cond_8
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v2, 0x0

    :goto_11
    if-lt v0, v2, :cond_4b

    add-int v3, v2, v0

    .line 413
    div-int/lit8 v3, v3, 0x2

    add-int/lit8 v4, v3, 0x1

    .line 414
    iget-object v5, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_2e

    iget-object v5, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_32

    :cond_2e
    invoke-virtual {p0}, Ltextwarrior/common/Document;->getTextLength()I

    move-result v5

    .line 415
    :goto_32
    iget-object v6, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-lt p1, v6, :cond_43

    if-ge p1, v5, :cond_43

    return v3

    :cond_43
    if-lt p1, v5, :cond_47

    move v2, v4

    goto :goto_11

    :cond_47
    add-int/lit8 v3, v3, -0x1

    move v0, v3

    goto :goto_11

    :cond_4b
    return v1
.end method

.method public getRow(I)Ljava/lang/String;
    .registers 4

    .line 348
    invoke-virtual {p0, p1}, Ltextwarrior/common/Document;->getRowSize(I)I

    move-result v0

    if-nez v0, :cond_c

    .line 351
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1}, Ljava/lang/String;-><init>()V

    return-object p1

    .line 354
    :cond_c
    iget-object v1, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 355
    invoke-virtual {p0, p1, v0}, Ltextwarrior/common/Document;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRowCount()I
    .registers 2

    .line 380
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getRowOffset(I)I
    .registers 3

    .line 387
    invoke-virtual {p0, p1}, Ltextwarrior/common/Document;->isInvalidRow(I)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, -0x1

    return p1

    .line 392
    :cond_8
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getRowSize(I)I
    .registers 4

    .line 361
    invoke-virtual {p0, p1}, Ltextwarrior/common/Document;->isInvalidRow(I)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return p1

    .line 366
    :cond_8
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-eq p1, v0, :cond_2e

    .line 368
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_2c
    sub-int/2addr v0, p1

    return v0

    .line 373
    :cond_2e
    invoke-virtual {p0}, Ltextwarrior/common/Document;->getTextLength()I

    move-result v0

    iget-object v1, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_2c
.end method

.method public declared-synchronized insert([CIJZ)V
    .registers 6

    monitor-enter p0

    .line 100
    :try_start_1
    invoke-super/range {p0 .. p5}, Ltextwarrior/common/TextBuffer;->insert([CIJZ)V

    .line 102
    invoke-virtual {p0, p2}, Ltextwarrior/common/Document;->findRowNumber(I)I

    move-result p3

    .line 103
    array-length p4, p1

    add-int/2addr p2, p4

    invoke-direct {p0, p2}, Ltextwarrior/common/Document;->findNextLineFrom(I)I

    move-result p2

    .line 104
    array-length p1, p1

    invoke-direct {p0, p3, p2, p1}, Ltextwarrior/common/Document;->updateWordWrapAfterEdit(III)V
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    .line 105
    monitor-exit p0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected isInvalidRow(I)Z
    .registers 3

    if-ltz p1, :cond_d

    .line 437
    iget-object v0, p0, Ltextwarrior/common/Document;->_rowTable:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p1, 0x1

    :goto_e
    return p1
.end method

.method public isWordWrap()Z
    .registers 2

    .line 83
    iget-boolean v0, p0, Ltextwarrior/common/Document;->_isWordWrap:Z

    return v0
.end method

.method public setMetrics(Ltextwarrior/common/Document$TextFieldMetrics;)V
    .registers 2

    .line 60
    iput-object p1, p0, Ltextwarrior/common/Document;->_metrics:Ltextwarrior/common/Document$TextFieldMetrics;

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .registers 8

    .line 40
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 41
    invoke-static {v0}, Ltextwarrior/common/TextBuffer;->memoryNeeded(I)I

    move-result v1

    new-array v1, v1, [C

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v0, :cond_21

    .line 44
    invoke-interface {p1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    aput-char v4, v1, v3

    .line 45
    invoke-interface {p1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_1e

    add-int/lit8 v2, v2, 0x1

    :cond_1e
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 48
    :cond_21
    invoke-virtual {p0, v1, v0, v2}, Ltextwarrior/common/Document;->setBuffer([CII)V

    return-void
.end method

.method public setWordWrap(Z)V
    .registers 3

    if-eqz p1, :cond_d

    .line 69
    iget-boolean v0, p0, Ltextwarrior/common/Document;->_isWordWrap:Z

    if-nez v0, :cond_d

    const/4 p1, 0x1

    .line 71
    iput-boolean p1, p0, Ltextwarrior/common/Document;->_isWordWrap:Z

    .line 72
    invoke-virtual {p0}, Ltextwarrior/common/Document;->analyzeWordWrap()V

    goto :goto_19

    :cond_d
    if-nez p1, :cond_19

    .line 74
    iget-boolean p1, p0, Ltextwarrior/common/Document;->_isWordWrap:Z

    if-eqz p1, :cond_19

    const/4 p1, 0x0

    .line 76
    iput-boolean p1, p0, Ltextwarrior/common/Document;->_isWordWrap:Z

    .line 77
    invoke-virtual {p0}, Ltextwarrior/common/Document;->analyzeWordWrap()V

    :cond_19
    :goto_19
    return-void
.end method

.method declared-synchronized shiftGapStart(I)V
    .registers 4

    monitor-enter p0

    .line 117
    :try_start_1
    invoke-super {p0, p1}, Ltextwarrior/common/TextBuffer;->shiftGapStart(I)V

    if-eqz p1, :cond_1b

    if-lez p1, :cond_c

    .line 122
    iget v0, p0, Ltextwarrior/common/Document;->_gapStartIndex:I

    sub-int/2addr v0, p1

    goto :goto_e

    .line 123
    :cond_c
    iget v0, p0, Ltextwarrior/common/Document;->_gapStartIndex:I

    .line 124
    :goto_e
    invoke-virtual {p0, v0}, Ltextwarrior/common/Document;->findRowNumber(I)I

    move-result v0

    .line 125
    iget v1, p0, Ltextwarrior/common/Document;->_gapStartIndex:I

    invoke-direct {p0, v1}, Ltextwarrior/common/Document;->findNextLineFrom(I)I

    move-result v1

    .line 126
    invoke-direct {p0, v0, v1, p1}, Ltextwarrior/common/Document;->updateWordWrapAfterEdit(III)V
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1d

    .line 128
    :cond_1b
    monitor-exit p0

    return-void

    :catchall_1d
    move-exception p1

    monitor-exit p0

    throw p1
.end method

###### Class textwarrior.common.Document.TextFieldMetrics (textwarrior.common.Document$TextFieldMetrics)
.class public interface abstract Ltextwarrior/common/Document$TextFieldMetrics;
.super Ljava/lang/Object;
.source "Document.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/Document;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "TextFieldMetrics"
.end annotation


# virtual methods
.method public abstract getAdvance(C)I
.end method

.method public abstract getRowWidth()I
.end method
