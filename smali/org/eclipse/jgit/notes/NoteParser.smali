###### Class org.eclipse.jgit.notes.NoteParser (org.eclipse.jgit.notes.NoteParser)
.class final Lorg/eclipse/jgit/notes/NoteParser;
.super Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
.source "NoteParser.java"


# instance fields
.field private firstNonNote:Lorg/eclipse/jgit/notes/NonNoteEntry;

.field private lastNonNote:Lorg/eclipse/jgit/notes/NonNoteEntry;

.field private final pathPadding:I

.field private final prefixLen:I


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>([BLorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 72
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->length()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/notes/NoteParser;->prefixLen:I

    const/4 p2, 0x0

    if-lez p1, :cond_16

    const/4 p3, 0x1

    goto :goto_17

    :cond_16
    move p3, p2

    .line 76
    :goto_17
    iput p3, p0, Lorg/eclipse/jgit/notes/NoteParser;->pathPadding:I

    if-lez p3, :cond_22

    .line 78
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteParser;->path:[B

    iget-object v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->path:[B

    invoke-static {v0, p2, v1, p3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_22
    return-void
.end method

.method private isHex()Z
    .registers 3

    .line 176
    :try_start_0
    iget v0, p0, Lorg/eclipse/jgit/notes/NoteParser;->pathOffset:I

    :goto_2
    iget v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->pathLen:I

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 177
    :cond_8
    iget-object v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->path:[B

    aget-byte v1, v1, v0

    invoke-static {v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt4(B)I
    :try_end_f
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_f} :catch_12

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :catch_12
    const/4 v0, 0x0

    return v0
.end method

.method private isTree()Z
    .registers 3

    .line 171
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->mode:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v0

    return v0
.end method

.method private parse()Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 3

    .line 82
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->parseTree()Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v0

    .line 83
    iget-object v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->firstNonNote:Lorg/eclipse/jgit/notes/NonNoteEntry;

    iput-object v1, v0, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    return-object v0
.end method

.method static parse(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    new-instance v0, Lorg/eclipse/jgit/notes/NoteParser;

    invoke-direct {v0, p0, p2, p1}, Lorg/eclipse/jgit/notes/NoteParser;-><init>(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ObjectId;)V

    invoke-direct {v0}, Lorg/eclipse/jgit/notes/NoteParser;->parse()Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p0

    return-object p0
.end method

.method private parseFanoutCell()I
    .registers 5

    .line 144
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteParser;->getNameLength()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, -0x1

    if-ne v0, v1, :cond_2a

    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->isTree()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 146
    :try_start_e
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteParser;->path:[B

    iget v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->pathOffset:I

    add-int/lit8 v1, v1, 0x0

    aget-byte v0, v0, v1

    invoke-static {v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt4(B)I

    move-result v0

    shl-int/lit8 v0, v0, 0x4

    .line 147
    iget-object v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->path:[B

    iget v3, p0, Lorg/eclipse/jgit/notes/NoteParser;->pathOffset:I

    add-int/lit8 v3, v3, 0x1

    aget-byte v1, v1, v3

    invoke-static {v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt4(B)I

    move-result v1
    :try_end_28
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_e .. :try_end_28} :catch_2a

    or-int/2addr v0, v1

    return v0

    :catch_2a
    :cond_2a
    return v2
.end method

.method private parseFanoutTree()Lorg/eclipse/jgit/notes/FanoutBucket;
    .registers 4

    .line 130
    new-instance v0, Lorg/eclipse/jgit/notes/FanoutBucket;

    iget v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->prefixLen:I

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/notes/FanoutBucket;-><init>(I)V

    .line 132
    :goto_7
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteParser;->eof()Z

    move-result v1

    if-eqz v1, :cond_e

    return-object v0

    .line 133
    :cond_e
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->parseFanoutCell()I

    move-result v1

    if-ltz v1, :cond_1c

    .line 135
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/notes/FanoutBucket;->setBucket(ILorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_1f

    .line 137
    :cond_1c
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->storeNonNote()V

    :goto_1f
    const/4 v1, 0x1

    .line 132
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/notes/NoteParser;->next(I)V

    goto :goto_7
.end method

.method private parseLeafTree()Lorg/eclipse/jgit/notes/LeafBucket;
    .registers 4

    .line 104
    new-instance v0, Lorg/eclipse/jgit/notes/LeafBucket;

    iget v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->prefixLen:I

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/notes/LeafBucket;-><init>(I)V

    .line 105
    new-instance v1, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    .line 107
    :goto_c
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteParser;->eof()Z

    move-result v2

    if-eqz v2, :cond_13

    return-object v0

    .line 108
    :cond_13
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/notes/NoteParser;->parseObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 109
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/notes/LeafBucket;->parseOneEntry(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_24

    .line 111
    :cond_21
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->storeNonNote()V

    :goto_24
    const/4 v2, 0x1

    .line 107
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/notes/NoteParser;->next(I)V

    goto :goto_c
.end method

.method private parseObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;)Z
    .registers 5

    .line 118
    iget v0, p0, Lorg/eclipse/jgit/notes/NoteParser;->pathLen:I

    iget v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->pathPadding:I

    add-int/lit8 v1, v1, 0x28

    const/4 v2, 0x0

    if-ne v0, v1, :cond_12

    .line 120
    :try_start_9
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteParser;->path:[B

    iget v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->pathPadding:I

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromString([BI)V
    :try_end_10
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_9 .. :try_end_10} :catch_12

    const/4 p1, 0x1

    return p1

    :catch_12
    :cond_12
    return v2
.end method

.method private parseTree()Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 3

    .line 88
    :goto_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteParser;->eof()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 100
    new-instance v0, Lorg/eclipse/jgit/notes/LeafBucket;

    iget v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->prefixLen:I

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/notes/LeafBucket;-><init>(I)V

    return-object v0

    .line 89
    :cond_e
    iget v0, p0, Lorg/eclipse/jgit/notes/NoteParser;->pathLen:I

    iget v1, p0, Lorg/eclipse/jgit/notes/NoteParser;->pathPadding:I

    add-int/lit8 v1, v1, 0x28

    if-ne v0, v1, :cond_21

    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->isHex()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 90
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->parseLeafTree()Lorg/eclipse/jgit/notes/LeafBucket;

    move-result-object v0

    return-object v0

    .line 92
    :cond_21
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteParser;->getNameLength()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_39

    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->isHex()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->isTree()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 93
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->parseFanoutTree()Lorg/eclipse/jgit/notes/FanoutBucket;

    move-result-object v0

    return-object v0

    .line 96
    :cond_39
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteParser;->storeNonNote()V

    const/4 v0, 0x1

    .line 88
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/notes/NoteParser;->next(I)V

    goto :goto_0
.end method

.method private storeNonNote()V
    .registers 5

    .line 156
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 157
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    .line 159
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteParser;->getNameLength()I

    move-result v2

    new-array v2, v2, [B

    const/4 v3, 0x0

    .line 160
    invoke-virtual {p0, v2, v3}, Lorg/eclipse/jgit/notes/NoteParser;->getName([BI)V

    .line 162
    new-instance v3, Lorg/eclipse/jgit/notes/NonNoteEntry;

    invoke-direct {v3, v2, v1, v0}, Lorg/eclipse/jgit/notes/NonNoteEntry;-><init>([BLorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 163
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteParser;->firstNonNote:Lorg/eclipse/jgit/notes/NonNoteEntry;

    if-nez v0, :cond_1d

    .line 164
    iput-object v3, p0, Lorg/eclipse/jgit/notes/NoteParser;->firstNonNote:Lorg/eclipse/jgit/notes/NonNoteEntry;

    .line 165
    :cond_1d
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteParser;->lastNonNote:Lorg/eclipse/jgit/notes/NonNoteEntry;

    if-eqz v0, :cond_23

    .line 166
    iput-object v3, v0, Lorg/eclipse/jgit/notes/NonNoteEntry;->next:Lorg/eclipse/jgit/notes/NonNoteEntry;

    .line 167
    :cond_23
    iput-object v3, p0, Lorg/eclipse/jgit/notes/NoteParser;->lastNonNote:Lorg/eclipse/jgit/notes/NonNoteEntry;

    return-void
.end method
