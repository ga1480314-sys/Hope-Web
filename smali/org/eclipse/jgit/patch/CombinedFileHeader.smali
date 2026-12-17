###### Class org.eclipse.jgit.patch.CombinedFileHeader (org.eclipse.jgit.patch.CombinedFileHeader)
.class public Lorg/eclipse/jgit/patch/CombinedFileHeader;
.super Lorg/eclipse/jgit/patch/FileHeader;
.source "CombinedFileHeader.java"


# static fields
.field private static final MODE:[B


# instance fields
.field private oldIds:[Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

.field private oldModes:[Lorg/eclipse/jgit/lib/FileMode;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "mode "

    .line 33
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->MODE:[B

    return-void
.end method

.method constructor <init>([BI)V
    .registers 3

    .line 40
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/patch/FileHeader;-><init>([BI)V

    return-void
.end method

.method private parseDeletedFileMode(II)V
    .registers 7

    .line 213
    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v0, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const/4 v0, 0x0

    :goto_5
    if-lt p1, p2, :cond_8

    goto :goto_12

    .line 216
    :cond_8
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    const/16 v2, 0x2c

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v1

    if-gt p2, v1, :cond_1f

    .line 222
    :goto_12
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldModes:[Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    aput-object p1, v1, v0

    .line 223
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    return-void

    .line 219
    :cond_1f
    iget-object v2, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldModes:[Lorg/eclipse/jgit/lib/FileMode;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p0, p1, v1}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    aput-object p1, v2, v0

    move p1, v1

    move v0, v3

    goto :goto_5
.end method

.method private parseModeLine(II)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    if-lt p1, p2, :cond_4

    goto :goto_e

    .line 199
    :cond_4
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    const/16 v2, 0x2c

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v1

    if-gt p2, v1, :cond_27

    .line 205
    :goto_e
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    const/16 v2, 0x2e

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v1

    .line 206
    iget-object v2, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldModes:[Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p0, p1, v1}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    aput-object p1, v2, v0

    add-int/lit8 v1, v1, 0x1

    .line 207
    invoke-virtual {p0, v1, p2}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    return-void

    .line 202
    :cond_27
    iget-object v2, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldModes:[Lorg/eclipse/jgit/lib/FileMode;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p0, p1, v1}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseFileMode(II)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    aput-object p1, v2, v0

    move p1, v1

    move v0, v3

    goto :goto_1
.end method


# virtual methods
.method public getHunks()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/patch/CombinedHunkHeader;",
            ">;"
        }
    .end annotation

    .line 47
    invoke-super {p0}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 2

    const/4 v0, 0x0

    .line 90
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->getOldId(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    return-object v0
.end method

.method public getOldId(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 3

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldIds:[Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getOldMode()Lorg/eclipse/jgit/lib/FileMode;
    .registers 2

    const/4 v0, 0x0

    .line 68
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->getOldMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    return-object v0
.end method

.method public getOldMode(I)Lorg/eclipse/jgit/lib/FileMode;
    .registers 3

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldModes:[Lorg/eclipse/jgit/lib/FileMode;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getParentCount()I
    .registers 2

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldIds:[Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    array-length v0, v0

    return v0
.end method

.method public getScriptText(Ljava/nio/charset/Charset;Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 4

    .line 107
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->getParentCount()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Ljava/nio/charset/Charset;

    .line 108
    invoke-static {v0, p1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 109
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->getParentCount()I

    move-result p1

    aput-object p2, v0, p1

    .line 110
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->getScriptText([Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getScriptText([Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 2

    .line 120
    invoke-super {p0, p1}, Lorg/eclipse/jgit/patch/FileHeader;->getScriptText([Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method newHunkHeader(I)Lorg/eclipse/jgit/patch/HunkHeader;
    .registers 3

    .line 191
    new-instance v0, Lorg/eclipse/jgit/patch/CombinedHunkHeader;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/patch/CombinedHunkHeader;-><init>(Lorg/eclipse/jgit/patch/CombinedFileHeader;I)V

    return-object v0
.end method

.method parseGitHeaders(II)I
    .registers 6

    :goto_0
    if-lt p1, p2, :cond_4

    goto/16 :goto_73

    .line 126
    :cond_4
    iget-object v0, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v0

    .line 127
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    invoke-static {v1, p1, p2}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->isHunkHdr([BII)I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_14

    goto :goto_73

    .line 131
    :cond_14
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/CombinedFileHeader;->OLD_NAME:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_22

    .line 132
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseOldName(II)V

    goto :goto_71

    .line 134
    :cond_22
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/CombinedFileHeader;->NEW_NAME:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_30

    .line 135
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseNewName(II)V

    goto :goto_71

    .line 137
    :cond_30
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/CombinedFileHeader;->INDEX:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_42

    .line 138
    sget-object v1, Lorg/eclipse/jgit/patch/CombinedFileHeader;->INDEX:[B

    array-length v1, v1

    add-int/2addr p1, v1

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseIndexLine(II)V

    goto :goto_71

    .line 140
    :cond_42
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/CombinedFileHeader;->MODE:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_52

    .line 141
    array-length v1, v2

    add-int/2addr p1, v1

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseModeLine(II)V

    goto :goto_71

    .line 143
    :cond_52
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/CombinedFileHeader;->NEW_FILE_MODE:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_60

    .line 144
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseNewFileMode(II)V

    goto :goto_71

    .line 146
    :cond_60
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    sget-object v2, Lorg/eclipse/jgit/patch/CombinedFileHeader;->DELETED_FILE_MODE:[B

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_73

    .line 147
    sget-object v1, Lorg/eclipse/jgit/patch/CombinedFileHeader;->DELETED_FILE_MODE:[B

    array-length v1, v1

    add-int/2addr p1, v1

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/patch/CombinedFileHeader;->parseDeletedFileMode(II)V

    :goto_71
    move p1, v0

    goto :goto_0

    :cond_73
    :goto_73
    return p1
.end method

.method protected parseIndexLine(II)V
    .registers 8

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_5
    if-lt p1, p2, :cond_8

    goto :goto_12

    .line 166
    :cond_8
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    const/16 v2, 0x2c

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v1

    if-gt p2, v1, :cond_4b

    .line 173
    :goto_12
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    iput-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldIds:[Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 174
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 175
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    const/16 v2, 0x2e

    invoke-static {v1, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v1

    .line 176
    iget-object v2, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldIds:[Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v3, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    add-int/lit8 v4, v1, -0x1

    invoke-static {v3, p1, v4}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromString([BII)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    aput-object p1, v2, v0

    .line 177
    iget-object p1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p2, p2, -0x1

    invoke-static {p1, v1, p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromString([BII)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 178
    iget-object p1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldIds:[Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    array-length p1, p1

    new-array p1, p1, [Lorg/eclipse/jgit/lib/FileMode;

    iput-object p1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldModes:[Lorg/eclipse/jgit/lib/FileMode;

    return-void

    .line 169
    :cond_4b
    iget-object v2, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->buf:[B

    add-int/lit8 v3, v1, -0x1

    invoke-static {v2, p1, v3}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromString([BII)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move p1, v1

    goto :goto_5
.end method

.method protected parseNewFileMode(II)V
    .registers 6

    const/4 v0, 0x0

    .line 184
    :goto_1
    iget-object v1, p0, Lorg/eclipse/jgit/patch/CombinedFileHeader;->oldModes:[Lorg/eclipse/jgit/lib/FileMode;

    array-length v2, v1

    if-lt v0, v2, :cond_a

    .line 186
    invoke-super {p0, p1, p2}, Lorg/eclipse/jgit/patch/FileHeader;->parseNewFileMode(II)V

    return-void

    .line 185
    :cond_a
    sget-object v2, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method
