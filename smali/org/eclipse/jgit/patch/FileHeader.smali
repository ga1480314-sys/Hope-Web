###### Class org.eclipse.jgit.patch.FileHeader (org.eclipse.jgit.patch.FileHeader)
.class public Lorg/eclipse/jgit/patch/FileHeader;
.super Lorg/eclipse/jgit/diff/DiffEntry;
.source "FileHeader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/patch/FileHeader$PatchType;
    }
.end annotation


# static fields
.field private static final COPY_FROM:[B

.field private static final COPY_TO:[B

.field static final DELETED_FILE_MODE:[B

.field private static final DISSIMILARITY_INDEX:[B

.field static final INDEX:[B

.field static final NEW_FILE_MODE:[B

.field private static final NEW_MODE:[B

.field static final NEW_NAME:[B

.field private static final OLD_MODE:[B

.field static final OLD_NAME:[B

.field private static final RENAME_FROM:[B

.field private static final RENAME_NEW:[B

.field private static final RENAME_OLD:[B

.field private static final RENAME_TO:[B

.field private static final SIMILARITY_INDEX:[B


# instance fields
.field final buf:[B

.field endOffset:I

.field forwardBinaryHunk:Lorg/eclipse/jgit/patch/BinaryHunk;

.field private hunks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/patch/HunkHeader;",
            ">;"
        }
    .end annotation
.end field

.field patchType:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

.field reverseBinaryHunk:Lorg/eclipse/jgit/patch/BinaryHunk;

.field final startOffset:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "old mode "

    .line 43
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->OLD_MODE:[B

    const-string v0, "new mode "

    .line 45
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->NEW_MODE:[B

    const-string v0, "deleted file mode "

    .line 47
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->DELETED_FILE_MODE:[B

    const-string v0, "new file mode "

    .line 49
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->NEW_FILE_MODE:[B

    const-string v0, "copy from "

    .line 51
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->COPY_FROM:[B

    const-string v0, "copy to "

    .line 53
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->COPY_TO:[B

    const-string v0, "rename old "

    .line 55
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->RENAME_OLD:[B

    const-string v0, "rename new "

    .line 57
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->RENAME_NEW:[B

    const-string v0, "rename from "

    .line 59
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->RENAME_FROM:[B

    const-string v0, "rename to "

    .line 61
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->RENAME_TO:[B

    const-string v0, "similarity index "

    .line 63
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->SIMILARITY_INDEX:[B

    const-string v0, "dissimilarity index "

    .line 65
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->DISSIMILARITY_INDEX:[B

    const-string v0, "index "

    .line 67
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->INDEX:[B

    const-string v0, "--- "

    .line 69
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->OLD_NAME:[B

    const-string v0, "+++ "

    .line 71
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader;->NEW_NAME:[B

    return-void
.end method

.method constructor <init>([BI)V
    .registers 3

    .line 125
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/DiffEntry;-><init>()V

    .line 126
    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 127
    iput p2, p0, Lorg/eclipse/jgit/patch/FileHeader;->startOffset:I

    .line 128
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 129
    sget-object p1, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->UNIFIED:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->patchType:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    return-void
.end method

.method public constructor <init>([BLorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/patch/FileHeader$PatchType;)V
    .registers 6

    const/4 v0, 0x0

    .line 117
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;-><init>([BI)V

    .line 118
    array-length v0, p1

    iput v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->endOffset:I

    .line 119
    sget-object v0, Lorg/eclipse/jgit/patch/Patch;->DIFF_GIT:[B

    array-length v0, v0

    array-length v1, p1

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/patch/FileHeader;->parseGitFileName(II)I

    move-result v0

    .line 120
    array-length p1, p1

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/patch/FileHeader;->parseGitHeaders(II)I

    .line 121
    iput-object p3, p0, Lorg/eclipse/jgit/patch/FileHeader;->patchType:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    .line 122
    new-instance p1, Lorg/eclipse/jgit/patch/HunkHeader;

    invoke-direct {p1, p0, p2}, Lorg/eclipse/jgit/patch/HunkHeader;-><init>(Lorg/eclipse/jgit/patch/FileHeader;Lorg/eclipse/jgit/diff/EditList;)V

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/patch/FileHeader;->addHunk(Lorg/eclipse/jgit/patch/HunkHeader;)V

    return-void
.end method

.method private eq(IIII)Z
    .registers 8

    sub-int v0, p2, p1

    sub-int/2addr p4, p3

    const/4 v1, 0x0

    if-eq v0, p4, :cond_7

    return v1

    :cond_7
    :goto_7
    if-lt p1, p2, :cond_b

    const/4 p1, 0x1

    return p1

    .line 585
    :cond_b
    iget-object p4, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    add-int/lit8 v0, p1, 0x1

    aget-byte p1, p4, p1

    add-int/lit8 v2, p3, 0x1

    aget-byte p3, p4, p3

    if-eq p1, p3, :cond_18

    return v1

    :cond_18
    move p1, v0

    move p3, v2

    goto :goto_7
.end method

.method private extractFileLines([Ljava/nio/charset/Charset;)[Ljava/lang/String;
    .registers 8

    .line 251
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FileHeader;->getParentCount()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    new-array v1, v0, [Lorg/eclipse/jgit/util/TemporaryBuffer;

    const/4 v2, 0x0

    move v3, v2

    :goto_a
    if-lt v3, v0, :cond_42

    .line 255
    :try_start_c
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_14
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_38

    .line 258
    new-array v3, v0, [Ljava/lang/String;

    :goto_1c
    if-lt v2, v0, :cond_1f

    return-object v3

    :cond_1f
    if-eqz p1, :cond_24

    .line 260
    aget-object v4, p1, v2

    goto :goto_25

    :cond_24
    const/4 v4, 0x0

    :goto_25
    if-nez v4, :cond_29

    .line 262
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 264
    :cond_29
    aget-object v5, v1, v2

    invoke-virtual {v5}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toByteArray()[B

    move-result-object v5

    invoke-static {v4, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[B)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 255
    :cond_38
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/patch/HunkHeader;

    .line 256
    invoke-virtual {v4, v1}, Lorg/eclipse/jgit/patch/HunkHeader;->extractFileLines([Ljava/io/OutputStream;)V

    goto :goto_14

    .line 254
    :cond_42
    new-instance v4, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    const v5, 0x7fffffff

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(I)V

    aput-object v4, v1, v3
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_4c} :catch_4f

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :catch_4f
    move-exception p1

    .line 268
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotConvertScriptToText:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method static isHunkHdr([BII)I
    .registers 7

    move v0, p1

    :goto_1
    if-ge v0, p2, :cond_d

    .line 610
    aget-byte v1, p0, v0

    const/16 v2, 0x40

    if-eq v1, v2, :cond_a

    goto :goto_d

    :cond_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_d
    :goto_d
    sub-int v1, v0, p1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_14

    return v3

    :cond_14
    if-eq v0, p2, :cond_2e

    add-int/lit8 v1, v0, 0x1

    .line 614
    aget-byte v0, p0, v0

    const/16 v2, 0x20

    if-eq v0, v2, :cond_1f

    goto :goto_2e

    :cond_1f
    if-eq v1, p2, :cond_2e

    add-int/lit8 p2, v1, 0x1

    .line 616
    aget-byte p0, p0, v1

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_2a

    goto :goto_2e

    :cond_2a
    add-int/lit8 p2, p2, -0x3

    sub-int/2addr p2, p1

    return p2

    :cond_2e
    :goto_2e
    return v3
.end method

.method private static p1(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/16 v0, 0x2f

    .line 553
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_e

    add-int/lit8 v0, v0, 0x1

    .line 554
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_e
    return-object p0
.end method

.method private parseName(Ljava/lang/String;II)Ljava/lang/String;
    .registers 6

    if-ne p2, p3, :cond_3

    return-object p1

    .line 532
    :cond_3
    iget-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    aget-byte p1, p1, p2

    const/16 v0, 0x22

    if-ne p1, v0, :cond_16

    .line 535
    sget-object p1, Lorg/eclipse/jgit/util/QuotedString;->GIT_PATH:Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;

    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    add-int/lit8 p3, p3, -0x1

    invoke-virtual {p1, v0, p2, p3}, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->dequote([BII)Ljava/lang/String;

    move-result-object p1

    goto :goto_35

    :cond_16
    move p1, p3

    :goto_17
    if-ge p2, p1, :cond_27

    .line 540
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    add-int/lit8 v1, p1, -0x1

    aget-byte v0, v0, v1

    const/16 v1, 0x9

    if-ne v0, v1, :cond_24

    goto :goto_27

    :cond_24
    add-int/lit8 p1, p1, -0x1

    goto :goto_17

    :cond_27
    :goto_27
    if-ne p2, p1, :cond_2a

    goto :goto_2b

    :cond_2a
    move p3, p1

    .line 544
    :goto_2b
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    add-int/lit8 p3, p3, -0x1

    invoke-static {p1, v0, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p1

    :goto_35
    const-string p2, "/dev/null"

    .line 547
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3e

    move-object p1, p2

    :cond_3e
    return-object p1
.end method

.method private static trySimpleConversion([Ljava/nio/charset/Charset;)Z
    .registers 6

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    move v1, v0

    .line 243
    :goto_5
    array-length v2, p0

    if-lt v1, v2, :cond_9

    return v0

    .line 244
    :cond_9
    aget-object v2, p0, v1

    const/4 v3, 0x0

    aget-object v4, p0, v3

    if-eq v2, v4, :cond_11

    return v3

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method


# virtual methods
.method addHunk(Lorg/eclipse/jgit/patch/HunkHeader;)V
    .registers 3

    .line 302
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/HunkHeader;->getFileHeader()Lorg/eclipse/jgit/patch/FileHeader;

    move-result-object v0

    if-ne v0, p0, :cond_17

    .line 304
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->hunks:Ljava/util/List;

    if-nez v0, :cond_11

    .line 305
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->hunks:Ljava/util/List;

    .line 306
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->hunks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 303
    :cond_17
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->hunkBelongsToAnotherFile:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getBuffer()[B
    .registers 2

    .line 142
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    return-object v0
.end method

.method public getEndOffset()I
    .registers 2

    .line 161
    iget v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->endOffset:I

    return v0
.end method

.method public getForwardBinaryHunk()Lorg/eclipse/jgit/patch/BinaryHunk;
    .registers 2

    .line 321
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->forwardBinaryHunk:Lorg/eclipse/jgit/patch/BinaryHunk;

    return-object v0
.end method

.method public getHunks()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/patch/HunkHeader;",
            ">;"
        }
    .end annotation

    .line 296
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->hunks:Ljava/util/List;

    if-nez v0, :cond_8

    .line 297
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_8
    return-object v0
.end method

.method getParentCount()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getPatchType()Lorg/eclipse/jgit/patch/FileHeader$PatchType;
    .registers 2

    .line 278
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->patchType:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    return-object v0
.end method

.method public getReverseBinaryHunk()Lorg/eclipse/jgit/patch/BinaryHunk;
    .registers 2

    .line 332
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->reverseBinaryHunk:Lorg/eclipse/jgit/patch/BinaryHunk;

    return-object v0
.end method

.method public getScriptText()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    .line 174
    invoke-virtual {p0, v0, v0}, Lorg/eclipse/jgit/patch/FileHeader;->getScriptText(Ljava/nio/charset/Charset;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getScriptText(Ljava/nio/charset/Charset;Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/nio/charset/Charset;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    .line 187
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/patch/FileHeader;->getScriptText([Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method getScriptText([Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 8

    .line 191
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 200
    iget-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    iget v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->startOffset:I

    iget v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->endOffset:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->extractBinaryString([BII)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_15
    const/4 v0, 0x0

    if-eqz p1, :cond_3f

    .line 203
    array-length v1, p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FileHeader;->getParentCount()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    if-ne v1, v2, :cond_22

    goto :goto_3f

    .line 204
    :cond_22
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 205
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->expectedCharacterEncodingGuesses:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Object;

    .line 206
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FileHeader;->getParentCount()I

    move-result v4

    add-int/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v0

    .line 204
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 208
    :cond_3f
    :goto_3f
    invoke-static {p1}, Lorg/eclipse/jgit/patch/FileHeader;->trySimpleConversion([Ljava/nio/charset/Charset;)Z

    move-result v1

    if-eqz v1, :cond_5a

    if-eqz p1, :cond_4a

    .line 209
    aget-object v1, p1, v0

    goto :goto_4b

    :cond_4a
    const/4 v1, 0x0

    :goto_4b
    if-nez v1, :cond_4f

    .line 211
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 214
    :cond_4f
    :try_start_4f
    iget-object v2, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    iget v3, p0, Lorg/eclipse/jgit/patch/FileHeader;->startOffset:I

    iget v4, p0, Lorg/eclipse/jgit/patch/FileHeader;->endOffset:I

    invoke-static {v1, v2, v3, v4}, Lorg/eclipse/jgit/util/RawParseUtils;->decodeNoFallback(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p1
    :try_end_59
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_4f .. :try_end_59} :catch_5a

    return-object p1

    .line 221
    :catch_5a
    :cond_5a
    new-instance v1, Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/eclipse/jgit/patch/FileHeader;->endOffset:I

    iget v3, p0, Lorg/eclipse/jgit/patch/FileHeader;->startOffset:I

    sub-int/2addr v2, v3

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 226
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/patch/HunkHeader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/HunkHeader;->getStartOffset()I

    move-result v0

    .line 227
    iget v2, p0, Lorg/eclipse/jgit/patch/FileHeader;->startOffset:I

    :goto_74
    if-lt v2, v0, :cond_9a

    .line 233
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/patch/FileHeader;->extractFileLines([Ljava/nio/charset/Charset;)[Ljava/lang/String;

    move-result-object v3

    .line 234
    array-length p1, v3

    new-array v4, p1, [I

    .line 235
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_85
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_90

    .line 237
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 235
    :cond_90
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/patch/HunkHeader;

    .line 236
    invoke-virtual {p1, v1, v3, v4}, Lorg/eclipse/jgit/patch/HunkHeader;->extractFileLines(Ljava/lang/StringBuilder;[Ljava/lang/String;[I)V

    goto :goto_85

    .line 228
    :cond_9a
    iget-object v3, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-static {v3, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 229
    iget-object v4, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-static {v4, v2, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->extractBinaryString([BII)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v2, v3

    goto :goto_74
.end method

.method public getStartOffset()I
    .registers 2

    .line 152
    iget v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->startOffset:I

    return v0
.end method

.method public hasMetaDataChanges()Z
    .registers 3

    .line 287
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v0, v1, :cond_e

    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v0, v1, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    const/4 v0, 0x1

    return v0
.end method

.method newHunkHeader(I)Lorg/eclipse/jgit/patch/HunkHeader;
    .registers 3

    .line 310
    new-instance v0, Lorg/eclipse/jgit/patch/HunkHeader;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/patch/HunkHeader;-><init>(Lorg/eclipse/jgit/patch/FileHeader;I)V

    return-object v0
.end method

.method parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;
    .registers 6

    const/4 v0, 0x0

    :goto_1
    add-int/lit8 v1, p2, -0x1

    if-lt p1, v1, :cond_a

    .line 563
    invoke-static {v0}, Lorg/eclipse/jgit/lib/FileMode;->fromBits(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    return-object p1

    :cond_a
    shl-int/lit8 v0, v0, 0x3

    .line 561
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    add-int/lit8 v2, p1, 0x1

    aget-byte p1, v1, p1

    add-int/lit8 p1, p1, -0x30

    add-int/2addr v0, p1

    move p1, v2

    goto :goto_1
.end method

.method parseGitFileName(II)I
    .registers 9

    .line 357
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v0

    if-lt v0, p2, :cond_a

    const/4 p1, -0x1

    return p1

    .line 370
    :cond_a
    iget-object p2, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    const/16 v1, 0x2f

    invoke-static {p2, p1, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result p2

    if-lt p2, v0, :cond_15

    return v0

    :cond_15
    move v2, p1

    :cond_16
    if-lt v2, v0, :cond_19

    return v0

    .line 375
    :cond_19
    iget-object v3, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    const/16 v4, 0x20

    invoke-static {v3, v2, v4}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v2

    if-lt v2, v0, :cond_24

    return v0

    .line 382
    :cond_24
    iget-object v3, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-static {v3, v2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v3

    if-lt v3, v0, :cond_2d

    return v0

    :cond_2d
    add-int/lit8 v4, v2, -0x1

    add-int/lit8 v5, v0, -0x1

    .line 389
    invoke-direct {p0, p2, v4, v3, v5}, Lorg/eclipse/jgit/patch/FileHeader;->eq(IIII)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 390
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    aget-byte v3, v1, p1

    const/16 v5, 0x22

    if-ne v3, v5, :cond_59

    add-int/lit8 v2, v2, -0x2

    .line 395
    aget-byte p2, v1, v2

    if-eq p2, v5, :cond_46

    return v0

    .line 398
    :cond_46
    sget-object p2, Lorg/eclipse/jgit/util/QuotedString;->GIT_PATH:Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;

    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-virtual {p2, v1, p1, v4}, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->dequote([BII)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    .line 399
    iget-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    invoke-static {p1}, Lorg/eclipse/jgit/patch/FileHeader;->p1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    goto :goto_63

    .line 401
    :cond_59
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-static {p1, v1, p2, v4}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    .line 403
    :goto_63
    iget-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newPath:Ljava/lang/String;

    return v0
.end method

.method parseGitHeaders(II)I
    .registers 7

    :goto_0
    if-lt p1, p2, :cond_4

    goto/16 :goto_15c

    .line 418
    :cond_4
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v0

    .line 419
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-static {v1, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->isHunkHdr([BII)I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_15

    goto/16 :goto_15c

    .line 423
    :cond_15
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->OLD_NAME:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_24

    .line 424
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseOldName(II)V

    goto/16 :goto_159

    .line 426
    :cond_24
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->NEW_NAME:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_33

    .line 427
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseNewName(II)V

    goto/16 :goto_159

    .line 429
    :cond_33
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->OLD_MODE:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_47

    .line 430
    array-length v1, v2

    add-int/2addr p1, v1

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    goto/16 :goto_159

    .line 432
    :cond_47
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->NEW_MODE:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_5b

    .line 433
    array-length v1, v2

    add-int/2addr p1, v1

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    goto/16 :goto_159

    .line 435
    :cond_5b
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->DELETED_FILE_MODE:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_77

    .line 436
    array-length v1, v2

    add-int/2addr p1, v1

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 437
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 438
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    goto/16 :goto_159

    .line 440
    :cond_77
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->NEW_FILE_MODE:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_86

    .line 441
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseNewFileMode(II)V

    goto/16 :goto_159

    .line 443
    :cond_86
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->COPY_FROM:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_a0

    .line 444
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    array-length v2, v2

    add-int/2addr p1, v2

    invoke-direct {p0, v1, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseName(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    .line 445
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    goto/16 :goto_159

    .line 447
    :cond_a0
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->COPY_TO:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_ba

    .line 448
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newPath:Ljava/lang/String;

    array-length v2, v2

    add-int/2addr p1, v2

    invoke-direct {p0, v1, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseName(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newPath:Ljava/lang/String;

    .line 449
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    goto/16 :goto_159

    .line 451
    :cond_ba
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->RENAME_OLD:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_d4

    .line 452
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    array-length v2, v2

    add-int/2addr p1, v2

    invoke-direct {p0, v1, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseName(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    .line 453
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    goto/16 :goto_159

    .line 455
    :cond_d4
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->RENAME_NEW:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_ed

    .line 456
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newPath:Ljava/lang/String;

    array-length v2, v2

    add-int/2addr p1, v2

    invoke-direct {p0, v1, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseName(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newPath:Ljava/lang/String;

    .line 457
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    goto :goto_159

    .line 459
    :cond_ed
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->RENAME_FROM:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_106

    .line 460
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    array-length v2, v2

    add-int/2addr p1, v2

    invoke-direct {p0, v1, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseName(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    .line 461
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    goto :goto_159

    .line 463
    :cond_106
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->RENAME_TO:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_11f

    .line 464
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newPath:Ljava/lang/String;

    array-length v2, v2

    add-int/2addr p1, v2

    invoke-direct {p0, v1, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseName(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newPath:Ljava/lang/String;

    .line 465
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    goto :goto_159

    .line 467
    :cond_11f
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->SIMILARITY_INDEX:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    const/4 v3, 0x0

    if-ltz v1, :cond_135

    .line 468
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    array-length v2, v2

    add-int/2addr p1, v2

    invoke-static {v1, p1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->score:I

    goto :goto_159

    .line 470
    :cond_135
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->DISSIMILARITY_INDEX:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_14a

    .line 471
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    array-length v2, v2

    add-int/2addr p1, v2

    invoke-static {v1, p1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->score:I

    goto :goto_159

    .line 473
    :cond_14a
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->INDEX:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_15c

    .line 474
    array-length v1, v2

    add-int/2addr p1, v1

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseIndexLine(II)V

    :goto_159
    move p1, v0

    goto/16 :goto_0

    :cond_15c
    :goto_15c
    return p1
.end method

.method parseIndexLine(II)V
    .registers 7

    .line 570
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    const/16 v1, 0x2e

    invoke-static {v0, p1, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v0

    .line 571
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    const/16 v2, 0x20

    invoke-static {v1, v0, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v1

    .line 573
    iget-object v2, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    add-int/lit8 v3, v0, -0x1

    invoke-static {v2, p1, v3}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromString([BII)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 574
    iget-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v2, v1, -0x1

    invoke-static {p1, v0, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromString([BII)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    if-ge v1, p2, :cond_30

    .line 577
    invoke-virtual {p0, v1, p2}, Lorg/eclipse/jgit/patch/FileHeader;->parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    :cond_30
    return-void
.end method

.method parseNewFileMode(II)V
    .registers 4

    .line 499
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    iput-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 500
    sget-object v0, Lorg/eclipse/jgit/patch/FileHeader;->NEW_FILE_MODE:[B

    array-length v0, v0

    add-int/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/patch/FileHeader;->parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 501
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    return-void
.end method

.method parseNewName(II)V
    .registers 5

    .line 493
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->newPath:Ljava/lang/String;

    sget-object v1, Lorg/eclipse/jgit/patch/FileHeader;->NEW_NAME:[B

    array-length v1, v1

    add-int/2addr p1, v1

    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/patch/FileHeader;->parseName(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/patch/FileHeader;->p1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newPath:Ljava/lang/String;

    .line 494
    iget-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->newPath:Ljava/lang/String;

    const-string p2, "/dev/null"

    if-ne p1, p2, :cond_1a

    .line 495
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    :cond_1a
    return-void
.end method

.method parseOldName(II)V
    .registers 5

    .line 487
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    sget-object v1, Lorg/eclipse/jgit/patch/FileHeader;->OLD_NAME:[B

    array-length v1, v1

    add-int/2addr p1, v1

    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/patch/FileHeader;->parseName(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/patch/FileHeader;->p1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    .line 488
    iget-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->oldPath:Ljava/lang/String;

    const-string p2, "/dev/null"

    if-ne p1, p2, :cond_1a

    .line 489
    sget-object p1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/FileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    :cond_1a
    return-void
.end method

.method parseTraditionalHeaders(II)I
    .registers 6

    :goto_0
    if-lt p1, p2, :cond_3

    goto :goto_30

    .line 506
    :cond_3
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v0

    .line 507
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-static {v1, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->isHunkHdr([BII)I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_13

    goto :goto_30

    .line 511
    :cond_13
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->OLD_NAME:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_21

    .line 512
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseOldName(II)V

    goto :goto_2e

    .line 514
    :cond_21
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->NEW_NAME:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_30

    .line 515
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/FileHeader;->parseNewName(II)V

    :goto_2e
    move p1, v0

    goto :goto_0

    :cond_30
    :goto_30
    return p1
.end method

.method public toEditList()Lorg/eclipse/jgit/diff/EditList;
    .registers 4

    .line 341
    new-instance v0, Lorg/eclipse/jgit/diff/EditList;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/EditList;-><init>()V

    .line 342
    iget-object v1, p0, Lorg/eclipse/jgit/patch/FileHeader;->hunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_12

    return-object v0

    :cond_12
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/patch/HunkHeader;

    .line 343
    invoke-virtual {v2}, Lorg/eclipse/jgit/patch/HunkHeader;->toEditList()Lorg/eclipse/jgit/diff/EditList;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/diff/EditList;->addAll(Ljava/util/Collection;)Z

    goto :goto_b
.end method

###### Class org.eclipse.jgit.patch.FileHeader.PatchType (org.eclipse.jgit.patch.FileHeader$PatchType)
.class public final enum Lorg/eclipse/jgit/patch/FileHeader$PatchType;
.super Ljava/lang/Enum;
.source "FileHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/patch/FileHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PatchType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/patch/FileHeader$PatchType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/patch/FileHeader$PatchType;

.field public static final enum GIT_BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

.field public static final enum UNIFIED:Lorg/eclipse/jgit/patch/FileHeader$PatchType;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 75
    new-instance v0, Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    const-string v1, "UNIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/patch/FileHeader$PatchType;-><init>(Ljava/lang/String;I)V

    .line 76
    sput-object v0, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->UNIFIED:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    .line 78
    new-instance v1, Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    const-string v3, "BINARY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/patch/FileHeader$PatchType;-><init>(Ljava/lang/String;I)V

    .line 79
    sput-object v1, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    .line 81
    new-instance v3, Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    const-string v5, "GIT_BINARY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/patch/FileHeader$PatchType;-><init>(Ljava/lang/String;I)V

    .line 82
    sput-object v3, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->GIT_BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 74
    sput-object v5, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->ENUM$VALUES:[Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 74
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/patch/FileHeader$PatchType;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/patch/FileHeader$PatchType;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->ENUM$VALUES:[Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
