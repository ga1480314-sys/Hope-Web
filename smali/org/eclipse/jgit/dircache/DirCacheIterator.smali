###### Class org.eclipse.jgit.dircache.DirCacheIterator (org.eclipse.jgit.dircache.DirCacheIterator)
.class public Lorg/eclipse/jgit/dircache/DirCacheIterator;
.super Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
.source "DirCacheIterator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/dircache/DirCacheIterator$LazyLoadingAttributesNode;
    }
.end annotation


# static fields
.field private static final DOT_GIT_ATTRIBUTES_BYTES:[B


# instance fields
.field protected final cache:Lorg/eclipse/jgit/dircache/DirCache;

.field protected currentEntry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

.field protected currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

.field private nextSubtreePos:I

.field protected ptr:I

.field private final subtreeId:[B

.field private final tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

.field private final treeEnd:I

.field private final treeStart:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, ".gitattributes"

    .line 47
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 46
    sput-object v0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->DOT_GIT_ATTRIBUTES_BYTES:[B

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/dircache/DirCache;)V
    .registers 3

    .line 86
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>()V

    .line 87
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    const/4 v0, 0x1

    .line 88
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCache;->getCacheTree(Z)Lorg/eclipse/jgit/dircache/DirCacheTree;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    const/4 v0, 0x0

    .line 89
    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->treeStart:I

    .line 90
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getEntrySpan()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->treeEnd:I

    const/16 p1, 0x14

    new-array p1, p1, [B

    .line 91
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->subtreeId:[B

    .line 92
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->eof()Z

    move-result p1

    if-nez p1, :cond_24

    .line 93
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->parseEntry()V

    :cond_24
    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/dircache/DirCacheIterator;Lorg/eclipse/jgit/dircache/DirCacheTree;)V
    .registers 5

    .line 97
    iget-object v0, p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;->path:[B

    iget v1, p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathLen:I

    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;[BI)V

    .line 98
    iget-object v0, p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    .line 99
    iput-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 100
    iget v0, p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->treeStart:I

    .line 101
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getEntrySpan()I

    move-result p2

    add-int/2addr v0, p2

    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->treeEnd:I

    .line 102
    iget-object p2, p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;->subtreeId:[B

    iput-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->subtreeId:[B

    .line 103
    iget p1, p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    iput p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    .line 104
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->parseEntry()V

    return-void
.end method

.method private parseEntry()V
    .registers 2

    const/4 v0, 0x1

    .line 207
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->parseEntry(Z)V

    return-void
.end method

.method private parseEntry(Z)V
    .registers 6

    .line 211
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(I)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentEntry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 212
    iget-object v0, v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    if-nez p1, :cond_2b

    .line 215
    iget p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->nextSubtreePos:I

    if-lez p1, :cond_2b

    .line 216
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getChild(I)Lorg/eclipse/jgit/dircache/DirCacheTree;

    move-result-object p1

    .line 217
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathOffset:I

    array-length v2, v0

    invoke-virtual {p1, v0, v1, v2}, Lorg/eclipse/jgit/dircache/DirCacheTree;->contains([BII)Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 218
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->nextSubtreePos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->nextSubtreePos:I

    .line 219
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 223
    :cond_2b
    iget p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->nextSubtreePos:I

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getChildCount()I

    move-result v1

    if-eq p1, v1, :cond_72

    .line 224
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->tree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->nextSubtreePos:I

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getChild(I)Lorg/eclipse/jgit/dircache/DirCacheTree;

    move-result-object p1

    .line 225
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathOffset:I

    array-length v2, v0

    invoke-virtual {p1, v0, v1, v2}, Lorg/eclipse/jgit/dircache/DirCacheTree;->contains([BII)Z

    move-result v1

    if-eqz v1, :cond_72

    .line 229
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 230
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->nextSubtreePos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->nextSubtreePos:I

    .line 232
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheTree;->isValid()Z

    move-result v1

    if-eqz v1, :cond_5e

    .line 233
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->subtreeId:[B

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/lib/ObjectId;->copyRawTo([BI)V

    .line 234
    :cond_5e
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->mode:I

    .line 235
    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->path:[B

    .line 236
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathOffset:I

    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheTree;->nameLength()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathLen:I

    return-void

    .line 244
    :cond_72
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentEntry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawMode()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->mode:I

    .line 245
    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->path:[B

    .line 246
    array-length p1, v0

    iput p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathLen:I

    const/4 p1, 0x0

    .line 247
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 249
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->path:[B

    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathOffset:I

    sget-object v1, Lorg/eclipse/jgit/dircache/DirCacheIterator;->DOT_GIT_ATTRIBUTES_BYTES:[B

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result p1

    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->path:[B

    array-length v0, v0

    if-ne p1, v0, :cond_9e

    .line 250
    new-instance p1, Lorg/eclipse/jgit/dircache/DirCacheIterator$LazyLoadingAttributesNode;

    .line 251
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentEntry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheIterator$LazyLoadingAttributesNode;-><init>(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 250
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    :cond_9e
    return-void
.end method


# virtual methods
.method public back(I)V
    .registers 4

    :cond_0
    :goto_0
    add-int/lit8 p1, p1, -0x1

    if-gez p1, :cond_5

    return-void

    .line 197
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-eqz v0, :cond_f

    .line 198
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->nextSubtreePos:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->nextSubtreePos:I

    .line 199
    :cond_f
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    const/4 v0, 0x0

    .line 200
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->parseEntry(Z)V

    .line 201
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-eqz v0, :cond_0

    .line 202
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getEntrySpan()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    goto :goto_0
.end method

.method public createEmptyTreeIterator()Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;
    .registers 5

    .line 120
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathLen:I

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x80

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [B

    .line 121
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->path:[B

    const/4 v2, 0x0

    iget v3, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathLen:I

    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 122
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathLen:I

    const/16 v2, 0x2f

    aput-byte v2, v0, v1

    .line 123
    new-instance v1, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->pathLen:I

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v1, p0, v0, v2}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;[BI)V

    return-object v1
.end method

.method public createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-eqz p1, :cond_a

    .line 114
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCacheIterator;Lorg/eclipse/jgit/dircache/DirCacheTree;)V

    return-object v0

    .line 112
    :cond_a
    new-instance p1, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    const-string v1, "tree"

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p1
.end method

.method public eof()Z
    .registers 3

    .line 176
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->treeEnd:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public first()Z
    .registers 3

    .line 170
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->treeStart:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;
    .registers 2

    .line 261
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-nez v0, :cond_7

    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentEntry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return-object v0
.end method

.method public getEntryAttributesNode(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 278
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    instance-of v0, v0, Lorg/eclipse/jgit/dircache/DirCacheIterator$LazyLoadingAttributesNode;

    if-eqz v0, :cond_10

    .line 279
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    check-cast v0, Lorg/eclipse/jgit/dircache/DirCacheIterator$LazyLoadingAttributesNode;

    .line 280
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/dircache/DirCacheIterator$LazyLoadingAttributesNode;->load(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object p1

    .line 279
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    .line 281
    :cond_10
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    return-object p1
.end method

.method public hasId()Z
    .registers 2

    .line 129
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-eqz v0, :cond_9

    .line 130
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->isValid()Z

    move-result v0

    return v0

    .line 131
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentEntry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    return v0

    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method public idBuffer()[B
    .registers 2

    .line 137
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-eqz v0, :cond_10

    .line 138
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->isValid()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->subtreeId:[B

    goto :goto_f

    :cond_d
    sget-object v0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->zeroid:[B

    :goto_f
    return-object v0

    .line 139
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentEntry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

    if-eqz v0, :cond_19

    .line 140
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->idBuffer()[B

    move-result-object v0

    return-object v0

    .line 141
    :cond_19
    sget-object v0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->zeroid:[B

    return-object v0
.end method

.method public idOffset()I
    .registers 3

    .line 147
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 149
    :cond_6
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentEntry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

    if-eqz v0, :cond_f

    .line 150
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->idOffset()I

    move-result v0

    return v0

    :cond_f
    return v1
.end method

.method public next(I)V
    .registers 4

    :goto_0
    add-int/lit8 p1, p1, -0x1

    if-gez p1, :cond_5

    goto :goto_1f

    .line 183
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-eqz v0, :cond_13

    .line 184
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getEntrySpan()I

    move-result v0

    add-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    goto :goto_19

    .line 186
    :cond_13
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    .line 187
    :goto_19
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->eof()Z

    move-result v0

    if-eqz v0, :cond_20

    :goto_1f
    return-void

    .line 189
    :cond_20
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->parseEntry()V

    goto :goto_0
.end method

.method public reset()V
    .registers 2

    .line 157
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->first()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 158
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->treeStart:I

    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->ptr:I

    const/4 v0, 0x0

    .line 159
    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->nextSubtreePos:I

    const/4 v0, 0x0

    .line 160
    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentEntry:Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 161
    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 162
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->eof()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 163
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->parseEntry()V

    :cond_1b
    return-void
.end method

###### Class org.eclipse.jgit.dircache.DirCacheIterator.LazyLoadingAttributesNode (org.eclipse.jgit.dircache.DirCacheIterator$LazyLoadingAttributesNode)
.class Lorg/eclipse/jgit/dircache/DirCacheIterator$LazyLoadingAttributesNode;
.super Lorg/eclipse/jgit/attributes/AttributesNode;
.source "DirCacheIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/dircache/DirCacheIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LazyLoadingAttributesNode"
.end annotation


# instance fields
.field final objectId:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 3

    .line 292
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>(Ljava/util/List;)V

    .line 293
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator$LazyLoadingAttributesNode;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method


# virtual methods
.method load(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 298
    new-instance v0, Lorg/eclipse/jgit/attributes/AttributesNode;

    invoke-direct {v0}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>()V

    .line 299
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator$LazyLoadingAttributesNode;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_2c

    .line 301
    :try_start_e
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object p1
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_22

    .line 302
    :try_start_12
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/attributes/AttributesNode;->parse(Ljava/io/InputStream;)V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_1b

    if-eqz p1, :cond_2c

    .line 303
    :try_start_17
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    goto :goto_2c

    :catchall_1b
    move-exception v1

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_21
    throw v1
    :try_end_22
    .catchall {:try_start_17 .. :try_end_22} :catchall_22

    :catchall_22
    move-exception p1

    if-eqz v1, :cond_2b

    if-eq v1, p1, :cond_2a

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2a
    move-object p1, v1

    :cond_2b
    throw p1

    .line 305
    :cond_2c
    :goto_2c
    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/AttributesNode;->getRules()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_37

    move-object v0, v1

    :cond_37
    return-object v0
.end method
