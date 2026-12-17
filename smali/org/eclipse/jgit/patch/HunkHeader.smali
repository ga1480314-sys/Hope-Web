###### Class org.eclipse.jgit.patch.HunkHeader (org.eclipse.jgit.patch.HunkHeader)
.class public Lorg/eclipse/jgit/patch/HunkHeader;
.super Ljava/lang/Object;
.source "HunkHeader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/patch/HunkHeader$OldImage;
    }
.end annotation


# instance fields
.field private editList:Lorg/eclipse/jgit/diff/EditList;

.field endOffset:I

.field final file:Lorg/eclipse/jgit/patch/FileHeader;

.field nContext:I

.field newLineCount:I

.field newStartLine:I

.field private final old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

.field final startOffset:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/patch/FileHeader;I)V
    .registers 4

    .line 91
    new-instance v0, Lorg/eclipse/jgit/patch/HunkHeader$1;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/patch/HunkHeader$1;-><init>(Lorg/eclipse/jgit/patch/FileHeader;)V

    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/patch/HunkHeader;-><init>(Lorg/eclipse/jgit/patch/FileHeader;ILorg/eclipse/jgit/patch/HunkHeader$OldImage;)V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/patch/FileHeader;ILorg/eclipse/jgit/patch/HunkHeader$OldImage;)V
    .registers 4

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput-object p1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    .line 101
    iput p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    .line 102
    iput-object p3, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/patch/FileHeader;Lorg/eclipse/jgit/diff/EditList;)V
    .registers 4

    .line 106
    iget-object v0, p1, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    array-length v0, v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/patch/HunkHeader;-><init>(Lorg/eclipse/jgit/patch/FileHeader;I)V

    .line 107
    iput-object p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->editList:Lorg/eclipse/jgit/diff/EditList;

    .line 108
    iget p1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    iput p1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->endOffset:I

    const/4 p1, 0x0

    .line 109
    iput p1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    .line 110
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/EditList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 111
    iput p1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newStartLine:I

    .line 112
    iput p1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newLineCount:I

    goto :goto_3b

    .line 114
    :cond_1a
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/diff/EditList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/diff/Edit;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/Edit;->getBeginB()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newStartLine:I

    .line 115
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/EditList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/diff/EditList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/diff/Edit;

    .line 116
    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result p1

    iget p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newStartLine:I

    sub-int/2addr p1, p2

    iput p1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newLineCount:I

    :goto_3b
    return-void
.end method


