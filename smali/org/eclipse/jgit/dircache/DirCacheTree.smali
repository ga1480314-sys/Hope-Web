###### Class org.eclipse.jgit.dircache.DirCacheTree (org.eclipse.jgit.dircache.DirCacheTree)
.class public Lorg/eclipse/jgit/dircache/DirCacheTree;
.super Ljava/lang/Object;
.source "DirCacheTree.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final NO_CHILDREN:[Lorg/eclipse/jgit/dircache/DirCacheTree;

.field private static final NO_NAME:[B

.field private static final TREE_CMP:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/dircache/DirCacheTree;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private childCnt:I

.field private children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

.field encodedName:[B

.field private entrySpan:I

.field private id:Lorg/eclipse/jgit/lib/ObjectId;

.field private parent:Lorg/eclipse/jgit/dircache/DirCacheTree;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    .line 47
    sput-object v1, Lorg/eclipse/jgit/dircache/DirCacheTree;->NO_NAME:[B

    new-array v0, v0, [Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 49
    sput-object v0, Lorg/eclipse/jgit/dircache/DirCacheTree;->NO_CHILDREN:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 51
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheTree$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/dircache/DirCacheTree$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/dircache/DirCacheTree;->TREE_CMP:Ljava/util/Comparator;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    sget-object v0, Lorg/eclipse/jgit/dircache/DirCacheTree;->NO_NAME:[B

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    .line 93
    sget-object v0, Lorg/eclipse/jgit/dircache/DirCacheTree;->NO_CHILDREN:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    const/4 v0, 0x0

    .line 94
    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    const/4 v0, -0x1

    .line 95
    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/dircache/DirCacheTree;[BII)V
    .registers 6

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->parent:Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 101
    new-array p1, p4, [B

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    const/4 v0, 0x0

    .line 102
    invoke-static {p2, p3, p1, v0, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 103
    sget-object p1, Lorg/eclipse/jgit/dircache/DirCacheTree;->NO_CHILDREN:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 104
    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    const/4 p1, -0x1

    .line 105
    iput p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    return-void
.end method

.method constructor <init>([BLorg/eclipse/jgit/util/MutableInteger;Lorg/eclipse/jgit/dircache/DirCacheTree;)V
    .registers 10

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput-object p3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->parent:Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 112
    iget p3, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    const/4 v0, 0x0

    invoke-static {p1, p3, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->next([BIC)I

    move-result p3

    .line 113
    iget v1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    sub-int v1, p3, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-lez v1, :cond_20

    .line 115
    new-array v3, v1, [B

    iput-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    .line 116
    iget v3, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    invoke-static {p1, v3, v4, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_24

    .line 118
    :cond_20
    sget-object v1, Lorg/eclipse/jgit/dircache/DirCacheTree;->NO_NAME:[B

    iput-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    .line 120
    :goto_24
    invoke-static {p1, p3, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result p3

    iput p3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    .line 121
    iget p3, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p1, p3, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result p3

    .line 122
    iget v1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    const/16 v3, 0xa

    invoke-static {p1, v1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->next([BIC)I

    move-result v1

    iput v1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 124
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    if-ltz v1, :cond_4c

    .line 128
    iget v1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p1, v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 129
    iget v1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/lit8 v1, v1, 0x14

    iput v1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    :cond_4c
    if-lez p3, :cond_80

    .line 134
    new-array v1, p3, [Lorg/eclipse/jgit/dircache/DirCacheTree;

    iput-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    move v1, v0

    :goto_53
    if-lt v1, p3, :cond_5f

    if-nez v2, :cond_84

    .line 148
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    sget-object p2, Lorg/eclipse/jgit/dircache/DirCacheTree;->TREE_CMP:Ljava/util/Comparator;

    invoke-static {p1, v0, p3, p2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    goto :goto_84

    .line 136
    :cond_5f
    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    new-instance v4, Lorg/eclipse/jgit/dircache/DirCacheTree;

    invoke-direct {v4, p1, p2, p0}, Lorg/eclipse/jgit/dircache/DirCacheTree;-><init>([BLorg/eclipse/jgit/util/MutableInteger;Lorg/eclipse/jgit/dircache/DirCacheTree;)V

    aput-object v4, v3, v1

    if-eqz v2, :cond_7d

    if-lez v1, :cond_7d

    .line 144
    sget-object v3, Lorg/eclipse/jgit/dircache/DirCacheTree;->TREE_CMP:Ljava/util/Comparator;

    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    add-int/lit8 v5, v1, -0x1

    aget-object v5, v4, v5

    aget-object v4, v4, v1

    invoke-interface {v3, v5, v4}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    if-lez v3, :cond_7d

    move v2, v0

    :cond_7d
    add-int/lit8 v1, v1, 0x1

    goto :goto_53

    .line 152
    :cond_80
    sget-object p1, Lorg/eclipse/jgit/dircache/DirCacheTree;->NO_CHILDREN:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 154
    :cond_84
    :goto_84
    iput p3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    return-void
.end method

.method private appendName(Ljava/lang/StringBuilder;)V
    .registers 4

    .line 362
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->parent:Lorg/eclipse/jgit/dircache/DirCacheTree;

    const/16 v1, 0x2f

    if-eqz v0, :cond_14

    .line 363
    invoke-direct {v0, p1}, Lorg/eclipse/jgit/dircache/DirCacheTree;->appendName(Ljava/lang/StringBuilder;)V

    .line 364
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getNameString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 365
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_24

    .line 366
    :cond_14
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->nameLength()I

    move-result v0

    if-lez v0, :cond_24

    .line 367
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getNameString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_24
    :goto_24
    return-void
.end method

.method private computeSize([Lorg/eclipse/jgit/dircache/DirCacheEntry;IILorg/eclipse/jgit/lib/ObjectInserter;)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/UnmergedPathException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 329
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    add-int/2addr v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-lt p2, v0, :cond_8

    return v1

    .line 335
    :cond_8
    aget-object v3, p1, p2

    .line 336
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v4

    if-nez v4, :cond_4a

    .line 339
    iget-object v4, v3, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    .line 340
    iget v5, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    if-ge v2, v5, :cond_3c

    .line 341
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    aget-object v5, v5, v2

    .line 342
    array-length v6, v4

    invoke-virtual {v5, v4, p3, v6}, Lorg/eclipse/jgit/dircache/DirCacheTree;->contains([BII)Z

    move-result v6

    if-eqz v6, :cond_3c

    .line 343
    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheTree;->nameLength()I

    move-result v3

    add-int/2addr v3, p3

    add-int/lit8 v3, v3, 0x1

    .line 344
    invoke-virtual {v5, p1, p2, v3, p4}, Lorg/eclipse/jgit/dircache/DirCacheTree;->writeTree([Lorg/eclipse/jgit/dircache/DirCacheEntry;IILorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    .line 346
    sget-object v3, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheTree;->nameLength()I

    move-result v4

    invoke-static {v3, v4}, Lorg/eclipse/jgit/lib/TreeFormatter;->entrySize(Lorg/eclipse/jgit/lib/FileMode;I)I

    move-result v3

    add-int/2addr v1, v3

    .line 348
    iget v3, v5, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    add-int/2addr p2, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 354
    :cond_3c
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v3

    array-length v4, v4

    sub-int/2addr v4, p3

    invoke-static {v3, v4}, Lorg/eclipse/jgit/lib/TreeFormatter;->entrySize(Lorg/eclipse/jgit/lib/FileMode;I)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    .line 337
    :cond_4a
    new-instance p1, Lorg/eclipse/jgit/errors/UnmergedPathException;

    invoke-direct {p1, v3}, Lorg/eclipse/jgit/errors/UnmergedPathException;-><init>(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    throw p1
.end method

.method private insertChild(ILorg/eclipse/jgit/dircache/DirCacheTree;)V
    .registers 7

    .line 476
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 477
    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    add-int/lit8 v2, v1, 0x1

    array-length v3, v0

    if-gt v2, v3, :cond_1a

    if-ge p1, v1, :cond_11

    add-int/lit8 v2, p1, 0x1

    sub-int/2addr v1, p1

    .line 479
    invoke-static {v0, p1, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 480
    :cond_11
    aput-object p2, v0, p1

    .line 481
    iget p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    return-void

    .line 485
    :cond_1a
    array-length v1, v0

    add-int/lit8 v2, v1, 0x1

    .line 486
    new-array v2, v2, [Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-lez p1, :cond_25

    const/4 v3, 0x0

    .line 488
    invoke-static {v0, v3, v2, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 489
    :cond_25
    aput-object p2, v2, p1

    if-ge p1, v1, :cond_2f

    add-int/lit8 p2, p1, 0x1

    sub-int/2addr v1, p1

    .line 491
    invoke-static {v0, p1, v2, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 492
    :cond_2f
    iput-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    .line 493
    iget p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    return-void
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/dircache/DirCacheTree;Lorg/eclipse/jgit/dircache/DirCacheTree;)I
    .registers 8

    .line 53
    iget-object p0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    .line 54
    iget-object p1, p1, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    .line 55
    array-length v0, p0

    .line 56
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v0, :cond_1c

    if-lt v3, v1, :cond_d

    goto :goto_1c

    .line 59
    :cond_d
    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    sub-int/2addr v4, v5

    if-eqz v4, :cond_19

    return v4

    :cond_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_1c
    :goto_1c
    if-ne v0, v1, :cond_1f

    return v2

    :cond_1f
    if-ge v0, v1, :cond_28

    .line 68
    aget-byte p0, p1, v3

    and-int/lit16 p0, p0, 0xff

    rsub-int/lit8 p0, p0, 0x2f

    return p0

    .line 70
    :cond_28
    aget-byte p0, p0, v3

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 p0, p0, -0x2f

    return p0
.end method

.method private static namecmp([BILorg/eclipse/jgit/dircache/DirCacheTree;)I
    .registers 10

    const/4 v0, -0x1

    if-nez p2, :cond_4

    return v0

    .line 515
    :cond_4
    iget-object p2, p2, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    .line 516
    array-length v1, p0

    .line 517
    array-length v2, p2

    const/4 v3, 0x0

    move v4, v3

    :goto_a
    if-ge p1, v1, :cond_20

    if-lt v4, v2, :cond_f

    goto :goto_20

    .line 520
    :cond_f
    aget-byte v5, p0, p1

    and-int/lit16 v5, v5, 0xff

    aget-byte v6, p2, v4

    and-int/lit16 v6, v6, 0xff

    sub-int/2addr v5, v6

    if-eqz v5, :cond_1b

    return v5

    :cond_1b
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_20
    :goto_20
    if-ne v4, v2, :cond_2a

    .line 525
    aget-byte p0, p0, p1

    const/16 p1, 0x2f

    if-ne p0, p1, :cond_29

    move v0, v3

    :cond_29
    return v0

    :cond_2a
    sub-int/2addr v1, v2

    return v1
.end method

.method static peq([B[BI)Z
    .registers 6

    .line 504
    array-length v0, p1

    const/4 v1, 0x0

    if-ge v0, p2, :cond_5

    return v1

    :cond_5
    add-int/lit8 p2, p2, -0x1

    if-gez p2, :cond_b

    const/4 p0, 0x1

    return p0

    .line 507
    :cond_b
    aget-byte v0, p0, p2

    aget-byte v2, p1, p2

    if-eq v0, v2, :cond_5

    return v1
.end method

.method private removeChild(I)V
    .registers 6

    .line 497
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    if-ge p1, v0, :cond_11

    .line 499
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    add-int/lit8 v2, p1, 0x1

    sub-int v3, v0, p1

    invoke-static {v1, v2, v1, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 500
    :cond_11
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    const/4 v1, 0x0

    aput-object v1, p1, v0

    return-void
.end method

.method private static slash([BI)I
    .registers 5

    .line 530
    array-length v0, p0

    :goto_1
    if-lt p1, v0, :cond_5

    const/4 p0, -0x1

    return p0

    .line 532
    :cond_5
    aget-byte v1, p0, p1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_c

    return p1

    :cond_c
    add-int/lit8 p1, p1, 0x1

    goto :goto_1
.end method


# virtual methods
.method final contains([BII)Z
    .registers 10

    .line 377
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    .line 378
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    if-lt p2, p3, :cond_a

    goto :goto_16

    .line 380
    :cond_a
    aget-byte v4, v0, v3

    aget-byte v5, p1, p2

    if-eq v4, v5, :cond_11

    return v2

    :cond_11
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    :cond_16
    :goto_16
    if-lt p2, p3, :cond_19

    return v2

    .line 384
    :cond_19
    aget-byte p1, p1, p2

    const/16 p2, 0x2f

    if-ne p1, p2, :cond_21

    const/4 p1, 0x1

    return p1

    :cond_21
    return v2
.end method

.method public getChild(I)Lorg/eclipse/jgit/dircache/DirCacheTree;
    .registers 3

    .line 221
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getChildCount()I
    .registers 2

    .line 210
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    return v0
.end method

.method public getEntrySpan()I
    .registers 2

    .line 201
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    return v0
.end method

.method public getNameString()Ljava/lang/String;
    .registers 3

    .line 247
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 248
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v0}, Ljava/nio/charset/Charset;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 233
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->id:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getPathString()Ljava/lang/String;
    .registers 2

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 265
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->appendName(Ljava/lang/StringBuilder;)V

    .line 266
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isValid()Z
    .registers 2

    .line 188
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->id:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method final nameLength()I
    .registers 2

    .line 373
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    array-length v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 540
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getNameString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method validate([Lorg/eclipse/jgit/dircache/DirCacheEntry;III)V
    .registers 10

    .line 408
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    if-ltz v0, :cond_8

    add-int/2addr v0, p3

    if-gt v0, p2, :cond_8

    return-void

    :cond_8
    const/4 v0, 0x0

    .line 415
    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    if-nez p2, :cond_e

    return-void

    .line 422
    :cond_e
    aget-object v1, p1, p3

    iget-object v1, v1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    :goto_12
    if-lt p3, p2, :cond_15

    goto :goto_21

    .line 425
    :cond_15
    aget-object v2, p1, p3

    iget-object v2, v2, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    if-lez p4, :cond_2c

    .line 426
    invoke-static {v1, v2, p4}, Lorg/eclipse/jgit/dircache/DirCacheTree;->peq([B[BI)Z

    move-result v3

    if-nez v3, :cond_2c

    .line 471
    :goto_21
    iget p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    if-lt v0, p1, :cond_26

    return-void

    :cond_26
    add-int/lit8 p1, p1, -0x1

    .line 472
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheTree;->removeChild(I)V

    goto :goto_21

    .line 433
    :cond_2c
    iget v3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    if-ge v0, v3, :cond_35

    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    aget-object v3, v3, v0

    goto :goto_36

    :cond_35
    const/4 v3, 0x0

    .line 434
    :goto_36
    invoke-static {v2, p4, v3}, Lorg/eclipse/jgit/dircache/DirCacheTree;->namecmp([BILorg/eclipse/jgit/dircache/DirCacheTree;)I

    move-result v4

    if-lez v4, :cond_40

    .line 438
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->removeChild(I)V

    goto :goto_12

    :cond_40
    if-gez v4, :cond_5b

    .line 443
    invoke-static {v2, p4}, Lorg/eclipse/jgit/dircache/DirCacheTree;->slash([BI)I

    move-result v3

    if-gez v3, :cond_51

    add-int/lit8 p3, p3, 0x1

    .line 449
    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    goto :goto_12

    .line 455
    :cond_51
    new-instance v4, Lorg/eclipse/jgit/dircache/DirCacheTree;

    sub-int/2addr v3, p4

    invoke-direct {v4, p0, v2, p4, v3}, Lorg/eclipse/jgit/dircache/DirCacheTree;-><init>(Lorg/eclipse/jgit/dircache/DirCacheTree;[BII)V

    .line 456
    invoke-direct {p0, v0, v4}, Lorg/eclipse/jgit/dircache/DirCacheTree;->insertChild(ILorg/eclipse/jgit/dircache/DirCacheTree;)V

    move-object v3, v4

    .line 462
    :cond_5b
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheTree;->nameLength()I

    move-result v2

    add-int/2addr v2, p4

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v3, p1, p2, p3, v2}, Lorg/eclipse/jgit/dircache/DirCacheTree;->validate([Lorg/eclipse/jgit/dircache/DirCacheEntry;III)V

    .line 463
    iget v2, v3, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    add-int/2addr p3, v2

    .line 464
    iget v3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    add-int/2addr v3, v2

    iput v3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_12
.end method

.method write([BLjava/io/OutputStream;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    array-length v0, p1

    const/4 v1, -0x1

    add-int/2addr v0, v1

    const/16 v2, 0xa

    .line 159
    aput-byte v2, p1, v0

    .line 160
    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    invoke-static {p1, v0, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->formatBase10([BII)I

    move-result v0

    add-int/2addr v0, v1

    const/16 v2, 0x20

    .line 161
    aput-byte v2, p1, v0

    .line 162
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->isValid()Z

    move-result v2

    if-eqz v2, :cond_1b

    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    goto :goto_1c

    :cond_1b
    move v2, v1

    :goto_1c
    invoke-static {p1, v0, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->formatBase10([BII)I

    move-result v0

    add-int/2addr v0, v1

    const/4 v1, 0x0

    .line 163
    aput-byte v1, p1, v0

    .line 165
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    invoke-virtual {p2, v2}, Ljava/io/OutputStream;->write([B)V

    .line 166
    array-length v2, p1

    sub-int/2addr v2, v0

    invoke-virtual {p2, p1, v0, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 167
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheTree;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 168
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->id:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectId;->copyRawTo([BI)V

    const/16 v0, 0x14

    .line 169
    invoke-virtual {p2, p1, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 171
    :cond_3e
    :goto_3e
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    if-lt v1, v0, :cond_43

    return-void

    .line 172
    :cond_43
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    aget-object v0, v0, v1

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheTree;->write([BLjava/io/OutputStream;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3e
.end method

.method writeTree([Lorg/eclipse/jgit/dircache/DirCacheEntry;IILorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/UnmergedPathException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 296
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->id:Lorg/eclipse/jgit/lib/ObjectId;

    if-nez v0, :cond_54

    .line 297
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    add-int/2addr v0, p2

    .line 298
    new-instance v8, Lorg/eclipse/jgit/lib/TreeFormatter;

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/dircache/DirCacheTree;->computeSize([Lorg/eclipse/jgit/dircache/DirCacheEntry;IILorg/eclipse/jgit/lib/ObjectInserter;)I

    move-result v1

    invoke-direct {v8, v1}, Lorg/eclipse/jgit/lib/TreeFormatter;-><init>(I)V

    const/4 v1, 0x0

    move v9, v1

    :goto_12
    if-lt p2, v0, :cond_1b

    .line 321
    invoke-virtual {p4, v8}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(Lorg/eclipse/jgit/lib/TreeFormatter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->id:Lorg/eclipse/jgit/lib/ObjectId;

    goto :goto_54

    .line 304
    :cond_1b
    aget-object v1, p1, p2

    .line 305
    iget-object v2, v1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    .line 306
    iget v3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->childCnt:I

    if-ge v9, v3, :cond_3d

    .line 307
    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->children:[Lorg/eclipse/jgit/dircache/DirCacheTree;

    aget-object v3, v3, v9

    .line 308
    array-length v4, v2

    invoke-virtual {v3, v2, p3, v4}, Lorg/eclipse/jgit/dircache/DirCacheTree;->contains([BII)Z

    move-result v4

    if-eqz v4, :cond_3d

    .line 309
    iget-object v1, v3, Lorg/eclipse/jgit/dircache/DirCacheTree;->encodedName:[B

    sget-object v2, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v4, v3, Lorg/eclipse/jgit/dircache/DirCacheTree;->id:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v8, v1, v2, v4}, Lorg/eclipse/jgit/lib/TreeFormatter;->append([BLorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 310
    iget v1, v3, Lorg/eclipse/jgit/dircache/DirCacheTree;->entrySpan:I

    add-int/2addr p2, v1

    add-int/lit8 v9, v9, 0x1

    goto :goto_12

    .line 316
    :cond_3d
    array-length v3, v2

    sub-int v4, v3, p3

    .line 317
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v5

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->idBuffer()[B

    move-result-object v6

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->idOffset()I

    move-result v7

    move-object v1, v8

    move v3, p3

    .line 316
    invoke-virtual/range {v1 .. v7}, Lorg/eclipse/jgit/lib/TreeFormatter;->append([BIILorg/eclipse/jgit/lib/FileMode;[BI)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_12

    .line 323
    :cond_54
    :goto_54
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheTree;->id:Lorg/eclipse/jgit/lib/ObjectId;

    return-object p1
.end method

###### Class org.eclipse.jgit.dircache.DirCacheTree$$ExternalSyntheticLambda0 (org.eclipse.jgit.dircache.DirCacheTree$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/dircache/DirCacheTree$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/dircache/DirCacheTree;

    check-cast p2, Lorg/eclipse/jgit/dircache/DirCacheTree;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheTree;->lambda$0(Lorg/eclipse/jgit/dircache/DirCacheTree;Lorg/eclipse/jgit/dircache/DirCacheTree;)I

    move-result p1

    return p1
.end method
