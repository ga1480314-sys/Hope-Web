###### Class textwarrior.common.TextBuffer (textwarrior.common.TextBuffer)
.class public Ltextwarrior/common/TextBuffer;
.super Ljava/lang/Object;
.source "TextBuffer.java"

# interfaces
.implements Ljava/lang/CharSequence;


# static fields
.field protected static final MIN_GAP_SIZE:I = 0x32


# instance fields
.field private _allocMultiplier:I

.field private _cache:Ltextwarrior/common/TextBufferCache;

.field protected _contents:[C

.field protected _gapEndIndex:I

.field protected _gapStartIndex:I

.field protected _lineCount:I

.field protected _spans:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ltextwarrior/common/Pair;",
            ">;"
        }
    .end annotation
.end field

.field private _undoStack:Ltextwarrior/common/UndoStack;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x33

    new-array v0, v0, [C

    .line 42
    iput-object v0, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    const v1, 0xffff

    const/16 v2, 0x32

    aput-char v1, v0, v2

    const/4 v0, 0x1

    .line 44
    iput v0, p0, Ltextwarrior/common/TextBuffer;->_allocMultiplier:I

    const/4 v1, 0x0

    .line 45
    iput v1, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    .line 46
    iput v2, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    .line 47
    iput v0, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I

    .line 48
    new-instance v0, Ltextwarrior/common/TextBufferCache;

    invoke-direct {v0}, Ltextwarrior/common/TextBufferCache;-><init>()V

    iput-object v0, p0, Ltextwarrior/common/TextBuffer;->_cache:Ltextwarrior/common/TextBufferCache;

    .line 49
    new-instance v0, Ltextwarrior/common/UndoStack;

    invoke-direct {v0, p0}, Ltextwarrior/common/UndoStack;-><init>(Ltextwarrior/common/TextBuffer;)V

    iput-object v0, p0, Ltextwarrior/common/TextBuffer;->_undoStack:Ltextwarrior/common/UndoStack;

    return-void
.end method

.method private countNewlines(II)I
    .registers 7

    const/4 v0, 0x0

    move v1, p1

    :goto_2
    add-int v2, p1, p2

    if-ge v1, v2, :cond_13

    .line 457
    iget-object v2, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    aget-char v2, v2, v1

    const/16 v3, 0xa

    if-ne v2, v3, :cond_10

    add-int/lit8 v0, v0, 0x1

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_13
    return v0
.end method

.method private findCharOffset(III)I
    .registers 6

    .line 147
    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->logicalToRealIndex(I)I

    move-result v0

    .line 149
    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->isValid(I)Z

    move-result p3

    const-string v1, "findCharOffsetBackward: Invalid startingOffset given"

    invoke-static {p3, v1}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    :cond_d
    :goto_d
    if-ge p2, p1, :cond_25

    .line 152
    iget-object p3, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    array-length v1, p3

    if-ge v0, v1, :cond_25

    .line 153
    aget-char p3, p3, v0

    const/16 v1, 0xa

    if-ne p3, v1, :cond_1c

    add-int/lit8 p2, p2, 0x1

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    .line 159
    iget p3, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    if-ne v0, p3, :cond_d

    .line 160
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    goto :goto_d

    :cond_25
    if-eq p2, p1, :cond_29

    const/4 p1, -0x1

    return p1

    .line 167
    :cond_29
    invoke-virtual {p0, v0}, Ltextwarrior/common/TextBuffer;->realToLogicalIndex(I)I

    move-result p1

    return p1
.end method

.method private findCharOffsetBackward(III)I
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 178
    :cond_4
    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->isValid(I)Z

    move-result v1

    const-string v2, "findCharOffsetBackward: Invalid startOffset given"

    invoke-static {v1, v2}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    .line 182
    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->logicalToRealIndex(I)I

    move-result p3

    :cond_11
    :goto_11
    add-int/lit8 v1, p1, -0x1

    const/4 v2, -0x1

    if-le p2, v1, :cond_2a

    if-ltz p3, :cond_2a

    .line 185
    iget v1, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    if-ne p3, v1, :cond_1e

    .line 186
    iget p3, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    :cond_1e
    add-int/2addr p3, v2

    .line 190
    iget-object v1, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    aget-char v1, v1, p3

    const/16 v2, 0xa

    if-ne v1, v2, :cond_11

    add-int/lit8 p2, p2, -0x1

    goto :goto_11

    :cond_2a
    if-ltz p3, :cond_33

    .line 199
    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->realToLogicalIndex(I)I

    move-result p1

    add-int/lit8 v2, p1, 0x1

    goto :goto_38

    :cond_33
    const-string p1, "findCharOffsetBackward: Invalid cache entry or line arguments"

    .line 203
    invoke-static {v0, p1}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    :goto_38
    return v2
.end method

.method public static memoryNeeded(I)I
    .registers 5

    add-int/lit8 p0, p0, 0x32

    add-int/lit8 p0, p0, 0x1

    int-to-long v0, p0

    const-wide/32 v2, 0x7fffffff

    cmp-long p0, v0, v2

    if-gez p0, :cond_e

    long-to-int p0, v0

    return p0

    :cond_e
    const/4 p0, -0x1

    return p0
.end method


# virtual methods
.method public beginBatchEdit()V
    .registers 2

    .line 605
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_undoStack:Ltextwarrior/common/UndoStack;

    invoke-virtual {v0}, Ltextwarrior/common/UndoStack;->beginBatchEdit()V

    return-void
.end method

.method public canRedo()Z
    .registers 2

    .line 621
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_undoStack:Ltextwarrior/common/UndoStack;

    invoke-virtual {v0}, Ltextwarrior/common/UndoStack;->canRedo()Z

    move-result v0

    return v0
.end method

.method public canUndo()Z
    .registers 2

    .line 617
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_undoStack:Ltextwarrior/common/UndoStack;

    invoke-virtual {v0}, Ltextwarrior/common/UndoStack;->canUndo()Z

    move-result v0

    return v0
.end method

.method public declared-synchronized charAt(I)C
    .registers 3

    monitor-enter p0

    .line 313
    :try_start_1
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->logicalToRealIndex(I)I

    move-result p1

    aget-char p1, v0, p1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    monitor-exit p0

    return p1

    :catchall_b
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public clearSpans()V
    .registers 4

    .line 573
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Ltextwarrior/common/TextBuffer;->_spans:Ljava/util/List;

    .line 574
    new-instance v1, Ltextwarrior/common/Pair;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public declared-synchronized delete(IIJZ)V
    .registers 6

    monitor-enter p0

    if-eqz p5, :cond_8

    .line 408
    :try_start_3
    iget-object p5, p0, Ltextwarrior/common/TextBuffer;->_undoStack:Ltextwarrior/common/UndoStack;

    invoke-virtual {p5, p1, p2, p3, p4}, Ltextwarrior/common/UndoStack;->captureDelete(IIJ)V

    :cond_8
    add-int p3, p1, p2

    .line 414
    iget p4, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    if-eq p3, p4, :cond_20

    .line 415
    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->isBeforeGap(I)Z

    move-result p4

    if-eqz p4, :cond_18

    .line 416
    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->shiftGapLeft(I)V

    goto :goto_20

    .line 419
    :cond_18
    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->gapSize()I

    move-result p4

    add-int/2addr p3, p4

    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->shiftGapRight(I)V

    :cond_20
    :goto_20
    const/4 p3, 0x0

    :goto_21
    if-ge p3, p2, :cond_3a

    .line 425
    iget p4, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    add-int/lit8 p4, p4, -0x1

    iput p4, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    .line 426
    iget-object p5, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    aget-char p4, p5, p4

    const/16 p5, 0xa

    if-ne p4, p5, :cond_37

    .line 427
    iget p4, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I

    add-int/lit8 p4, p4, -0x1

    iput p4, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I

    :cond_37
    add-int/lit8 p3, p3, 0x1

    goto :goto_21

    .line 431
    :cond_3a
    iget-object p2, p0, Ltextwarrior/common/TextBuffer;->_cache:Ltextwarrior/common/TextBufferCache;

    invoke-virtual {p2, p1}, Ltextwarrior/common/TextBufferCache;->invalidateCache(I)V
    :try_end_3f
    .catchall {:try_start_3 .. :try_end_3f} :catchall_41

    .line 432
    monitor-exit p0

    return-void

    :catchall_41
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public endBatchEdit()V
    .registers 2

    .line 613
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_undoStack:Ltextwarrior/common/UndoStack;

    invoke-virtual {v0}, Ltextwarrior/common/UndoStack;->endBatchEdit()V

    return-void
.end method

.method public declared-synchronized findLineNumber(I)I
    .registers 11

    monitor-enter p0

    .line 217
    :try_start_1
    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->isValid(I)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_71

    const/4 v1, -0x1

    if-nez v0, :cond_a

    .line 218
    monitor-exit p0

    return v1

    .line 221
    :cond_a
    :try_start_a
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_cache:Ltextwarrior/common/TextBufferCache;

    invoke-virtual {v0, p1}, Ltextwarrior/common/TextBufferCache;->getNearestCharOffset(I)Ltextwarrior/common/Pair;

    move-result-object v0

    .line 222
    invoke-virtual {v0}, Ltextwarrior/common/Pair;->getFirst()I

    move-result v2

    .line 223
    invoke-virtual {v0}, Ltextwarrior/common/Pair;->getSecond()I

    move-result v0

    invoke-virtual {p0, v0}, Ltextwarrior/common/TextBuffer;->logicalToRealIndex(I)I

    move-result v0

    .line 224
    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->logicalToRealIndex(I)I

    move-result p1

    const/16 v3, 0xa

    if-le p1, v0, :cond_43

    move v4, v1

    move v5, v4

    :cond_26
    :goto_26
    if-ge v0, p1, :cond_64

    .line 230
    iget-object v6, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    array-length v7, v6

    if-ge v0, v7, :cond_64

    .line 231
    aget-char v6, v6, v0

    if-ne v6, v3, :cond_3a

    add-int/lit8 v2, v2, 0x1

    .line 234
    invoke-virtual {p0, v0}, Ltextwarrior/common/TextBuffer;->realToLogicalIndex(I)I

    move-result v4

    add-int/lit8 v5, v4, 0x1

    move v4, v2

    :cond_3a
    add-int/lit8 v0, v0, 0x1

    .line 239
    iget v6, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    if-ne v0, v6, :cond_26

    .line 240
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    goto :goto_26

    :cond_43
    move v4, v1

    move v5, v4

    if-ge p1, v0, :cond_64

    :cond_47
    :goto_47
    if-le v0, p1, :cond_64

    if-lez v0, :cond_64

    .line 248
    iget v6, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    if-ne v0, v6, :cond_51

    .line 249
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    :cond_51
    add-int/2addr v0, v1

    .line 253
    iget-object v6, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    aget-char v6, v6, v0

    if-ne v6, v3, :cond_47

    .line 255
    invoke-virtual {p0, v0}, Ltextwarrior/common/TextBuffer;->realToLogicalIndex(I)I

    move-result v4

    add-int/lit8 v5, v4, 0x1

    add-int/lit8 v4, v2, -0x1

    move v8, v4

    move v4, v2

    move v2, v8

    goto :goto_47

    :cond_64
    if-ne v0, p1, :cond_6f

    if-eq v4, v1, :cond_6d

    .line 265
    iget-object p1, p0, Ltextwarrior/common/TextBuffer;->_cache:Ltextwarrior/common/TextBufferCache;

    invoke-virtual {p1, v4, v5}, Ltextwarrior/common/TextBufferCache;->updateEntry(II)V
    :try_end_6d
    .catchall {:try_start_a .. :try_end_6d} :catchall_71

    .line 267
    :cond_6d
    monitor-exit p0

    return v2

    .line 270
    :cond_6f
    monitor-exit p0

    return v1

    :catchall_71
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected final gapSize()I
    .registers 3

    .line 547
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    iget v1, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    sub-int/2addr v0, v1

    return v0
.end method

.method gapSubSequence(I)[C
    .registers 6

    .line 352
    new-array v0, p1, [C

    const/4 v1, 0x0

    :goto_3
    if-ge v1, p1, :cond_11

    .line 355
    iget-object v2, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    iget v3, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    add-int/2addr v3, v1

    aget-char v2, v2, v3

    aput-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_11
    return-object v0
.end method

.method public declared-synchronized getLine(I)Ljava/lang/String;
    .registers 3

    monitor-enter p0

    .line 96
    :try_start_1
    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->getLineOffset(I)I

    move-result v0

    if-gez v0, :cond_e

    .line 99
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1}, Ljava/lang/String;-><init>()V
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_1c

    monitor-exit p0

    return-object p1

    .line 101
    :cond_e
    :try_start_e
    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->getLineSize(I)I

    move-result p1

    .line 103
    invoke-virtual {p0, v0, p1}, Ltextwarrior/common/TextBuffer;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_1c

    monitor-exit p0

    return-object p1

    :catchall_1c
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getLineCount()I
    .registers 2

    monitor-enter p0

    .line 539
    :try_start_1
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getLineOffset(I)I
    .registers 4

    monitor-enter p0

    if-gez p1, :cond_6

    .line 115
    monitor-exit p0

    const/4 p1, -0x1

    return p1

    .line 119
    :cond_6
    :try_start_6
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_cache:Ltextwarrior/common/TextBufferCache;

    invoke-virtual {v0, p1}, Ltextwarrior/common/TextBufferCache;->getNearestLine(I)Ltextwarrior/common/Pair;

    move-result-object v0

    .line 120
    invoke-virtual {v0}, Ltextwarrior/common/Pair;->getFirst()I

    move-result v1

    .line 121
    invoke-virtual {v0}, Ltextwarrior/common/Pair;->getSecond()I

    move-result v0

    if-le p1, v1, :cond_1b

    .line 125
    invoke-direct {p0, p1, v1, v0}, Ltextwarrior/common/TextBuffer;->findCharOffset(III)I

    move-result v0

    goto :goto_21

    :cond_1b
    if-ge p1, v1, :cond_21

    .line 128
    invoke-direct {p0, p1, v1, v0}, Ltextwarrior/common/TextBuffer;->findCharOffsetBackward(III)I

    move-result v0

    :cond_21
    :goto_21
    if-ltz v0, :cond_28

    .line 136
    iget-object v1, p0, Ltextwarrior/common/TextBuffer;->_cache:Ltextwarrior/common/TextBufferCache;

    invoke-virtual {v1, p1, v0}, Ltextwarrior/common/TextBufferCache;->updateEntry(II)V
    :try_end_28
    .catchall {:try_start_6 .. :try_end_28} :catchall_2a

    .line 139
    :cond_28
    monitor-exit p0

    return v0

    :catchall_2a
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getLineSize(I)I
    .registers 5

    monitor-enter p0

    .line 284
    :try_start_1
    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->getLineOffset(I)I

    move-result p1

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_27

    .line 287
    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->logicalToRealIndex(I)I

    move-result p1

    .line 289
    :cond_d
    :goto_d
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    aget-char v0, v0, p1

    const/16 v2, 0xa

    if-eq v0, v2, :cond_25

    const v2, 0xffff

    if-eq v0, v2, :cond_25

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p1, p1, 0x1

    .line 295
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    if-ne p1, v0, :cond_d

    .line 296
    iget p1, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_29

    goto :goto_d

    :cond_25
    add-int/lit8 v1, v1, 0x1

    .line 302
    :cond_27
    monitor-exit p0

    return v1

    :catchall_29
    move-exception p1

    monitor-exit p0

    throw p1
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

    .line 578
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_spans:Ljava/util/List;

    return-object v0
.end method

.method public final declared-synchronized getTextLength()I
    .registers 3

    monitor-enter p0

    .line 535
    :try_start_1
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    array-length v0, v0

    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->gapSize()I

    move-result v1
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_b

    sub-int/2addr v0, v1

    monitor-exit p0

    return v0

    :catchall_b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected growBufferBy(I)V
    .registers 6

    .line 511
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_allocMultiplier:I

    mul-int/lit8 v0, v0, 0x32

    add-int/2addr p1, v0

    .line 512
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    array-length v0, v0

    add-int/2addr v0, p1

    new-array v0, v0, [C

    const/4 v1, 0x0

    .line 514
    :goto_c
    iget v2, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    if-ge v1, v2, :cond_19

    .line 515
    iget-object v2, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    aget-char v2, v2, v1

    aput-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 519
    :cond_19
    iget v1, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    .line 520
    :goto_1b
    iget-object v2, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    array-length v3, v2

    if-ge v1, v3, :cond_29

    add-int v3, v1, p1

    .line 521
    aget-char v2, v2, v1

    aput-char v2, v0, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 525
    :cond_29
    iget v1, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    add-int/2addr v1, p1

    iput v1, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    .line 526
    iput-object v0, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    .line 527
    iget p1, p0, Ltextwarrior/common/TextBuffer;->_allocMultiplier:I

    shl-int/lit8 p1, p1, 0x1

    iput p1, p0, Ltextwarrior/common/TextBuffer;->_allocMultiplier:I

    return-void
.end method

.method protected initGap(I)V
    .registers 6

    .line 492
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v2, v1, -0x1

    const v3, 0xffff

    .line 493
    aput-char v3, v0, v1

    add-int/lit8 p1, p1, -0x1

    :goto_e
    if-ltz p1, :cond_1d

    .line 496
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    add-int/lit8 v1, v2, -0x1

    add-int/lit8 v3, p1, -0x1

    aget-char p1, v0, p1

    aput-char p1, v0, v2

    move v2, v1

    move p1, v3

    goto :goto_e

    :cond_1d
    const/4 p1, 0x0

    .line 498
    iput p1, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    add-int/lit8 v2, v2, 0x1

    .line 499
    iput v2, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    return-void
.end method

.method public declared-synchronized insert([CIJZ)V
    .registers 7

    monitor-enter p0

    if-eqz p5, :cond_9

    .line 369
    :try_start_3
    iget-object p5, p0, Ltextwarrior/common/TextBuffer;->_undoStack:Ltextwarrior/common/UndoStack;

    array-length v0, p1

    invoke-virtual {p5, p2, v0, p3, p4}, Ltextwarrior/common/UndoStack;->captureInsert(IIJ)V

    .line 372
    :cond_9
    invoke-virtual {p0, p2}, Ltextwarrior/common/TextBuffer;->logicalToRealIndex(I)I

    move-result p3

    .line 375
    iget p4, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    if-eq p3, p4, :cond_1e

    .line 376
    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->isBeforeGap(I)Z

    move-result p4

    if-eqz p4, :cond_1b

    .line 377
    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->shiftGapLeft(I)V

    goto :goto_1e

    .line 380
    :cond_1b
    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->shiftGapRight(I)V

    .line 384
    :cond_1e
    :goto_1e
    array-length p3, p1

    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->gapSize()I

    move-result p4

    if-lt p3, p4, :cond_2e

    .line 385
    array-length p3, p1

    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->gapSize()I

    move-result p4

    sub-int/2addr p3, p4

    invoke-virtual {p0, p3}, Ltextwarrior/common/TextBuffer;->growBufferBy(I)V

    :cond_2e
    const/4 p3, 0x0

    .line 388
    :goto_2f
    array-length p4, p1

    if-ge p3, p4, :cond_4b

    .line 389
    aget-char p4, p1, p3

    const/16 p5, 0xa

    if-ne p4, p5, :cond_3e

    .line 390
    iget p5, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I

    add-int/lit8 p5, p5, 0x1

    iput p5, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I

    .line 392
    :cond_3e
    iget-object p5, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    iget v0, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    aput-char p4, p5, v0

    add-int/lit8 v0, v0, 0x1

    .line 393
    iput v0, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    add-int/lit8 p3, p3, 0x1

    goto :goto_2f

    .line 396
    :cond_4b
    iget-object p1, p0, Ltextwarrior/common/TextBuffer;->_cache:Ltextwarrior/common/TextBufferCache;

    invoke-virtual {p1, p2}, Ltextwarrior/common/TextBufferCache;->invalidateCache(I)V
    :try_end_50
    .catchall {:try_start_3 .. :try_end_50} :catchall_52

    .line 397
    monitor-exit p0

    return-void

    :catchall_52
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public isBatchEdit()Z
    .registers 2

    .line 597
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_undoStack:Ltextwarrior/common/UndoStack;

    invoke-virtual {v0}, Ltextwarrior/common/UndoStack;->isBatchEdit()Z

    move-result v0

    return v0
.end method

.method protected final isBeforeGap(I)Z
    .registers 3

    .line 569
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    if-ge p1, v0, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    return p1
.end method

.method public final declared-synchronized isValid(I)Z
    .registers 3

    monitor-enter p0

    if-ltz p1, :cond_e

    .line 543
    :try_start_3
    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->getTextLength()I

    move-result v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_b

    if-ge p1, v0, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :catchall_b
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_e
    const/4 p1, 0x0

    :goto_f
    monitor-exit p0

    return p1
.end method

.method public length()I
    .registers 2

    .line 22
    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->getTextLength()I

    move-result v0

    return v0
.end method

.method protected final logicalToRealIndex(I)I
    .registers 3

    .line 551
    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->isBeforeGap(I)Z

    move-result v0

    if-eqz v0, :cond_7

    return p1

    .line 555
    :cond_7
    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->gapSize()I

    move-result v0

    add-int/2addr p1, v0

    return p1
.end method

.method protected final realToLogicalIndex(I)I
    .registers 3

    .line 560
    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->isBeforeGap(I)Z

    move-result v0

    if-eqz v0, :cond_7

    return p1

    .line 564
    :cond_7
    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->gapSize()I

    move-result v0

    sub-int/2addr p1, v0

    return p1
.end method

.method public redo()I
    .registers 2

    .line 629
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_undoStack:Ltextwarrior/common/UndoStack;

    invoke-virtual {v0}, Ltextwarrior/common/UndoStack;->redo()I

    move-result v0

    return v0
.end method

.method public declared-synchronized setBuffer([C)V
    .registers 7

    monitor-enter p0

    .line 80
    :try_start_1
    array-length v0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v0, :cond_11

    .line 82
    aget-char v3, p1, v2

    const/16 v4, 0xa

    if-ne v3, v4, :cond_e

    add-int/lit8 v1, v1, 0x1

    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 85
    :cond_11
    invoke-virtual {p0, p1, v0, v1}, Ltextwarrior/common/TextBuffer;->setBuffer([CII)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 86
    monitor-exit p0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setBuffer([CII)V
    .registers 4

    monitor-enter p0

    .line 72
    :try_start_1
    iput-object p1, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    .line 73
    invoke-virtual {p0, p2}, Ltextwarrior/common/TextBuffer;->initGap(I)V

    .line 74
    iput p3, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I

    const/4 p1, 0x1

    .line 75
    iput p1, p0, Ltextwarrior/common/TextBuffer;->_allocMultiplier:I
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 76
    monitor-exit p0

    return-void

    :catchall_d
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setSpans(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ltextwarrior/common/Pair;",
            ">;)V"
        }
    .end annotation

    .line 590
    iput-object p1, p0, Ltextwarrior/common/TextBuffer;->_spans:Ljava/util/List;

    return-void
.end method

.method protected final shiftGapLeft(I)V
    .registers 5

    .line 469
    :goto_0
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    if-le v0, p1, :cond_15

    .line 470
    iget v1, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    add-int/lit8 v0, v0, -0x1

    .line 471
    iput v0, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    .line 472
    iget-object v2, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    aget-char v0, v2, v0

    aput-char v0, v2, v1

    goto :goto_0

    :cond_15
    return-void
.end method

.method protected final shiftGapRight(I)V
    .registers 6

    .line 480
    :goto_0
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    if-ge v0, p1, :cond_15

    .line 481
    iget-object v1, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    iget v2, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    aget-char v3, v1, v0

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    .line 482
    iput v2, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    add-int/lit8 v0, v0, 0x1

    .line 483
    iput v0, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    goto :goto_0

    :cond_15
    return-void
.end method

.method declared-synchronized shiftGapStart(I)V
    .registers 5

    monitor-enter p0

    if-ltz p1, :cond_f

    .line 443
    :try_start_3
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I

    iget v1, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    invoke-direct {p0, v1, p1}, Ltextwarrior/common/TextBuffer;->countNewlines(II)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I

    goto :goto_1c

    .line 446
    :cond_f
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I

    iget v1, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    add-int/2addr v1, p1

    neg-int v2, p1

    invoke-direct {p0, v1, v2}, Ltextwarrior/common/TextBuffer;->countNewlines(II)I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Ltextwarrior/common/TextBuffer;->_lineCount:I

    .line 449
    :goto_1c
    iget v0, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    add-int/2addr v0, p1

    iput v0, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    .line 450
    iget-object p1, p0, Ltextwarrior/common/TextBuffer;->_cache:Ltextwarrior/common/TextBufferCache;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ltextwarrior/common/TextBuffer;->realToLogicalIndex(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ltextwarrior/common/TextBufferCache;->invalidateCache(I)V
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_30

    .line 451
    monitor-exit p0

    return-void

    :catchall_30
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized subSequence(II)Ljava/lang/CharSequence;
    .registers 6

    monitor-enter p0

    .line 324
    :try_start_1
    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->isValid(I)Z

    move-result v0

    if-eqz v0, :cond_38

    if-gtz p2, :cond_a

    goto :goto_38

    :cond_a
    add-int v0, p1, p2

    .line 328
    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->getTextLength()I

    move-result v1

    if-le v0, v1, :cond_17

    .line 329
    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->getTextLength()I

    move-result p2

    sub-int/2addr p2, p1

    .line 331
    :cond_17
    invoke-virtual {p0, p1}, Ltextwarrior/common/TextBuffer;->logicalToRealIndex(I)I

    move-result p1

    .line 332
    new-array v0, p2, [C

    const/4 v1, 0x0

    :goto_1e
    if-ge v1, p2, :cond_31

    .line 335
    iget-object v2, p0, Ltextwarrior/common/TextBuffer;->_contents:[C

    aget-char v2, v2, p1

    aput-char v2, v0, v1

    add-int/lit8 p1, p1, 0x1

    .line 338
    iget v2, p0, Ltextwarrior/common/TextBuffer;->_gapStartIndex:I

    if-ne p1, v2, :cond_2e

    .line 339
    iget p1, p0, Ltextwarrior/common/TextBuffer;->_gapEndIndex:I

    :cond_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    .line 343
    :cond_31
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V
    :try_end_36
    .catchall {:try_start_1 .. :try_end_36} :catchall_3f

    monitor-exit p0

    return-object p1

    .line 325
    :cond_38
    :goto_38
    :try_start_38
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1}, Ljava/lang/String;-><init>()V
    :try_end_3d
    .catchall {:try_start_38 .. :try_end_3d} :catchall_3f

    monitor-exit p0

    return-object p1

    :catchall_3f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 636
    invoke-virtual {p0}, Ltextwarrior/common/TextBuffer;->getTextLength()I

    move-result v0

    .line 637
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v0, :cond_1c

    .line 639
    invoke-virtual {p0, v2}, Ltextwarrior/common/TextBuffer;->charAt(I)C

    move-result v3

    const v4, 0xffff

    if-ne v3, v4, :cond_16

    goto :goto_1c

    .line 642
    :cond_16
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 644
    :cond_1c
    :goto_1c
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    return-object v0
.end method

.method public undo()I
    .registers 2

    .line 625
    iget-object v0, p0, Ltextwarrior/common/TextBuffer;->_undoStack:Ltextwarrior/common/UndoStack;

    invoke-virtual {v0}, Ltextwarrior/common/UndoStack;->undo()I

    move-result v0

    return v0
.end method
