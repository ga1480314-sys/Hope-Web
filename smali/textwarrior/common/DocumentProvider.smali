###### Class textwarrior.common.DocumentProvider (textwarrior.common.DocumentProvider)
.class public Ltextwarrior/common/DocumentProvider;
.super Ljava/lang/Object;
.source "DocumentProvider.java"

# interfaces
.implements Ljava/lang/CharSequence;


# instance fields
.field private _currIndex:I

.field private final _theText:Ltextwarrior/common/Document;


# direct methods
.method public constructor <init>(Ltextwarrior/common/Document$TextFieldMetrics;)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Ltextwarrior/common/DocumentProvider;->_currIndex:I

    .line 33
    new-instance v0, Ltextwarrior/common/Document;

    invoke-direct {v0, p1}, Ltextwarrior/common/Document;-><init>(Ltextwarrior/common/Document$TextFieldMetrics;)V

    iput-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    return-void
.end method

.method public constructor <init>(Ltextwarrior/common/Document;)V
    .registers 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Ltextwarrior/common/DocumentProvider;->_currIndex:I

    .line 38
    iput-object p1, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    return-void
.end method

.method public constructor <init>(Ltextwarrior/common/DocumentProvider;)V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput v0, p0, Ltextwarrior/common/DocumentProvider;->_currIndex:I

    .line 43
    iget-object p1, p1, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    iput-object p1, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    return-void
.end method


# virtual methods
.method public analyzeWordWrap()V
    .registers 2

    .line 295
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->analyzeWordWrap()V

    return-void
.end method

.method public beginBatchEdit()V
    .registers 2

    .line 211
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->beginBatchEdit()V

    return-void
.end method

.method public canRedo()Z
    .registers 2

    .line 303
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->canRedo()Z

    move-result v0

    return v0
.end method

.method public canUndo()Z
    .registers 2

    .line 299
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->canUndo()Z

    move-result v0

    return v0
.end method

.method public charAt(I)C
    .registers 3

    .line 60
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->isValid(I)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 61
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->charAt(I)C

    move-result p1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method public clearSpans()V
    .registers 2

    .line 251
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->clearSpans()V

    return-void
.end method