# virtual methods
.method copyLine(Ljava/lang/StringBuilder;[Ljava/lang/String;[II)V
    .registers 7

    .line 394
    aget-object p2, p2, p4

    .line 395
    aget v0, p3, p4

    const/16 v1, 0xa

    .line 396
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-gez v1, :cond_11

    .line 398
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    goto :goto_13

    :cond_11
    add-int/lit8 v1, v1, 0x1

    .line 401
    :goto_13
    invoke-virtual {p1, p2, v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 402
    aput v1, p3, p4

    return-void
.end method

.method extractFileLines(Ljava/lang/StringBuilder;[Ljava/lang/String;[I)V
    .registers 10

    .line 365
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 366
    iget v1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    .line 367
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    .line 368
    iget v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->endOffset:I

    if-gt v2, v1, :cond_f

    return-void

    :cond_f
    const/4 v2, 0x0

    .line 370
    invoke-virtual {p0, p1, p2, p3, v2}, Lorg/eclipse/jgit/patch/HunkHeader;->copyLine(Ljava/lang/StringBuilder;[Ljava/lang/String;[II)V

    .line 371
    :goto_13
    iget v3, p0, Lorg/eclipse/jgit/patch/HunkHeader;->endOffset:I

    if-lt v1, v3, :cond_18

    goto :goto_33

    .line 372
    :cond_18
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v3

    .line 373
    aget-byte v1, v0, v1

    const/16 v4, 0xa

    const/4 v5, 0x1

    if-eq v1, v4, :cond_3c

    const/16 v4, 0x20

    if-eq v1, v4, :cond_3c

    const/16 v4, 0x2b

    if-eq v1, v4, :cond_38

    const/16 v4, 0x2d

    if-eq v1, v4, :cond_34

    const/16 v4, 0x5c

    if-eq v1, v4, :cond_3c

    :goto_33
    return-void

    .line 381
    :cond_34
    invoke-virtual {p0, p1, p2, p3, v2}, Lorg/eclipse/jgit/patch/HunkHeader;->copyLine(Ljava/lang/StringBuilder;[Ljava/lang/String;[II)V

    goto :goto_42

    .line 384
    :cond_38
    invoke-virtual {p0, p1, p2, p3, v5}, Lorg/eclipse/jgit/patch/HunkHeader;->copyLine(Ljava/lang/StringBuilder;[Ljava/lang/String;[II)V

    goto :goto_42

    .line 377
    :cond_3c
    invoke-virtual {p0, p1, p2, p3, v2}, Lorg/eclipse/jgit/patch/HunkHeader;->copyLine(Ljava/lang/StringBuilder;[Ljava/lang/String;[II)V

    .line 378
    invoke-virtual {p0, p2, p3, v5}, Lorg/eclipse/jgit/patch/HunkHeader;->skipLine([Ljava/lang/String;[II)V

    :goto_42
    move v1, v3

    goto :goto_13
.end method

.method extractFileLines([Ljava/io/OutputStream;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 330
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 331
    iget v1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    .line 332
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v2

    .line 333
    iget v3, p0, Lorg/eclipse/jgit/patch/HunkHeader;->endOffset:I

    if-gt v3, v2, :cond_f

    return-void

    :cond_f
    const/4 v3, 0x0

    .line 340
    aget-object v4, p1, v3

    sub-int v5, v2, v1

    invoke-virtual {v4, v0, v1, v5}, Ljava/io/OutputStream;->write([BII)V

    .line 342
    :goto_17
    iget v1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->endOffset:I

    if-lt v2, v1, :cond_1c

    goto :goto_37

    .line 343
    :cond_1c
    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    .line 344
    aget-byte v4, v0, v2

    const/16 v5, 0xa

    const/4 v6, 0x1

    if-eq v4, v5, :cond_48

    const/16 v5, 0x20

    if-eq v4, v5, :cond_48

    const/16 v5, 0x2b

    if-eq v4, v5, :cond_40

    const/16 v5, 0x2d

    if-eq v4, v5, :cond_38

    const/16 v5, 0x5c

    if-eq v4, v5, :cond_48

    :goto_37
    return-void

    .line 352
    :cond_38
    aget-object v4, p1, v3

    sub-int v5, v1, v2

    invoke-virtual {v4, v0, v2, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_54

    .line 355
    :cond_40
    aget-object v4, p1, v6

    sub-int v5, v1, v2

    invoke-virtual {v4, v0, v2, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_54

    .line 348
    :cond_48
    aget-object v4, p1, v3

    sub-int v5, v1, v2

    invoke-virtual {v4, v0, v2, v5}, Ljava/io/OutputStream;->write([BII)V

    .line 349
    aget-object v4, p1, v6

    invoke-virtual {v4, v0, v2, v5}, Ljava/io/OutputStream;->write([BII)V

    :goto_54
    move v2, v1

    goto :goto_17
.end method

.method public getBuffer()[B
    .registers 2

    .line 135
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    return-object v0
.end method

.method public getEndOffset()I
    .registers 2

    .line 153
    iget v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->endOffset:I

    return v0
.end method

.method public getFileHeader()Lorg/eclipse/jgit/patch/FileHeader;
    .registers 2

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    return-object v0
.end method

.method public getLinesContext()I
    .registers 2

    .line 189
    iget v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    return v0
.end method

.method public getNewLineCount()I
    .registers 2

    .line 180
    iget v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newLineCount:I

    return v0
.end method

.method public getNewStartLine()I
    .registers 2

    .line 171
    iget v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newStartLine:I

    return v0
.end method

.method public getOldImage()Lorg/eclipse/jgit/patch/HunkHeader$OldImage;
    .registers 2

    .line 162
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    return-object v0
.end method

.method public getStartOffset()I
    .registers 2

    .line 144
    iget v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    return v0
.end method

.method parseBody(Lorg/eclipse/jgit/patch/Patch;I)I
    .registers 12

    .line 264
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 265
    iget v1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    .line 267
    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    const/4 v3, 0x0

    iput v3, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    .line 268
    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iput v3, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nAdded:I

    move v2, v1

    :goto_14
    const/4 v4, 0x1

    if-lt v1, p2, :cond_18

    goto :goto_2e

    .line 271
    :cond_18
    aget-byte v5, v0, v1

    const/16 v6, 0xa

    if-eq v5, v6, :cond_135

    const/16 v6, 0x20

    if-eq v5, v6, :cond_135

    const/16 v6, 0x2b

    if-eq v5, v6, :cond_12d

    const/16 v6, 0x2d

    if-eq v5, v6, :cond_125

    const/16 v6, 0x5c

    if-eq v5, v6, :cond_13a

    :goto_2e
    if-ge v2, p2, :cond_59

    .line 293
    iget p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    iget-object v5, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v5, v5, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    add-int/2addr p2, v5

    sub-int/2addr p2, v4

    iget-object v5, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v5, v5, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->lineCount:I

    if-ne p2, v5, :cond_59

    .line 294
    iget p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    iget-object v5, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v5, v5, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nAdded:I

    add-int/2addr p2, v5

    iget v5, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newLineCount:I

    if-ne p2, v5, :cond_59

    .line 295
    sget-object p2, Lorg/eclipse/jgit/patch/Patch;->SIG_FOOTER:[B

    invoke-static {v0, v2, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result p2

    if-ltz p2, :cond_59

    .line 301
    iget-object p1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget p2, p1, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    sub-int/2addr p2, v4

    iput p2, p1, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    return v2

    .line 305
    :cond_59
    iget p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v2, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    add-int/2addr p2, v2

    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v2, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->lineCount:I

    if-ge p2, v2, :cond_8b

    .line 306
    iget-object p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget p2, p2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->lineCount:I

    iget v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    iget-object v5, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v5, v5, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    add-int/2addr v2, v5

    sub-int/2addr p2, v2

    .line 307
    iget v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    .line 308
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->truncatedHunkOldLinesMissing:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    .line 309
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v4, v3

    .line 307
    invoke-static {v5, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, v2, p2}, Lorg/eclipse/jgit/patch/Patch;->error([BILjava/lang/String;)V

    goto/16 :goto_124

    .line 311
    :cond_8b
    iget p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v2, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nAdded:I

    add-int/2addr p2, v2

    iget v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newLineCount:I

    if-ge p2, v2, :cond_b6

    .line 312
    iget p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    iget-object v5, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v5, v5, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nAdded:I

    add-int/2addr p2, v5

    sub-int/2addr v2, p2

    .line 313
    iget p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    .line 314
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->truncatedHunkNewLinesMissing:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    .line 315
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v3

    .line 313
    invoke-static {v5, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, p2, v2}, Lorg/eclipse/jgit/patch/Patch;->error([BILjava/lang/String;)V

    goto :goto_124

    .line 317
    :cond_b6
    iget p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v2, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    add-int/2addr p2, v2

    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v2, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->lineCount:I

    if-gt p2, v2, :cond_ce

    .line 318
    iget p2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v2, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nAdded:I

    add-int/2addr p2, v2

    iget v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newLineCount:I

    if-le p2, v2, :cond_124

    .line 319
    :cond_ce
    new-instance p2, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v2, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->lineCount:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ":"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v5, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newLineCount:I

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 320
    new-instance v5, Ljava/lang/StringBuilder;

    iget v6, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    iget-object v7, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v7, v7, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    add-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 321
    iget v5, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    iget-object v6, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v6, v6, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nAdded:I

    add-int/2addr v5, v6

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 320
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 322
    iget v5, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    .line 323
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->hunkHeaderDoesNotMatchBodyLineCountOf:Ljava/lang/String;

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object p2, v7, v3

    aput-object v2, v7, v4

    .line 322
    invoke-static {v6, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, v5, p2}, Lorg/eclipse/jgit/patch/Patch;->warn([BILjava/lang/String;)V

    :cond_124
    :goto_124
    return v1

    .line 278
    :cond_125
    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v5, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    add-int/2addr v5, v4

    iput v5, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    goto :goto_13a

    .line 282
    :cond_12d
    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v5, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nAdded:I

    add-int/2addr v5, v4

    iput v5, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nAdded:I

    goto :goto_13a

    .line 274
    :cond_135
    iget v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    add-int/2addr v2, v4

    iput v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->nContext:I

    .line 270
    :cond_13a
    :goto_13a
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v2

    move v8, v2

    move v2, v1

    move v1, v8

    goto/16 :goto_14
.end method

.method parseHeader()V
    .registers 7

    .line 247
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 248
    new-instance v1, Lorg/eclipse/jgit/util/MutableInteger;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/MutableInteger;-><init>()V

    .line 249
    iget v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    const/16 v3, 0x20

    invoke-static {v0, v2, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v2

    iput v2, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 250
    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v3, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {v0, v3, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v3

    neg-int v3, v3

    iput v3, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->startLine:I

    .line 251
    iget v2, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    aget-byte v2, v0, v2

    const/4 v3, 0x1

    const/16 v4, 0x2c

    if-ne v2, v4, :cond_33

    .line 252
    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v5, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/2addr v5, v3

    invoke-static {v0, v5, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v5

    iput v5, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->lineCount:I

    goto :goto_37

    .line 254
    :cond_33
    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iput v3, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->lineCount:I

    .line 256
    :goto_37
    iget v2, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/2addr v2, v3

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v2

    iput v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newStartLine:I

    .line 257
    iget v2, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    aget-byte v2, v0, v2

    if-ne v2, v4, :cond_50

    .line 258
    iget v2, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/2addr v2, v3

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newLineCount:I

    goto :goto_52

    .line 260
    :cond_50
    iput v3, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newLineCount:I

    :goto_52
    return-void
.end method

.method skipLine([Ljava/lang/String;[II)V
    .registers 6

    .line 407
    aget-object p1, p1, p3

    const/16 v0, 0xa

    .line 408
    aget v1, p2, p3

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_11

    .line 409
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    goto :goto_13

    :cond_11
    add-int/lit8 p1, v0, 0x1

    :goto_13
    aput p1, p2, p3

    return-void
.end method

.method public toEditList()Lorg/eclipse/jgit/diff/EditList;
    .registers 9

    .line 198
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->editList:Lorg/eclipse/jgit/diff/EditList;

    if-nez v0, :cond_6f

    .line 199
    new-instance v0, Lorg/eclipse/jgit/diff/EditList;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/EditList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->editList:Lorg/eclipse/jgit/diff/EditList;

    .line 200
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 201
    iget v1, p0, Lorg/eclipse/jgit/patch/HunkHeader;->startOffset:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    .line 202
    iget-object v2, p0, Lorg/eclipse/jgit/patch/HunkHeader;->old:Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    iget v2, v2, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->startLine:I

    .line 203
    iget v3, p0, Lorg/eclipse/jgit/patch/HunkHeader;->newStartLine:I

    const/4 v4, 0x0

    move-object v5, v4

    .line 206
    :goto_1d
    iget v6, p0, Lorg/eclipse/jgit/patch/HunkHeader;->endOffset:I

    if-lt v1, v6, :cond_22

    goto :goto_6f

    .line 207
    :cond_22
    aget-byte v6, v0, v1

    const/16 v7, 0xa

    if-eq v6, v7, :cond_65

    const/16 v7, 0x20

    if-eq v6, v7, :cond_65

    const/16 v7, 0x2b

    if-eq v6, v7, :cond_4f

    const/16 v7, 0x2d

    if-eq v6, v7, :cond_39

    const/16 v7, 0x5c

    if-eq v6, v7, :cond_6a

    goto :goto_6f

    :cond_39
    if-nez v5, :cond_49

    .line 217
    new-instance v5, Lorg/eclipse/jgit/diff/Edit;

    add-int/lit8 v6, v2, -0x1

    add-int/lit8 v7, v3, -0x1

    invoke-direct {v5, v6, v7}, Lorg/eclipse/jgit/diff/Edit;-><init>(II)V

    .line 218
    iget-object v6, p0, Lorg/eclipse/jgit/patch/HunkHeader;->editList:Lorg/eclipse/jgit/diff/EditList;

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/diff/EditList;->add(Ljava/lang/Object;)Z

    :cond_49
    add-int/lit8 v2, v2, 0x1

    .line 221
    invoke-virtual {v5}, Lorg/eclipse/jgit/diff/Edit;->extendA()V

    goto :goto_6a

    :cond_4f
    if-nez v5, :cond_5f

    .line 226
    new-instance v5, Lorg/eclipse/jgit/diff/Edit;

    add-int/lit8 v6, v2, -0x1

    add-int/lit8 v7, v3, -0x1

    invoke-direct {v5, v6, v7}, Lorg/eclipse/jgit/diff/Edit;-><init>(II)V

    .line 227
    iget-object v6, p0, Lorg/eclipse/jgit/patch/HunkHeader;->editList:Lorg/eclipse/jgit/diff/EditList;

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/diff/EditList;->add(Ljava/lang/Object;)Z

    :cond_5f
    add-int/lit8 v3, v3, 0x1

    .line 230
    invoke-virtual {v5}, Lorg/eclipse/jgit/diff/Edit;->extendB()V

    goto :goto_6a

    :cond_65
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    move-object v5, v4

    .line 206
    :cond_6a
    :goto_6a
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    goto :goto_1d

    .line 241
    :cond_6f
    :goto_6f
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader;->editList:Lorg/eclipse/jgit/diff/EditList;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 416
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HunkHeader["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 418
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/HunkHeader;->getOldImage()Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->getStartLine()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x2c

    .line 419
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 420
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/HunkHeader;->getOldImage()Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->getLineCount()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "->"

    .line 421
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 422
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/HunkHeader;->getNewStartLine()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/HunkHeader;->getNewLineCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    .line 423
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 424
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.patch.HunkHeader.AnonymousClass1 (org.eclipse.jgit.patch.HunkHeader$1)
.class Lorg/eclipse/jgit/patch/HunkHeader$1;
.super Lorg/eclipse/jgit/patch/HunkHeader$OldImage;
.source "HunkHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/patch/HunkHeader;-><init>(Lorg/eclipse/jgit/patch/FileHeader;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$fh:Lorg/eclipse/jgit/patch/FileHeader;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/patch/FileHeader;)V
    .registers 2

    .line 91
    iput-object p1, p0, Lorg/eclipse/jgit/patch/HunkHeader$1;->val$fh:Lorg/eclipse/jgit/patch/FileHeader;

    invoke-direct {p0}, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;-><init>()V

    return-void
.end method


# virtual methods
.method public getId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 2

    .line 94
    iget-object v0, p0, Lorg/eclipse/jgit/patch/HunkHeader$1;->val$fh:Lorg/eclipse/jgit/patch/FileHeader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/FileHeader;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.patch.HunkHeader.OldImage (org.eclipse.jgit.patch.HunkHeader$OldImage)
.class public abstract Lorg/eclipse/jgit/patch/HunkHeader$OldImage;
.super Ljava/lang/Object;
.source "HunkHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/patch/HunkHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "OldImage"
.end annotation


# instance fields
.field lineCount:I

.field nAdded:I

.field nDeleted:I

.field startLine:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
.end method

.method public getLineCount()I
    .registers 2

    .line 52
    iget v0, p0, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->lineCount:I

    return v0
.end method

.method public getLinesAdded()I
    .registers 2

    .line 62
    iget v0, p0, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nAdded:I

    return v0
.end method

.method public getLinesDeleted()I
    .registers 2

    .line 57
    iget v0, p0, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->nDeleted:I

    return v0
.end method

.method public getStartLine()I
    .registers 2

    .line 47
    iget v0, p0, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->startLine:I

    return v0
.end method
