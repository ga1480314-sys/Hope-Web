###### Class org.eclipse.jgit.patch.CombinedHunkHeader (org.eclipse.jgit.patch.CombinedHunkHeader)
.class public Lorg/eclipse/jgit/patch/CombinedHunkHeader;
.super Lorg/eclipse/jgit/patch/HunkHeader;
.source "CombinedHunkHeader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;
    }
.end annotation


# instance fields
.field private old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/patch/CombinedFileHeader;I)V
    .registers 5

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/patch/HunkHeader;-><init>(Lorg/eclipse/jgit/patch/FileHeader;ILorg/eclipse/jgit/patch/HunkHeader$OldImage;)V

    .line 36
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->getParentCount()I

    move-result p2

    new-array p2, p2, [Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    iput-object p2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    const/4 p2, 0x0

    .line 37
    :goto_d
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    array-length v1, v0

    if-lt p2, v1, :cond_13

    return-void

    .line 39
    :cond_13
    new-instance v1, Lorg/eclipse/jgit/patch/CombinedHunkHeader$1;

    invoke-direct {v1, p0, p1, p2}, Lorg/eclipse/jgit/patch/CombinedHunkHeader$1;-><init>(Lorg/eclipse/jgit/patch/CombinedHunkHeader;Lorg/eclipse/jgit/patch/CombinedFileHeader;I)V

    aput-object v1, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_d
.end method


# virtual methods
.method extractFileLines(Ljava/lang/StringBuilder;[Ljava/lang/String;[I)V
    .registers 16

    .line 244
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 245
    iget v1, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->startOffset:I

    .line 246
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    .line 247
    iget v2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->endOffset:I

    if-gt v2, v1, :cond_f

    return-void

    :cond_f
    const/4 v2, 0x0

    .line 249
    invoke-virtual {p0, p1, p2, p3, v2}, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->copyLine(Ljava/lang/StringBuilder;[Ljava/lang/String;[II)V

    .line 250
    :goto_13
    iget v3, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->endOffset:I

    if-lt v1, v3, :cond_18

    goto :goto_4e

    .line 251
    :cond_18
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v3

    sub-int v4, v3, v1

    .line 253
    iget-object v5, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    array-length v5, v5

    const/4 v6, 0x1

    add-int/2addr v5, v6

    if-ge v4, v5, :cond_26

    goto :goto_4e

    .line 259
    :cond_26
    aget-byte v4, v0, v1

    const/16 v5, 0x2d

    const/16 v7, 0x2b

    const/16 v8, 0x20

    if-eq v4, v8, :cond_35

    if-eq v4, v7, :cond_35

    if-eq v4, v5, :cond_35

    goto :goto_4e

    :cond_35
    move v4, v2

    move v9, v4

    .line 273
    :goto_37
    iget-object v10, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    array-length v11, v10

    if-lt v4, v11, :cond_44

    if-nez v9, :cond_42

    .line 297
    array-length v1, v10

    invoke-virtual {p0, p1, p2, p3, v1}, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->copyLine(Ljava/lang/StringBuilder;[Ljava/lang/String;[II)V

    :cond_42
    move v1, v3

    goto :goto_13

    :cond_44
    add-int v10, v1, v4

    .line 274
    aget-byte v10, v0, v10

    if-eq v10, v8, :cond_4f

    if-eq v10, v7, :cond_59

    if-eq v10, v5, :cond_4f

    :goto_4e
    return-void

    :cond_4f
    if-eqz v9, :cond_55

    .line 278
    invoke-virtual {p0, p2, p3, v4}, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->skipLine([Ljava/lang/String;[II)V

    goto :goto_59

    .line 280
    :cond_55
    invoke-virtual {p0, p1, p2, p3, v4}, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->copyLine(Ljava/lang/StringBuilder;[Ljava/lang/String;[II)V

    move v9, v6

    :cond_59
    :goto_59
    add-int/lit8 v4, v4, 0x1

    goto :goto_37
.end method

.method extractFileLines([Ljava/io/OutputStream;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 180
    iget v1, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->startOffset:I

    .line 181
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v2

    .line 182
    iget v3, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->endOffset:I

    if-gt v3, v2, :cond_f

    return-void

    :cond_f
    const/4 v3, 0x0

    .line 189
    aget-object v4, p1, v3

    sub-int v5, v2, v1

    invoke-virtual {v4, v0, v1, v5}, Ljava/io/OutputStream;->write([BII)V

    .line 191
    :goto_17
    iget v1, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->endOffset:I

    if-lt v2, v1, :cond_1c

    goto :goto_55

    .line 192
    :cond_1c
    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    sub-int v4, v1, v2

    .line 194
    iget-object v5, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    array-length v5, v5

    add-int/lit8 v5, v5, 0x1

    if-ge v4, v5, :cond_2a

    goto :goto_55

    .line 200
    :cond_2a
    aget-byte v5, v0, v2

    const/16 v6, 0x2d

    const/16 v7, 0x2b

    const/16 v8, 0x20

    if-eq v5, v8, :cond_39

    if-eq v5, v7, :cond_39

    if-eq v5, v6, :cond_39

    goto :goto_55

    :cond_39
    move v5, v3

    move v9, v5

    .line 214
    :goto_3b
    iget-object v10, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    array-length v11, v10

    if-lt v5, v11, :cond_4b

    .line 232
    array-length v5, v10

    if-ge v9, v5, :cond_49

    .line 236
    array-length v5, v10

    aget-object v5, p1, v5

    invoke-virtual {v5, v0, v2, v4}, Ljava/io/OutputStream;->write([BII)V

    :cond_49
    move v2, v1

    goto :goto_17

    :cond_4b
    add-int v10, v2, v5

    .line 215
    aget-byte v10, v0, v10

    if-eq v10, v8, :cond_5e

    if-eq v10, v7, :cond_63

    if-eq v10, v6, :cond_56

    :goto_55
    return-void

    :cond_56
    add-int/lit8 v9, v9, 0x1

    .line 218
    aget-object v10, p1, v5

    invoke-virtual {v10, v0, v2, v4}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_63

    .line 222
    :cond_5e
    aget-object v10, p1, v5

    invoke-virtual {v10, v0, v2, v4}, Ljava/io/OutputStream;->write([BII)V

    :cond_63
    :goto_63
    add-int/lit8 v5, v5, 0x1

    goto :goto_3b
.end method

.method public getFileHeader()Lorg/eclipse/jgit/patch/CombinedFileHeader;
    .registers 2

    .line 51
    invoke-super {p0}, Lorg/eclipse/jgit/patch/HunkHeader;->getFileHeader()Lorg/eclipse/jgit/patch/FileHeader;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/patch/CombinedFileHeader;

    return-object v0
.end method

.method public bridge synthetic getFileHeader()Lorg/eclipse/jgit/patch/FileHeader;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->getFileHeader()Lorg/eclipse/jgit/patch/CombinedFileHeader;

    move-result-object v0

    return-object v0
.end method

.method public getOldImage()Lorg/eclipse/jgit/patch/HunkHeader$OldImage;
    .registers 2

    const/4 v0, 0x0

    .line 57
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->getOldImage(I)Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    move-result-object v0

    return-object v0
.end method

.method public getOldImage(I)Lorg/eclipse/jgit/patch/HunkHeader$OldImage;
    .registers 3

    .line 68
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    aget-object p1, v0, p1

    return-object p1
.end method

.method parseBody(Lorg/eclipse/jgit/patch/Patch;I)I
    .registers 16

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 98
    iget v1, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->startOffset:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    .line 100
    iget-object v2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_f
    if-lt v5, v3, :cond_cd

    .line 105
    iput v4, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->nContext:I

    move v6, v1

    move v1, v4

    :goto_15
    const/4 v7, 0x1

    if-lt v6, p2, :cond_19

    goto :goto_34

    .line 109
    :cond_19
    invoke-static {v0, v6}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v8

    sub-int v2, v8, v6

    .line 111
    iget-object v3, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    array-length v3, v3

    add-int/2addr v3, v7

    if-ge v2, v3, :cond_26

    goto :goto_34

    .line 117
    :cond_26
    aget-byte v2, v0, v6

    const/16 v9, 0x2d

    const/16 v10, 0x2b

    const/16 v11, 0x20

    if-eq v2, v11, :cond_36

    if-eq v2, v10, :cond_36

    if-eq v2, v9, :cond_36

    :goto_34
    move v12, v1

    goto :goto_52

    :cond_36
    move v2, v4

    move v3, v2

    .line 131
    :goto_38
    iget-object v5, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    array-length v12, v5

    if-lt v2, v12, :cond_47

    .line 151
    array-length v2, v5

    if-ne v3, v2, :cond_45

    .line 152
    iget v2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->nContext:I

    add-int/2addr v2, v7

    iput v2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->nContext:I

    :cond_45
    move v6, v8

    goto :goto_15

    :cond_47
    add-int v12, v6, v2

    .line 132
    aget-byte v12, v0, v12

    if-eq v12, v11, :cond_c0

    if-eq v12, v10, :cond_b6

    if-eq v12, v9, :cond_ae

    goto :goto_34

    :goto_52
    move p2, v4

    .line 155
    :goto_53
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    array-length v2, v1

    if-lt p2, v2, :cond_7d

    .line 167
    iget p2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->nContext:I

    add-int/2addr p2, v12

    iget v1, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->newLineCount:I

    if-ge p2, v1, :cond_7c

    .line 168
    iget p2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->newLineCount:I

    iget v1, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->nContext:I

    add-int/2addr v1, v12

    sub-int/2addr p2, v1

    .line 169
    iget v1, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->startOffset:I

    .line 170
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->truncatedHunkNewLinesMissing:Ljava/lang/String;

    new-array v3, v7, [Ljava/lang/Object;

    .line 171
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v3, v4

    .line 169
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, v1, p2}, Lorg/eclipse/jgit/patch/Patch;->error([BILjava/lang/String;)V

    :cond_7c
    return v6

    .line 156
    :cond_7d
    aget-object v1, v1, p2

    .line 157
    iget v2, v1, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nContext:I

    iget v3, v1, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nDeleted:I

    add-int/2addr v2, v3

    .line 158
    iget v3, v1, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->lineCount:I

    if-ge v2, v3, :cond_ab

    .line 159
    iget v1, v1, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->lineCount:I

    sub-int/2addr v1, v2

    .line 160
    iget v2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->startOffset:I

    .line 161
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->truncatedHunkLinesMissingForAncestor:Ljava/lang/String;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    .line 162
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v4

    add-int/lit8 v1, p2, 0x1

    .line 163
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v7

    .line 160
    invoke-static {v3, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v2, v1}, Lorg/eclipse/jgit/patch/Patch;->error([BILjava/lang/String;)V

    :cond_ab
    add-int/lit8 p2, p2, 0x1

    goto :goto_53

    .line 139
    :cond_ae
    aget-object v5, v5, v2

    iget v12, v5, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nDeleted:I

    add-int/2addr v12, v7

    iput v12, v5, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nDeleted:I

    goto :goto_c9

    .line 143
    :cond_b6
    aget-object v5, v5, v2

    iget v12, v5, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nAdded:I

    add-int/2addr v12, v7

    iput v12, v5, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nAdded:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_c9

    :cond_c0
    add-int/lit8 v3, v3, 0x1

    .line 135
    aget-object v5, v5, v2

    iget v12, v5, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nContext:I

    add-int/2addr v12, v7

    iput v12, v5, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nContext:I

    :goto_c9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_38

    .line 100
    :cond_cd
    aget-object v6, v2, v5

    .line 101
    iput v4, v6, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nDeleted:I

    .line 102
    iput v4, v6, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nAdded:I

    .line 103
    iput v4, v6, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->nContext:I

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_f
.end method

.method parseHeader()V
    .registers 10

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 76
    new-instance v1, Lorg/eclipse/jgit/util/MutableInteger;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/MutableInteger;-><init>()V

    .line 77
    iget v2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->startOffset:I

    const/16 v3, 0x20

    invoke-static {v0, v2, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v2

    iput v2, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 79
    iget-object v2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->old:[Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_17
    const/16 v5, 0x2c

    const/4 v6, 0x1

    if-lt v4, v3, :cond_38

    .line 88
    iget v2, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/2addr v2, v6

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v2

    iput v2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->newStartLine:I

    .line 89
    iget v2, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    aget-byte v2, v0, v2

    if-ne v2, v5, :cond_35

    .line 90
    iget v2, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/2addr v2, v6

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->newLineCount:I

    goto :goto_37

    .line 92
    :cond_35
    iput v6, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;->newLineCount:I

    :goto_37
    return-void

    .line 79
    :cond_38
    aget-object v7, v2, v4

    .line 80
    iget v8, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {v0, v8, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v8

    neg-int v8, v8

    iput v8, v7, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->startLine:I

    .line 81
    iget v8, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    aget-byte v8, v0, v8

    if-ne v8, v5, :cond_53

    .line 82
    iget v5, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/2addr v5, v6

    invoke-static {v0, v5, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v5

    iput v5, v7, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->lineCount:I

    goto :goto_55

    .line 84
    :cond_53
    iput v6, v7, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;->lineCount:I

    :goto_55
    add-int/lit8 v4, v4, 0x1

    goto :goto_17
.end method

###### Class org.eclipse.jgit.patch.CombinedHunkHeader.AnonymousClass1 (org.eclipse.jgit.patch.CombinedHunkHeader$1)
.class Lorg/eclipse/jgit/patch/CombinedHunkHeader$1;
.super Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;
.source "CombinedHunkHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/patch/CombinedHunkHeader;-><init>(Lorg/eclipse/jgit/patch/CombinedFileHeader;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/patch/CombinedHunkHeader;

.field private final synthetic val$fh:Lorg/eclipse/jgit/patch/CombinedFileHeader;

.field private final synthetic val$imagePos:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/patch/CombinedHunkHeader;Lorg/eclipse/jgit/patch/CombinedFileHeader;I)V
    .registers 4

    .line 39
    iput-object p1, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader$1;->this$0:Lorg/eclipse/jgit/patch/CombinedHunkHeader;

    iput-object p2, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader$1;->val$fh:Lorg/eclipse/jgit/patch/CombinedFileHeader;

    iput p3, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader$1;->val$imagePos:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;-><init>(Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;)V

    return-void
.end method


# virtual methods
.method public getId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 3

    .line 42
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader$1;->val$fh:Lorg/eclipse/jgit/patch/CombinedFileHeader;

    iget v1, p0, Lorg/eclipse/jgit/patch/CombinedHunkHeader$1;->val$imagePos:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->getOldId(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.patch.CombinedHunkHeader.CombinedOldImage (org.eclipse.jgit.patch.CombinedHunkHeader$CombinedOldImage)
.class abstract Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;
.super Lorg/eclipse/jgit/patch/HunkHeader$OldImage;
.source "CombinedHunkHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/patch/CombinedHunkHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "CombinedOldImage"
.end annotation


# instance fields
.field nContext:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;)V
    .registers 2

    .line 28
    invoke-direct {p0}, Lorg/eclipse/jgit/patch/CombinedHunkHeader$CombinedOldImage;-><init>()V

    return-void
.end method