.method public deleteAt(IIJ)V
    .registers 12

    .line 192
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->isValid(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    if-gtz p2, :cond_b

    goto :goto_1e

    .line 195
    :cond_b
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->getTextLength()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 196
    iget-object v1, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    const/4 v6, 0x1

    move v2, p1

    move-wide v4, p3

    invoke-virtual/range {v1 .. v6}, Ltextwarrior/common/Document;->delete(IIJZ)V

    :cond_1e
    :goto_1e
    return-void
.end method

.method public deleteAt(IJ)V
    .registers 11

    .line 180
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->isValid(I)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 183
    :cond_9
    iget-object v1, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    const/4 v3, 0x1

    const/4 v6, 0x1

    move v2, p1

    move-wide v4, p2

    invoke-virtual/range {v1 .. v6}, Ltextwarrior/common/Document;->delete(IIJZ)V

    return-void
.end method

.method public docLength()I
    .registers 2

    .line 241
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->getTextLength()I

    move-result v0

    return v0
.end method

.method public endBatchEdit()V
    .registers 2

    .line 219
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->endBatchEdit()V

    return-void
.end method

.method public findLineNumber(I)I
    .registers 3

    .line 84
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->findLineNumber(I)I

    move-result p1

    return p1
.end method

.method public findRowNumber(I)I
    .registers 3

    .line 76
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->findRowNumber(I)I

    move-result p1

    return p1
.end method

.method public getLineOffset(I)I
    .registers 3

    .line 100
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->getLineOffset(I)I

    move-result p1

    return p1
.end method

.method public getRow(I)Ljava/lang/String;
    .registers 3

    .line 69
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->getRow(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRowCount()I
    .registers 2

    .line 226
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->getRowCount()I

    move-result v0

    return v0
.end method

.method public getRowOffset(I)I
    .registers 3

    .line 91
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->getRowOffset(I)I

    move-result p1

    return p1
.end method

.method public getRowSize(I)I
    .registers 3

    .line 233
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->getRowSize(I)I

    move-result p1

    return p1
.end method

.method public getSpans()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ltextwarrior/common/Pair;",
            ">;"
        }
    .end annotation

    .line 258
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->getSpans()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public hasNext()Z
    .registers 3

    .line 122
    iget v0, p0, Ltextwarrior/common/DocumentProvider;->_currIndex:I

    if-ltz v0, :cond_e

    iget-object v1, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    .line 123
    invoke-virtual {v1}, Ltextwarrior/common/Document;->getTextLength()I

    move-result v1

    if-ge v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public insert(ILjava/lang/CharSequence;)V
    .registers 9

    .line 173
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    const/4 v1, 0x1

    new-array v1, v1, [C

    const/4 v2, 0x0

    invoke-interface {p2, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p2

    aput-char p2, v1, v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    const/4 v5, 0x1

    move v2, p1

    invoke-virtual/range {v0 .. v5}, Ltextwarrior/common/Document;->insert([CIJZ)V

    return-void
.end method

.method public insertBefore(CIJ)V
    .registers 12

    .line 148
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p2}, Ltextwarrior/common/Document;->isValid(I)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x1

    new-array v2, v0, [C

    const/4 v0, 0x0

    aput-char p1, v2, v0

    .line 154
    iget-object v1, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    const/4 v6, 0x1

    move v3, p2

    move-wide v4, p3

    invoke-virtual/range {v1 .. v6}, Ltextwarrior/common/Document;->insert([CIJZ)V

    return-void
.end method

.method public insertBefore([CIJ)V
    .registers 12

    .line 164
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p2}, Ltextwarrior/common/Document;->isValid(I)Z

    move-result v0

    if-eqz v0, :cond_15

    array-length v0, p1

    if-nez v0, :cond_c

    goto :goto_15

    .line 168
    :cond_c
    iget-object v1, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    const/4 v6, 0x1

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-virtual/range {v1 .. v6}, Ltextwarrior/common/Document;->insert([CIJZ)V

    :cond_15
    :goto_15
    return-void
.end method

.method public isBatchEdit()Z
    .registers 2

    .line 203
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->isBatchEdit()Z

    move-result v0

    return v0
.end method

.method public isWordWrap()Z
    .registers 2

    .line 287
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->isWordWrap()Z

    move-result v0

    return v0
.end method

.method public length()I
    .registers 2

    .line 50
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->length()I

    move-result v0

    return v0
.end method

.method public next()C
    .registers 3

    .line 135
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    iget v1, p0, Ltextwarrior/common/DocumentProvider;->_currIndex:I

    invoke-virtual {v0, v1}, Ltextwarrior/common/Document;->charAt(I)C

    move-result v0

    .line 136
    iget v1, p0, Ltextwarrior/common/DocumentProvider;->_currIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ltextwarrior/common/DocumentProvider;->_currIndex:I

    return v0
.end method

.method public redo()I
    .registers 2

    .line 311
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->redo()I

    move-result v0

    return v0
.end method

.method public seekChar(I)I
    .registers 3

    .line 112
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->isValid(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 113
    iput p1, p0, Ltextwarrior/common/DocumentProvider;->_currIndex:I

    goto :goto_e

    :cond_b
    const/4 p1, -0x1

    .line 116
    iput p1, p0, Ltextwarrior/common/DocumentProvider;->_currIndex:I

    .line 118
    :goto_e
    iget p1, p0, Ltextwarrior/common/DocumentProvider;->_currIndex:I

    return p1
.end method

.method public setMetrics(Ltextwarrior/common/Document$TextFieldMetrics;)V
    .registers 3

    .line 274
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->setMetrics(Ltextwarrior/common/Document$TextFieldMetrics;)V

    return-void
.end method

.method public setSpans(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ltextwarrior/common/Pair;",
            ">;)V"
        }
    .end annotation

    .line 270
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->setSpans(Ljava/util/List;)V

    return-void
.end method

.method public setWordWrap(Z)V
    .registers 3

    .line 283
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->setWordWrap(Z)V

    return-void
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .registers 4

    .line 56
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0, p1, p2}, Ltextwarrior/common/Document;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 318
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public undo()I
    .registers 2

    .line 307
    iget-object v0, p0, Ltextwarrior/common/DocumentProvider;->_theText:Ltextwarrior/common/Document;

    invoke-virtual {v0}, Ltextwarrior/common/Document;->undo()I

    move-result v0

    return v0
.end method
