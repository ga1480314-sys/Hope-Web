###### Class org.eclipse.jgit.patch.Patch (org.eclipse.jgit.patch.Patch)
.class public Lorg/eclipse/jgit/patch/Patch;
.super Ljava/lang/Object;
.source "Patch.java"


# static fields
.field private static final BIN_HEADERS:[[B

.field private static final BIN_TRAILER:[B

.field private static final DIFF_CC:[B

.field private static final DIFF_COMBINED:[B

.field static final DIFF_GIT:[B

.field private static final GIT_BINARY:[B

.field static final SIG_FOOTER:[B


# instance fields
.field private final errors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/patch/FormatError;",
            ">;"
        }
    .end annotation
.end field

.field private final files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/patch/FileHeader;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "diff --git "

    .line 33
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/Patch;->DIFF_GIT:[B

    const-string v0, "diff --cc "

    .line 35
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/Patch;->DIFF_CC:[B

    const-string v0, "diff --combined "

    .line 37
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/Patch;->DIFF_COMBINED:[B

    const/4 v0, 0x2

    new-array v0, v0, [[B

    const-string v1, "Binary files "

    .line 40
    invoke-static {v1}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "Files "

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 39
    sput-object v0, Lorg/eclipse/jgit/patch/Patch;->BIN_HEADERS:[[B

    const-string v0, " differ\n"

    .line 42
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/Patch;->BIN_TRAILER:[B

    const-string v0, "GIT binary patch\n"

    .line 44
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/Patch;->GIT_BINARY:[B

    const-string v0, "-- \n"

    .line 46
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/Patch;->SIG_FOOTER:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/patch/Patch;->files:Ljava/util/List;

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/patch/Patch;->errors:Ljava/util/List;

    return-void
.end method

.method private static matchAny([BI[[B)Z
    .registers 7

    .line 353
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-lt v2, v0, :cond_6

    return v1

    :cond_6
    aget-object v3, p2, v2

    .line 354
    invoke-static {p0, p1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v3

    if-ltz v3, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_3
.end method

.method private parseDiffCombined([B[BII)I
    .registers 6

    .line 219
    new-instance v0, Lorg/eclipse/jgit/patch/CombinedFileHeader;

    invoke-direct {v0, p2, p3}, Lorg/eclipse/jgit/patch/CombinedFileHeader;-><init>([BI)V

    .line 220
    array-length p1, p1

    add-int/2addr p1, p3

    invoke-virtual {v0, p1, p4}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseGitFileName(II)I

    move-result p1

    if-gez p1, :cond_12

    .line 222
    invoke-static {p2, p3}, Lorg/eclipse/jgit/patch/Patch;->skipFile([BI)I

    move-result p1

    return p1

    .line 224
    :cond_12
    invoke-virtual {v0, p1, p4}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseGitHeaders(II)I

    move-result p1

    .line 225
    invoke-direct {p0, v0, p1, p4}, Lorg/eclipse/jgit/patch/Patch;->parseHunks(Lorg/eclipse/jgit/patch/FileHeader;II)I

    move-result p1

    .line 226
    iput p1, v0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->endOffset:I

    .line 227
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/patch/Patch;->addFile(Lorg/eclipse/jgit/patch/FileHeader;)V

    return p1
.end method

.method private parseDiffGit([BII)I
    .registers 6

    .line 205
    new-instance v0, Lorg/eclipse/jgit/patch/FileHeader;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/patch/FileHeader;-><init>([BI)V

    .line 206
    sget-object v1, Lorg/eclipse/jgit/patch/Patch;->DIFF_GIT:[B

    array-length v1, v1

    add-int/2addr v1, p2

    invoke-virtual {v0, v1, p3}, Lorg/eclipse/jgit/patch/FileHeader;->parseGitFileName(II)I

    move-result v1

    if-gez v1, :cond_14

    .line 208
    invoke-static {p1, p2}, Lorg/eclipse/jgit/patch/Patch;->skipFile([BI)I

    move-result p1

    return p1

    .line 210
    :cond_14
    invoke-virtual {v0, v1, p3}, Lorg/eclipse/jgit/patch/FileHeader;->parseGitHeaders(II)I

    move-result p1

    .line 211
    invoke-direct {p0, v0, p1, p3}, Lorg/eclipse/jgit/patch/Patch;->parseHunks(Lorg/eclipse/jgit/patch/FileHeader;II)I

    move-result p1

    .line 212
    iput p1, v0, Lorg/eclipse/jgit/patch/FileHeader;->endOffset:I

    .line 213
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/patch/Patch;->addFile(Lorg/eclipse/jgit/patch/FileHeader;)V

    return p1
.end method

.method private parseFile([BII)I
    .registers 8

    :goto_0
    if-lt p2, p3, :cond_3

    return p2

    .line 150
    :cond_3
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/patch/FileHeader;->isHunkHdr([BII)I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_18

    .line 155
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->hunkDisconnectedFromFile:Ljava/lang/String;

    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/patch/Patch;->error([BILjava/lang/String;)V

    .line 156
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p2

    goto :goto_0

    .line 162
    :cond_18
    sget-object v0, Lorg/eclipse/jgit/patch/Patch;->DIFF_GIT:[B

    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v0

    if-ltz v0, :cond_25

    .line 163
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/patch/Patch;->parseDiffGit([BII)I

    move-result p1

    return p1

    .line 164
    :cond_25
    sget-object v0, Lorg/eclipse/jgit/patch/Patch;->DIFF_CC:[B

    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v2

    if-ltz v2, :cond_32

    .line 165
    invoke-direct {p0, v0, p1, p2, p3}, Lorg/eclipse/jgit/patch/Patch;->parseDiffCombined([B[BII)I

    move-result p1

    return p1

    .line 166
    :cond_32
    sget-object v0, Lorg/eclipse/jgit/patch/Patch;->DIFF_COMBINED:[B

    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v2

    if-ltz v2, :cond_3f

    .line 167
    invoke-direct {p0, v0, p1, p2, p3}, Lorg/eclipse/jgit/patch/Patch;->parseDiffCombined([B[BII)I

    move-result p1

    return p1

    .line 172
    :cond_3f
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v0

    if-lt v0, p3, :cond_46

    return p3

    :cond_46
    sub-int v2, v0, p2

    const/4 v3, 0x6

    if-ge v2, v3, :cond_4c

    goto :goto_6e

    .line 188
    :cond_4c
    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->OLD_NAME:[B

    invoke-static {p1, p2, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v2

    if-ltz v2, :cond_6e

    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader;->NEW_NAME:[B

    invoke-static {p1, v0, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v2

    if-ltz v2, :cond_6e

    .line 192
    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v2

    if-lt v2, p3, :cond_63

    return p3

    .line 195
    :cond_63
    invoke-static {p1, v2, p3}, Lorg/eclipse/jgit/patch/FileHeader;->isHunkHdr([BII)I

    move-result v2

    if-ne v2, v1, :cond_6e

    .line 196
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/patch/Patch;->parseTraditionalPatch([BII)I

    move-result p1

    return p1

    :cond_6e
    :goto_6e
    move p2, v0

    goto :goto_0
.end method

.method private parseGitBinary(Lorg/eclipse/jgit/patch/FileHeader;II)I
    .registers 6

    .line 320
    new-instance v0, Lorg/eclipse/jgit/patch/BinaryHunk;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/patch/BinaryHunk;-><init>(Lorg/eclipse/jgit/patch/FileHeader;I)V

    .line 321
    invoke-virtual {v0, p2, p3}, Lorg/eclipse/jgit/patch/BinaryHunk;->parseHunk(II)I

    move-result v1

    if-gez v1, :cond_17

    .line 325
    iget-object p1, p1, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->missingForwardImageInGITBinaryPatch:Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/patch/Patch;->error([BILjava/lang/String;)V

    return p2

    .line 329
    :cond_17
    iput v1, v0, Lorg/eclipse/jgit/patch/BinaryHunk;->endOffset:I

    .line 330
    iput-object v0, p1, Lorg/eclipse/jgit/patch/FileHeader;->forwardBinaryHunk:Lorg/eclipse/jgit/patch/BinaryHunk;

    .line 332
    new-instance p2, Lorg/eclipse/jgit/patch/BinaryHunk;

    invoke-direct {p2, p1, v1}, Lorg/eclipse/jgit/patch/BinaryHunk;-><init>(Lorg/eclipse/jgit/patch/FileHeader;I)V

    .line 333
    invoke-virtual {p2, v1, p3}, Lorg/eclipse/jgit/patch/BinaryHunk;->parseHunk(II)I

    move-result p3

    if-ltz p3, :cond_2b

    .line 336
    iput p3, p2, Lorg/eclipse/jgit/patch/BinaryHunk;->endOffset:I

    .line 337
    iput-object p2, p1, Lorg/eclipse/jgit/patch/FileHeader;->reverseBinaryHunk:Lorg/eclipse/jgit/patch/BinaryHunk;

    move v1, p3

    :cond_2b
    return v1
.end method

.method private parseHunks(Lorg/eclipse/jgit/patch/FileHeader;II)I
    .registers 9

    .line 249
    iget-object v0, p1, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    :goto_2
    if-lt p2, p3, :cond_5

    goto :goto_31

    .line 255
    :cond_5
    sget-object v1, Lorg/eclipse/jgit/patch/Patch;->DIFF_GIT:[B

    invoke-static {v0, p2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_e

    goto :goto_31

    .line 257
    :cond_e
    sget-object v1, Lorg/eclipse/jgit/patch/Patch;->DIFF_CC:[B

    invoke-static {v0, p2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_17

    goto :goto_31

    .line 259
    :cond_17
    sget-object v1, Lorg/eclipse/jgit/patch/Patch;->DIFF_COMBINED:[B

    invoke-static {v0, p2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_20

    goto :goto_31

    .line 261
    :cond_20
    sget-object v1, Lorg/eclipse/jgit/patch/FileHeader;->OLD_NAME:[B

    invoke-static {v0, p2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_29

    goto :goto_31

    .line 263
    :cond_29
    sget-object v1, Lorg/eclipse/jgit/patch/FileHeader;->NEW_NAME:[B

    invoke-static {v0, p2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_4e

    .line 307
    :goto_31
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_4d

    .line 308
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getPatchType()Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    move-result-object p3

    sget-object v0, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->UNIFIED:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    if-ne p3, v0, :cond_4d

    .line 309
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->hasMetaDataChanges()Z

    move-result p3

    if-nez p3, :cond_4d

    .line 313
    sget-object p3, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    iput-object p3, p1, Lorg/eclipse/jgit/patch/FileHeader;->patchType:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    :cond_4d
    return p2

    .line 266
    :cond_4e
    invoke-static {v0, p2, p3}, Lorg/eclipse/jgit/patch/FileHeader;->isHunkHdr([BII)I

    move-result v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getParentCount()I

    move-result v2

    if-ne v1, v2, :cond_8c

    .line 267
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/patch/FileHeader;->newHunkHeader(I)Lorg/eclipse/jgit/patch/HunkHeader;

    move-result-object p2

    .line 268
    invoke-virtual {p2}, Lorg/eclipse/jgit/patch/HunkHeader;->parseHeader()V

    .line 269
    invoke-virtual {p2, p0, p3}, Lorg/eclipse/jgit/patch/HunkHeader;->parseBody(Lorg/eclipse/jgit/patch/Patch;I)I

    move-result v1

    .line 270
    iput v1, p2, Lorg/eclipse/jgit/patch/HunkHeader;->endOffset:I

    .line 271
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/patch/FileHeader;->addHunk(Lorg/eclipse/jgit/patch/HunkHeader;)V

    if-ge v1, p3, :cond_89

    .line 273
    aget-byte p2, v0, v1

    const/16 v2, 0xa

    if-eq p2, v2, :cond_89

    const/16 v2, 0x40

    if-eq p2, v2, :cond_89

    const/16 v2, 0x64

    if-eq p2, v2, :cond_89

    .line 279
    sget-object p2, Lorg/eclipse/jgit/patch/Patch;->SIG_FOOTER:[B

    invoke-static {v0, v1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result p2

    if-gez p2, :cond_89

    .line 280
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unexpectedHunkTrailer:Ljava/lang/String;

    invoke-virtual {p0, v0, v1, p2}, Lorg/eclipse/jgit/patch/Patch;->warn([BILjava/lang/String;)V

    :cond_89
    move p2, v1

    goto/16 :goto_2

    .line 286
    :cond_8c
    invoke-static {v0, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    .line 287
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_ab

    sget-object v2, Lorg/eclipse/jgit/patch/Patch;->GIT_BINARY:[B

    invoke-static {v0, p2, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v2

    if-ltz v2, :cond_ab

    .line 288
    sget-object p2, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->GIT_BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    iput-object p2, p1, Lorg/eclipse/jgit/patch/FileHeader;->patchType:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    .line 289
    invoke-direct {p0, p1, v1, p3}, Lorg/eclipse/jgit/patch/Patch;->parseGitBinary(Lorg/eclipse/jgit/patch/FileHeader;II)I

    move-result p1

    return p1

    .line 292
    :cond_ab
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_89

    sget-object v2, Lorg/eclipse/jgit/patch/Patch;->BIN_TRAILER:[B

    array-length v3, v2

    sub-int v4, v1, p2

    if-ge v3, v4, :cond_89

    .line 293
    array-length v3, v2

    sub-int v3, v1, v3

    invoke-static {v0, v3, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v2

    if-ltz v2, :cond_89

    .line 294
    sget-object v2, Lorg/eclipse/jgit/patch/Patch;->BIN_HEADERS:[[B

    invoke-static {v0, p2, v2}, Lorg/eclipse/jgit/patch/Patch;->matchAny([BI[[B)Z

    move-result p2

    if-eqz p2, :cond_89

    .line 297
    sget-object p2, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    iput-object p2, p1, Lorg/eclipse/jgit/patch/FileHeader;->patchType:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    return v1
.end method

.method private parseTraditionalPatch([BII)I
    .registers 5

    .line 233
    new-instance v0, Lorg/eclipse/jgit/patch/FileHeader;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/patch/FileHeader;-><init>([BI)V

    .line 234
    invoke-virtual {v0, p2, p3}, Lorg/eclipse/jgit/patch/FileHeader;->parseTraditionalHeaders(II)I

    move-result p1

    .line 235
    invoke-direct {p0, v0, p1, p3}, Lorg/eclipse/jgit/patch/Patch;->parseHunks(Lorg/eclipse/jgit/patch/FileHeader;II)I

    move-result p1

    .line 236
    iput p1, v0, Lorg/eclipse/jgit/patch/FileHeader;->endOffset:I

    .line 237
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/patch/Patch;->addFile(Lorg/eclipse/jgit/patch/FileHeader;)V

    return p1
.end method

.method private static readFully(Ljava/io/InputStream;)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 122
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    const v2, 0x7fffffff

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(I)V
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1a

    .line 123
    :try_start_9
    invoke-virtual {v1, p0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->copy(Ljava/io/InputStream;)V

    .line 124
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toByteArray()[B

    move-result-object p0
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_14

    .line 125
    :try_start_10
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->close()V

    return-object p0

    :catchall_14
    move-exception p0

    move-object v0, p0

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->close()V

    throw v0
    :try_end_1a
    .catchall {:try_start_10 .. :try_end_1a} :catchall_1a

    :catchall_1a
    move-exception p0

    if-eqz v0, :cond_23

    if-eq v0, p0, :cond_22

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_22
    move-object p0, v0

    :cond_23
    throw p0
.end method

.method private static skipFile([BI)I
    .registers 3

    .line 242
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    .line 243
    sget-object v0, Lorg/eclipse/jgit/patch/FileHeader;->OLD_NAME:[B

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v0

    if-ltz v0, :cond_10

    .line 244
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    :cond_10
    return p1
.end method


# virtual methods
.method public addError(Lorg/eclipse/jgit/patch/FormatError;)V
    .registers 3

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/patch/Patch;->errors:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addFile(Lorg/eclipse/jgit/patch/FileHeader;)V
    .registers 3

    .line 72
    iget-object v0, p0, Lorg/eclipse/jgit/patch/Patch;->files:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method error([BILjava/lang/String;)V
    .registers 6

    .line 348
    new-instance v0, Lorg/eclipse/jgit/patch/FormatError;

    sget-object v1, Lorg/eclipse/jgit/patch/FormatError$Severity;->ERROR:Lorg/eclipse/jgit/patch/FormatError$Severity;

    invoke-direct {v0, p1, p2, v1, p3}, Lorg/eclipse/jgit/patch/FormatError;-><init>([BILorg/eclipse/jgit/patch/FormatError$Severity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/patch/Patch;->addError(Lorg/eclipse/jgit/patch/FormatError;)V

    return-void
.end method

.method public getErrors()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/patch/FormatError;",
            ">;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/patch/Patch;->errors:Ljava/util/List;

    return-object v0
.end method

.method public getFiles()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/patch/FileHeader;",
            ">;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lorg/eclipse/jgit/patch/Patch;->files:Ljava/util/List;

    return-object v0
.end method

.method public parse(Ljava/io/InputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    invoke-static {p1}, Lorg/eclipse/jgit/patch/Patch;->readFully(Ljava/io/InputStream;)[B

    move-result-object p1

    const/4 v0, 0x0

    .line 118
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/patch/Patch;->parse([BII)V

    return-void
.end method

.method public parse([BII)V
    .registers 4

    :goto_0
    if-lt p2, p3, :cond_3

    return-void

    .line 145
    :cond_3
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/patch/Patch;->parseFile([BII)I

    move-result p2

    goto :goto_0
.end method

.method warn([BILjava/lang/String;)V
    .registers 6

    .line 344
    new-instance v0, Lorg/eclipse/jgit/patch/FormatError;

    sget-object v1, Lorg/eclipse/jgit/patch/FormatError$Severity;->WARNING:Lorg/eclipse/jgit/patch/FormatError$Severity;

    invoke-direct {v0, p1, p2, v1, p3}, Lorg/eclipse/jgit/patch/FormatError;-><init>([BILorg/eclipse/jgit/patch/FormatError$Severity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/patch/Patch;->addError(Lorg/eclipse/jgit/patch/FormatError;)V

    return-void
.end method
