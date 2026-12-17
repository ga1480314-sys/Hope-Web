###### Class org.eclipse.jgit.treewalk.AbstractTreeIterator (org.eclipse.jgit.treewalk.AbstractTreeIterator)
.class public abstract Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
.super Ljava/lang/Object;
.source "AbstractTreeIterator.java"


# static fields
.field protected static final DEFAULT_PATH_SIZE:I = 0x80

.field protected static final zeroid:[B


# instance fields
.field protected attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

.field matchShift:I

.field matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

.field protected mode:I

.field public final parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

.field protected path:[B

.field protected pathLen:I

.field protected final pathOffset:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x14

    new-array v0, v0, [B

    .line 57
    sput-object v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->zeroid:[B

    return-void
.end method

.method protected constructor <init>()V
    .registers 2

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 128
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/16 v0, 0x80

    new-array v0, v0, [B

    .line 129
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    const/4 v0, 0x0

    .line 130
    iput v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;)V
    .registers 5

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 149
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 v0, 0x0

    const/16 v1, 0x80

    if-eqz p1, :cond_47

    .line 151
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_47

    .line 154
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p1}, Ljava/nio/CharBuffer;->wrap(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/nio/charset/Charset;->encode(Ljava/nio/CharBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 155
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    iput v2, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    add-int/lit8 v2, v2, 0x1

    .line 156
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-array v1, v1, [B

    iput-object v1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 157
    iget v2, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 158
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    iget v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    add-int/lit8 v1, v0, -0x1

    aget-byte v1, p1, v1

    const/16 v2, 0x2f

    if-eq v1, v2, :cond_42

    add-int/lit8 v1, v0, 0x1

    .line 159
    iput v1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    aput-byte v2, p1, v0

    .line 160
    :cond_42
    iget p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    iput p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    goto :goto_4d

    :cond_47
    new-array p1, v1, [B

    .line 162
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 163
    iput v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    :goto_4d
    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V
    .registers 4

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 205
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 206
    iget-object v0, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 207
    iget p1, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    .line 209
    array-length v0, v0

    if-le v1, v0, :cond_15

    .line 210
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->growPath(I)V

    .line 212
    :cond_15
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    add-int/lit8 v1, v1, -0x1

    const/16 v0, 0x2f

    aput-byte v0, p1, v1

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;[BI)V
    .registers 4

    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 233
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 234
    iput-object p2, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 235
    iput p3, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    return-void
.end method

.method protected constructor <init>([B)V
    .registers 5

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 183
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/16 v0, 0x80

    const/4 v1, 0x0

    if-eqz p1, :cond_37

    .line 185
    array-length v2, p1

    if-lez v2, :cond_37

    .line 186
    array-length v2, p1

    iput v2, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    add-int/lit8 v2, v2, 0x1

    .line 187
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 188
    iget v2, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    invoke-static {p1, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 189
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    iget v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    add-int/lit8 v1, v0, -0x1

    aget-byte v1, p1, v1

    const/16 v2, 0x2f

    if-eq v1, v2, :cond_32

    add-int/lit8 v1, v0, 0x1

    .line 190
    iput v1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    aput-byte v2, p1, v0

    .line 191
    :cond_32
    iget p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    iput p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    goto :goto_3d

    :cond_37
    new-array p1, v0, [B

    .line 193
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 194
    iput v1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    :goto_3d
    return-void
.end method

.method private static alreadyMatch(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I
    .registers 5

    .line 368
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 369
    iget-object p1, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-eqz v0, :cond_14

    if-nez p1, :cond_9

    goto :goto_14

    .line 372
    :cond_9
    iget-object v1, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iget-object v2, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v1, v2, :cond_12

    .line 373
    iget p0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    return p0

    :cond_12
    move-object p0, v0

    goto :goto_0

    :cond_14
    :goto_14
    const/4 p0, 0x0

    return p0
.end method

.method private pathCompare([BIIII)I
    .registers 14

    .line 361
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    iget v2, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    iget v3, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    move v1, p5

    move-object v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    .line 360
    invoke-static/range {v0 .. v7}, Lorg/eclipse/jgit/util/Paths;->compare([BIII[BIII)I

    move-result p1

    return p1
.end method

.method private setPathCapacity(II)V
    .registers 5

    .line 277
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 278
    new-array p1, p1, [B

    const/4 v1, 0x0

    .line 279
    invoke-static {v0, v1, p1, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object p2, p0

    :goto_9
    if-eqz p2, :cond_15

    .line 280
    iget-object v1, p2, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    if-eq v1, v0, :cond_10

    goto :goto_15

    .line 281
    :cond_10
    iput-object p1, p2, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 280
    iget-object p2, p2, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    goto :goto_9

    :cond_15
    :goto_15
    return-void
.end method


# virtual methods
.method public abstract back(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation
.end method

.method public createEmptyTreeIterator()Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;
    .registers 2

    .line 535
    new-instance v0, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    return-object v0
.end method

.method public abstract createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 559
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object p1

    return-object p1
.end method

.method protected ensurePathCapacity(II)V
    .registers 5

    .line 258
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    array-length v1, v0

    if-lt v1, p1, :cond_6

    return-void

    .line 261
    :cond_6
    array-length v0, v0

    :goto_7
    if-ge v0, p1, :cond_f

    if-gtz v0, :cond_c

    goto :goto_f

    :cond_c
    shl-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 265
    :cond_f
    :goto_f
    invoke-direct {p0, v0, p2}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->setPathCapacity(II)V

    return-void
.end method

.method public abstract eof()Z
.end method

.method public findFile(Ljava/lang/String;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 316
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->findFile([B)Z

    move-result p1

    return p1
.end method

.method public findFile([B)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 330
    :goto_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const/4 v4, 0x0

    .line 331
    array-length v5, p1

    const/4 v6, 0x0

    iget v7, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathCompare([BIIII)I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_17

    return v2

    :cond_17
    if-lez v0, :cond_1a

    return v1

    .line 330
    :cond_1a
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V

    goto :goto_0
.end method

.method public abstract first()Z
.end method

.method public getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;
    .registers 2

    .line 427
    iget v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-static {v0}, Lorg/eclipse/jgit/lib/FileMode;->fromBits(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    return-object v0
.end method

.method public getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3

    .line 408
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idBuffer()[B

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idOffset()I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public getEntryObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;)V
    .registers 4

    .line 418
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idBuffer()[B

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idOffset()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([BI)V

    return-void
.end method

.method public getEntryPathBuffer()[B
    .registers 2

    .line 457
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    return-object v0
.end method

.method public getEntryPathHashCode()I
    .registers 5

    .line 479
    iget v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    add-int/lit8 v0, v0, -0x10

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_9
    iget v2, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    if-lt v0, v2, :cond_e

    return v1

    .line 480
    :cond_e
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    aget-byte v2, v2, v0

    const/16 v3, 0x20

    if-eq v2, v3, :cond_1b

    ushr-int/lit8 v1, v1, 0x2

    shl-int/lit8 v2, v2, 0x18

    add-int/2addr v1, v2

    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_9
.end method

.method public getEntryPathLength()I
    .registers 2

    .line 466
    iget v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    return v0
.end method

.method public getEntryPathString()Ljava/lang/String;
    .registers 2

    .line 445
    invoke-static {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->pathOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getEntryRawMode()I
    .registers 2

    .line 436
    iget v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    return v0
.end method

.method public getName([BI)V
    .registers 6

    .line 718
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    iget v1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    iget v2, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    sub-int/2addr v2, v1

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public getNameLength()I
    .registers 3

    .line 692
    iget v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    iget v1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getNameOffset()I
    .registers 2

    .line 703
    iget v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    return v0
.end method

.method protected growPath(I)V
    .registers 3

    .line 246
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    array-length v0, v0

    shl-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->setPathCapacity(II)V

    return-void
.end method

.method public abstract hasId()Z
.end method

.method public abstract idBuffer()[B
.end method

.method public idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z
    .registers 5

    .line 391
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idBuffer()[B

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idOffset()I

    move-result v1

    .line 392
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idBuffer()[B

    move-result-object v2

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idOffset()I

    move-result p1

    .line 391
    invoke-static {v0, v1, v2, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals([BI[BI)Z

    move-result p1

    return p1
.end method

.method public abstract idOffset()I
.end method

.method public isWorkTree()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected needsStopWalk()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public abstract next(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation
.end method

.method public pathCompare(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I
    .registers 3

    .line 293
    iget v0, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathCompare(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;I)I

    move-result p1

    return p1
.end method

.method pathCompare(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;I)I
    .registers 9

    .line 301
    invoke-static {p0, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->alreadyMatch(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v5

    .line 302
    iget-object v1, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    iget v3, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    move-object v0, p0

    move v2, v5

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathCompare([BIIII)I

    move-result p1

    return p1
.end method

.method public pathCompare([BIII)I
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 356
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathCompare([BIIII)I

    move-result p1

    return p1
.end method

.method public reset()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 574
    :goto_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->first()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x1

    .line 575
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->back(I)V

    goto :goto_0
.end method

.method public skip()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 661
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V

    return-void
.end method

.method public stopWalk()V
    .registers 1

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 725
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryPathString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
