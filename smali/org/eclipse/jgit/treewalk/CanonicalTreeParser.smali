###### Class org.eclipse.jgit.treewalk.CanonicalTreeParser (org.eclipse.jgit.treewalk.CanonicalTreeParser)
.class public Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
.super Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
.source "CanonicalTreeParser.java"


# static fields
.field private static final ATTRS:[B

.field private static final EMPTY:[B


# instance fields
.field private currPtr:I

.field private nextPtr:I

.field private prevPtr:I

.field private raw:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 40
    sput-object v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->EMPTY:[B

    const-string v0, ".gitattributes"

    .line 41
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->ATTRS:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 57
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>()V

    .line 58
    sget-object v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->EMPTY:[B

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset([B)V

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)V
    .registers 2

    .line 90
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    return-void
.end method

.method public constructor <init>([BLorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>([B)V

    .line 86
    invoke-virtual {p0, p2, p3}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method private findAttributes(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 391
    new-instance v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>()V

    .line 392
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset([B)V

    .line 393
    sget-object v1, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->ATTRS:[B

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->findFile([B)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 394
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->loadAttributes(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object p1

    return-object p1

    .line 396
    :cond_1b
    invoke-static {}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->noAttributes()Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object p1

    return-object p1
.end method

.method private static loadAttributes(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 401
    new-instance v0, Lorg/eclipse/jgit/attributes/AttributesNode;

    invoke-direct {v0}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>()V

    const/4 v1, 0x3

    const/4 v2, 0x0

    .line 402
    :try_start_7
    invoke-virtual {p0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object p0
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_2d

    .line 403
    :try_start_f
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/attributes/AttributesNode;->parse(Ljava/io/InputStream;)V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_26

    if-eqz p0, :cond_17

    .line 404
    :try_start_14
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_2d

    .line 405
    :cond_17
    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/AttributesNode;->getRules()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_25

    invoke-static {}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->noAttributes()Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v0

    :cond_25
    return-object v0

    :catchall_26
    move-exception v2

    if-eqz p0, :cond_2c

    .line 404
    :try_start_29
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_2c
    throw v2
    :try_end_2d
    .catchall {:try_start_29 .. :try_end_2d} :catchall_2d

    :catchall_2d
    move-exception p0

    if-eqz v2, :cond_36

    if-eq v2, p0, :cond_35

    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_35
    move-object p0, v2

    :cond_36
    throw p0
.end method

.method private static noAttributes()Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 2

    .line 409
    new-instance v0, Lorg/eclipse/jgit/attributes/AttributesNode;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method private parseEntry()V
    .registers 5

    .line 342
    iget v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    .line 343
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    add-int/lit8 v2, v0, 0x1

    aget-byte v0, v1, v0

    add-int/lit8 v0, v0, -0x30

    .line 346
    :goto_a
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    add-int/lit8 v3, v2, 0x1

    aget-byte v1, v1, v2

    const/16 v2, 0x20

    if-ne v2, v1, :cond_37

    .line 352
    iput v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->mode:I

    .line 354
    iget v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->pathOffset:I

    .line 356
    :goto_18
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    add-int/lit8 v2, v3, 0x1

    aget-byte v1, v1, v3

    if-nez v1, :cond_27

    .line 365
    iput v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->pathLen:I

    add-int/lit8 v2, v2, 0x14

    .line 366
    iput v2, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->nextPtr:I

    return-void

    .line 360
    :cond_27
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->path:[B

    array-length v3, v3

    if-lt v0, v3, :cond_2f

    .line 361
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->growPath(I)V

    .line 363
    :cond_2f
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->path:[B

    aput-byte v1, v3, v0

    add-int/lit8 v0, v0, 0x1

    move v3, v2

    goto :goto_18

    :cond_37
    shl-int/lit8 v0, v0, 0x3

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v0, v1

    move v2, v3

    goto :goto_a
.end method


# virtual methods
.method public back(I)V
    .registers 8

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_16

    .line 307
    iget v2, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->prevPtr:I

    if-ltz v2, :cond_16

    .line 311
    iput v2, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    .line 312
    iput v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->prevPtr:I

    .line 313
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->eof()Z

    move-result p1

    if-nez p1, :cond_15

    .line 314
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parseEntry()V

    :cond_15
    return-void

    :cond_16
    if-lez p1, :cond_4a

    add-int/lit8 v2, p1, 0x1

    .line 324
    new-array v2, v2, [I

    .line 325
    invoke-static {v2, v0}, Ljava/util/Arrays;->fill([II)V

    const/4 v3, 0x0

    move v4, v3

    .line 327
    :goto_21
    iget v5, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    if-ne v4, v5, :cond_39

    .line 334
    aget v1, v2, v1

    if-eq v1, v0, :cond_33

    .line 336
    aget p1, v2, v3

    iput p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->prevPtr:I

    .line 337
    iput v1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    .line 338
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parseEntry()V

    return-void

    .line 335
    :cond_33
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw v0

    .line 328
    :cond_39
    invoke-static {v2, v1, v2, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 329
    aput v4, v2, p1

    .line 330
    :goto_3e
    iget-object v5, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    aget-byte v5, v5, v4

    if-nez v5, :cond_47

    add-int/lit8 v4, v4, 0x15

    goto :goto_21

    :cond_47
    add-int/lit8 v4, v4, 0x1

    goto :goto_3e

    .line 317
    :cond_4a
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw v0
.end method

.method public bridge synthetic createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    return-object p1
.end method

.method public createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 234
    new-instance v0, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    return-object p1
.end method

.method public createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->idBuffer()[B

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->idOffset()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([BI)V

    .line 200
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget v1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->mode:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 204
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->createSubtreeIterator0(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    return-object p1

    .line 201
    :cond_1a
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/MutableObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 202
    new-instance p2, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    const-string v0, "tree"

    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p2
.end method

.method public final createSubtreeIterator0(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 225
    new-instance v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)V

    .line 226
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method public eof()Z
    .registers 3

    .line 271
    iget v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    array-length v1, v1

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public first()Z
    .registers 2

    .line 265
    iget v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public getEntryAttributesNode(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 383
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    if-nez v0, :cond_a

    .line 384
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->findAttributes(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    .line 386
    :cond_a
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    invoke-virtual {p1}, Lorg/eclipse/jgit/attributes/AttributesNode;->getRules()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x0

    goto :goto_1a

    :cond_18
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    :goto_1a
    return-object p1
.end method

.method public getParent()Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    check-cast v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    return-object v0
.end method

.method public hasId()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public idBuffer()[B
    .registers 2

    .line 246
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    return-object v0
.end method

.method public idOffset()I
    .registers 2

    .line 252
    iget v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->nextPtr:I

    add-int/lit8 v0, v0, -0x14

    return v0
.end method

.method public next()Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
    .registers 4

    move-object v0, p0

    .line 156
    :goto_1
    iget v1, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->nextPtr:I

    iget-object v2, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    array-length v2, v2

    if-ne v1, v2, :cond_16

    .line 158
    iget-object v1, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-nez v1, :cond_11

    .line 159
    iget v1, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->nextPtr:I

    iput v1, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    return-object v0

    .line 162
    :cond_11
    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    check-cast v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    goto :goto_1

    .line 166
    :cond_16
    iget v2, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    iput v2, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->prevPtr:I

    .line 167
    iput v1, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    .line 168
    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parseEntry()V

    return-object v0
.end method

.method public next(I)V
    .registers 5

    const/4 v0, 0x1

    if-ne p1, v0, :cond_15

    .line 280
    iget p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    iput p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->prevPtr:I

    .line 281
    iget p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->nextPtr:I

    iput p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    .line 282
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->eof()Z

    move-result p1

    if-nez p1, :cond_14

    .line 283
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parseEntry()V

    :cond_14
    return-void

    .line 289
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    array-length v0, v0

    .line 290
    iget v1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->nextPtr:I

    :goto_1a
    add-int/lit8 p1, p1, -0x1

    if-lez p1, :cond_2f

    if-ne v1, v0, :cond_21

    goto :goto_2f

    .line 292
    :cond_21
    iput v1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->prevPtr:I

    .line 293
    :goto_23
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    aget-byte v2, v2, v1

    if-nez v2, :cond_2c

    add-int/lit8 v1, v1, 0x15

    goto :goto_1a

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_2f
    :goto_2f
    if-nez p1, :cond_3d

    .line 299
    iput v1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    .line 300
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->eof()Z

    move-result p1

    if-nez p1, :cond_3c

    .line 301
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parseEntry()V

    :cond_3c
    return-void

    .line 298
    :cond_3d
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw v0
.end method

.method public reset()V
    .registers 2

    .line 258
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->first()Z

    move-result v0

    if-nez v0, :cond_b

    .line 259
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset([B)V

    :cond_b
    return-void
.end method

.method public reset(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 191
    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset([B)V

    return-void
.end method

.method public reset([B)V
    .registers 3

    const/4 v0, 0x0

    .line 111
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    .line 112
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->raw:[B

    const/4 p1, -0x1

    .line 113
    iput p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->prevPtr:I

    const/4 p1, 0x0

    .line 114
    iput p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->currPtr:I

    .line 115
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->eof()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 116
    iput p1, p0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->nextPtr:I

    goto :goto_17

    .line 118
    :cond_14
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parseEntry()V

    :goto_17
    return-void
.end method

.method public resetRoot(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p0

    .line 142
    :goto_1
    iget-object v1, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-nez v1, :cond_9

    .line 144
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0

    .line 143
    :cond_9
    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    check-cast v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    goto :goto_1
.end method
