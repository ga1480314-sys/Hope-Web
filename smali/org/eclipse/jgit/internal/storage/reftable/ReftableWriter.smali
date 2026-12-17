###### Class org.eclipse.jgit.internal.storage.reftable.ReftableWriter (org.eclipse.jgit.internal.storage.reftable.ReftableWriter)
.class public Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
.super Ljava/lang/Object;
.source "ReftableWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;,
        Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;,
        Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;,
        Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;
    }
.end annotation


# instance fields
.field private alignBlocks:Z

.field private config:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

.field private cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

.field private indexObjects:Z

.field private lastLog:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

.field private lastRef:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

.field private logBlockSize:I

.field private logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

.field private maxIndexLevels:I

.field private maxUpdateIndex:J

.field private minUpdateIndex:J

.field private obj2ref:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdSubclassMap<",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;",
            ">;"
        }
    .end annotation
.end field

.field private objIdLen:I

.field private objs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

.field private out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

.field private outputStream:Ljava/io/OutputStream;

.field private refBlockSize:I

.field private refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

.field private restartInterval:I

.field private stats:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 3

    .line 98
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;-><init>()V

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Ljava/io/OutputStream;)V

    const/4 p1, 0x0

    .line 99
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->lastRef:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    .line 100
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->lastLog:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Ljava/io/OutputStream;)V
    .registers 3

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->config:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    .line 113
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->outputStream:Ljava/io/OutputStream;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I
    .registers 1

    .line 68
    iget p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refBlockSize:I

    return p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I
    .registers 1

    .line 69
    iget p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logBlockSize:I

    return p0
.end method

.method static synthetic access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;
    .registers 1

    .line 84
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    return-object p0
.end method

.method static synthetic access$11(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    return-void
.end method

.method static synthetic access$12(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;)Z
    .registers 2

    .line 456
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->shouldHaveIndex(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$13(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I
    .registers 1

    .line 71
    iget p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->maxIndexLevels:I

    return p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I
    .registers 1

    .line 70
    iget p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->restartInterval:I

    return p0
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)J
    .registers 3

    .line 75
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->minUpdateIndex:J

    return-wide v0
.end method

.method static synthetic access$4(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)J
    .registers 3

    .line 76
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->maxUpdateIndex:J

    return-wide v0
.end method

.method static synthetic access$5(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;
    .registers 1

    .line 85
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    return-object p0
.end method

.method static synthetic access$6(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;
    .registers 1

    .line 86
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    return-object p0
.end method

.method static synthetic access$7(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I
    .registers 1

    .line 88
    iget p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objIdLen:I

    return p0
.end method

.method static synthetic access$8(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;
    .registers 1

    .line 87
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    return-object p0
.end method

.method static synthetic access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;
    .registers 1

    .line 79
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    return-object p0
.end method

.method private beginLog()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 358
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    if-nez v0, :cond_1c

    .line 359
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->finishRefAndObjSections()V

    .line 360
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->flushFileHeader()V

    .line 361
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logBlockSize:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->setBlockSize(I)V

    .line 362
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    const/16 v1, 0x67

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;B)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    :cond_1c
    return-void
.end method

.method private encodeHeader([B)V
    .registers 5

    .line 473
    sget-object v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConstants;->FILE_HEADER_MAGIC:[B

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-static {v0, v1, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 474
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->alignBlocks:Z

    if-eqz v0, :cond_d

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refBlockSize:I

    :cond_d
    const/high16 v0, 0x1000000

    or-int/2addr v0, v1

    .line 475
    invoke-static {p1, v2, v0}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    const/16 v0, 0x8

    .line 476
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->minUpdateIndex:J

    invoke-static {p1, v0, v1, v2}, Lorg/eclipse/jgit/util/NB;->encodeInt64([BIJ)V

    const/16 v0, 0x10

    .line 477
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->maxUpdateIndex:J

    invoke-static {p1, v0, v1, v2}, Lorg/eclipse/jgit/util/NB;->encodeInt64([BIJ)V

    return-void
.end method

.method private finishLogSection()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 451
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockType()B

    move-result v0

    const/16 v1, 0x67

    if-ne v0, v1, :cond_11

    .line 452
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->finishSectionMaybeWriteIndex()V

    :cond_11
    return-void
.end method

.method private finishRefAndObjSections()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 427
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockType()B

    move-result v0

    const/16 v1, 0x72

    if-ne v0, v1, :cond_2b

    .line 428
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->finishSectionMaybeWriteIndex()V

    .line 429
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexObjects:Z

    if-eqz v0, :cond_28

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->obj2ref:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    iget v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->bytes:I

    if-lez v0, :cond_28

    .line 430
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeObjBlocks()V

    :cond_28
    const/4 v0, 0x0

    .line 432
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->obj2ref:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    :cond_2b
    return-void
.end method

.method private static firstBlockPosition(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;)J
    .registers 3
    .param p0    # Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p0, :cond_5

    .line 499
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->firstBlockPosition:J

    goto :goto_7

    :cond_5
    const-wide/16 v0, 0x0

    :goto_7
    return-wide v0
.end method

.method private indexId(Lorg/eclipse/jgit/lib/ObjectId;J)V
    .registers 5

    if-eqz p1, :cond_19

    .line 285
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->obj2ref:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;

    if-nez v0, :cond_16

    .line 287
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 288
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->obj2ref:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->add(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 290
    :cond_16
    invoke-virtual {v0, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;->addBlock(J)V

    :cond_19
    return-void
.end method

.method private static indexPosition(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;)J
    .registers 3
    .param p0    # Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p0, :cond_b

    .line 503
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    if-eqz v0, :cond_b

    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->rootPosition:J

    goto :goto_d

    :cond_b
    const-wide/16 v0, 0x0

    :goto_d
    return-wide v0
.end method

.method private indexRef(Lorg/eclipse/jgit/lib/Ref;J)V
    .registers 5

    .line 277
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexObjects:Z

    if-eqz v0, :cond_18

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-nez v0, :cond_18

    .line 278
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexId(Lorg/eclipse/jgit/lib/ObjectId;J)V

    .line 279
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexId(Lorg/eclipse/jgit/lib/ObjectId;J)V

    :cond_18
    return-void
.end method

.method private static shortestUniqueAbbreviation(Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;",
            ">;)I"
        }
    .end annotation

    .line 674
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4020000000000000L    # 8.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    double-to-int v0, v0

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 675
    new-instance v1, Ljava/util/HashSet;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    :goto_24
    mul-int/lit8 v2, v0, 0x2

    .line 678
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_31

    return v0

    :cond_31
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/ObjectId;

    .line 679
    invoke-virtual {v4, v2}, Lorg/eclipse/jgit/lib/ObjectId;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v4

    .line 680
    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    add-int/lit8 v0, v0, 0x1

    const/16 v2, 0x14

    if-lt v0, v2, :cond_48

    return v2

    .line 684
    :cond_48
    invoke-interface {v1}, Ljava/util/Set;->clear()V

    goto :goto_24
.end method

.method private shouldHaveIndex(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;)Z
    .registers 6

    .line 458
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_d

    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->alignBlocks:Z

    if-eqz v0, :cond_d

    const/4 v0, 0x4

    goto :goto_e

    :cond_d
    move v0, v1

    .line 463
    :goto_e
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->entries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    const/4 v3, 0x0

    if-eqz v2, :cond_1b

    move v2, v1

    goto :goto_1c

    :cond_1b
    move v2, v3

    :goto_1c
    add-int/2addr p1, v2

    if-le p1, v0, :cond_20

    return v1

    :cond_20
    return v3
.end method

.method private static sortById(Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ObjectIdSubclassMap<",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;",
            ">;"
        }
    .end annotation

    .line 664
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 665
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_17

    .line 668
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object v0

    .line 665
    :cond_17
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;

    .line 666
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d
.end method

.method private throwIllegalEntry(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V
    .registers 8

    .line 271
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 272
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->reftableRecordsMustIncrease:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 273
    new-instance v3, Ljava/lang/String;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 p1, 0x0

    aput-object v3, v2, p1

    new-instance p1, Ljava/lang/String;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 p2, 0x1

    aput-object p1, v2, p2

    .line 271
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private writeFileFooter()V
    .registers 8

    const/16 v0, 0x44

    new-array v1, v0, [B

    .line 483
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->encodeHeader([B)V

    .line 485
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexPosition(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;)J

    move-result-wide v2

    const/16 v4, 0x18

    invoke-static {v1, v4, v2, v3}, Lorg/eclipse/jgit/util/NB;->encodeInt64([BIJ)V

    .line 486
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->firstBlockPosition(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;)J

    move-result-wide v2

    const/4 v4, 0x5

    shl-long/2addr v2, v4

    iget v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objIdLen:I

    int-to-long v4, v4

    or-long/2addr v2, v4

    const/16 v4, 0x20

    invoke-static {v1, v4, v2, v3}, Lorg/eclipse/jgit/util/NB;->encodeInt64([BIJ)V

    .line 487
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexPosition(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;)J

    move-result-wide v2

    const/16 v4, 0x28

    invoke-static {v1, v4, v2, v3}, Lorg/eclipse/jgit/util/NB;->encodeInt64([BIJ)V

    .line 488
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->firstBlockPosition(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;)J

    move-result-wide v2

    const/16 v4, 0x30

    invoke-static {v1, v4, v2, v3}, Lorg/eclipse/jgit/util/NB;->encodeInt64([BIJ)V

    .line 489
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexPosition(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;)J

    move-result-wide v2

    const/16 v4, 0x38

    invoke-static {v1, v4, v2, v3}, Lorg/eclipse/jgit/util/NB;->encodeInt64([BIJ)V

    .line 491
    new-instance v2, Ljava/util/zip/CRC32;

    invoke-direct {v2}, Ljava/util/zip/CRC32;-><init>()V

    const/4 v3, 0x0

    const/16 v4, 0x40

    .line 492
    invoke-virtual {v2, v1, v3, v4}, Ljava/util/zip/CRC32;->update([BII)V

    .line 493
    invoke-virtual {v2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v5

    long-to-int v2, v5

    invoke-static {v1, v4, v2}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 495
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    invoke-virtual {v2, v1, v3, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->write([BII)V

    return-void
.end method

.method private writeFileHeader()V
    .registers 5

    const/16 v0, 0x18

    new-array v1, v0, [B

    .line 468
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->encodeHeader([B)V

    .line 469
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->write([BII)V

    return-void
.end method

.method private writeObjBlocks()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 437
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->obj2ref:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->sortById(Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 438
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->obj2ref:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    .line 439
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->shortestUniqueAbbreviation(Ljava/util/List;)I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objIdLen:I

    .line 441
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->padBetweenBlocksToNextBlock()V

    .line 442
    new-instance v1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    const/16 v2, 0x6f

    invoke-direct {v1, p0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;B)V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    .line 443
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, v1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->entryCnt:J

    .line 444
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_34

    .line 447
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->finishSectionMaybeWriteIndex()V

    return-void

    .line 444
    :cond_34
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;

    .line 445
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    new-instance v3, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;

    iget v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objIdLen:I

    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-direct {v3, v4, v1, v5}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;-><init>(ILorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/util/LongList;)V

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->write(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)J

    goto :goto_28
.end method


# virtual methods
.method public begin()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
    .registers 5

    .line 166
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    if-nez v0, :cond_89

    .line 170
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->config:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->getRefBlockSize()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refBlockSize:I

    .line 171
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->config:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->getLogBlockSize()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logBlockSize:I

    .line 172
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->config:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->getRestartInterval()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->restartInterval:I

    .line 173
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->config:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->getMaxIndexLevels()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->maxIndexLevels:I

    .line 174
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->config:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->isAlignBlocks()Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->alignBlocks:Z

    .line 175
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->config:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->isIndexObjects()Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexObjects:Z

    .line 177
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refBlockSize:I

    if-gtz v0, :cond_3d

    const/16 v0, 0x1000

    .line 178
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refBlockSize:I

    goto :goto_42

    :cond_3d
    const v1, 0xffffff

    if-gt v0, v1, :cond_83

    .line 182
    :goto_42
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logBlockSize:I

    if-gtz v0, :cond_4c

    .line 183
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refBlockSize:I

    mul-int/lit8 v0, v0, 0x2

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logBlockSize:I

    .line 185
    :cond_4c
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->restartInterval:I

    if-gtz v0, :cond_5e

    .line 186
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refBlockSize:I

    const v1, 0xf000

    if-ge v0, v1, :cond_5a

    const/16 v0, 0x10

    goto :goto_5c

    :cond_5a
    const/16 v0, 0x40

    :goto_5c
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->restartInterval:I

    .line 189
    :cond_5e
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->outputStream:Ljava/io/OutputStream;

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refBlockSize:I

    iget-boolean v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->alignBlocks:Z

    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;-><init>(Ljava/io/OutputStream;IZ)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    .line 190
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    const/16 v1, 0x72

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;B)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    .line 191
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexObjects:Z

    if-eqz v0, :cond_7f

    .line 192
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->obj2ref:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    .line 194
    :cond_7f
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeFileHeader()V

    return-object p0

    .line 180
    :cond_83
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 167
    :cond_89
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "begin() called twice."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public deleteLog(Ljava/lang/String;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 353
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->beginLog()V

    .line 354
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    new-instance v1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$DeleteLogEntry;

    invoke-direct {v1, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$DeleteLogEntry;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->write(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)J

    return-void
.end method

.method public estimateTotalBytes()J
    .registers 9

    .line 377
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_f

    const-wide/16 v2, 0x18

    add-long/2addr v0, v2

    .line 381
    :cond_f
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    if-eqz v2, :cond_5c

    .line 382
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v2

    .line 383
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->currentSize()I

    move-result v4

    int-to-long v5, v4

    add-long/2addr v0, v5

    .line 387
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockType()B

    move-result v5

    const/16 v6, 0x72

    if-ne v5, v6, :cond_30

    .line 388
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    goto :goto_40

    .line 389
    :cond_30
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockType()B

    move-result v5

    const/16 v6, 0x67

    if-ne v5, v6, :cond_3f

    .line 390
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    goto :goto_40

    :cond_3f
    const/4 v5, 0x0

    :goto_40
    if-eqz v5, :cond_5c

    .line 392
    invoke-direct {p0, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->shouldHaveIndex(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;)Z

    move-result v6

    if-eqz v6, :cond_5c

    .line 393
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    iget-object v6, v6, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    if-ne v5, v6, :cond_56

    .line 394
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    invoke-virtual {v6, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->estimatePadBetweenBlocks(I)I

    move-result v4

    int-to-long v6, v4

    add-long/2addr v0, v6

    .line 396
    :cond_56
    invoke-virtual {v5, v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->estimateBytes(J)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    :cond_5c
    const-wide/16 v2, 0x44

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public finish()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 411
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->finishRefAndObjSections()V

    .line 412
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->finishLogSection()V

    .line 413
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeFileFooter()V

    .line 414
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->finishFile()V

    .line 416
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->stats:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    const/4 v0, 0x0

    .line 417
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->out:Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    .line 418
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->obj2ref:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    .line 419
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->cur:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    .line 420
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    .line 421
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->objs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    .line 422
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    return-object p0
.end method

.method public getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;
    .registers 2

    .line 512
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->stats:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    return-object v0
.end method

.method synthetic lambda$0$org-eclipse-jgit-internal-storage-reftable-ReftableWriter(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;
    .registers 7

    .line 211
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->maxUpdateIndex:J

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->minUpdateIndex:J

    sub-long/2addr v1, v3

    invoke-direct {v0, p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;-><init>(Lorg/eclipse/jgit/lib/Ref;J)V

    return-object v0
.end method

.method public setConfig(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_8

    .line 124
    :cond_3
    new-instance p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-direct {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;-><init>()V

    :goto_8
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->config:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    return-object p0
.end method

.method public setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
    .registers 3

    .line 155
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->maxUpdateIndex:J

    return-object p0
.end method

.method public setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
    .registers 3

    .line 139
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->minUpdateIndex:J

    return-object p0
.end method

.method public sortAndWriteRefs(Ljava/util/Collection;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 210
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    .line 211
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 212
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 213
    invoke-interface {p1}, Ljava/util/stream/Stream;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    .line 215
    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_22

    return-object p0

    .line 216
    :cond_22
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;

    if-eqz v0, :cond_33

    .line 217
    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->compare(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)I

    move-result v2

    if-nez v2, :cond_33

    .line 218
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->throwIllegalEntry(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V

    .line 221
    :cond_33
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->write(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)J

    move-result-wide v2

    .line 222
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-direct {p0, v0, v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexRef(Lorg/eclipse/jgit/lib/Ref;J)V

    move-object v0, v1

    goto :goto_1b
.end method

.method public writeLog(Ljava/lang/String;JLorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V
    .registers 16
    .param p7    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p7, :cond_3

    goto :goto_5

    :cond_3
    const-string p7, ""

    :goto_5
    move-object v7, p7

    .line 324
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->beginLog()V

    .line 325
    new-instance p7, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;

    move-object v0, p7

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v7}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;-><init>(Ljava/lang/String;JLorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    .line 326
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->lastLog:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    if-eqz p1, :cond_23

    invoke-static {p1, p7}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->compare(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)I

    move-result p1

    if-ltz p1, :cond_23

    .line 327
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->lastLog:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    invoke-direct {p0, p1, p7}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->throwIllegalEntry(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V

    .line 329
    :cond_23
    iput-object p7, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->lastLog:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    .line 330
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->logs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-virtual {p1, p7}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->write(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)J

    return-void
.end method

.method public writeRef(Lorg/eclipse/jgit/lib/Ref;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->maxUpdateIndex:J

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeRef(Lorg/eclipse/jgit/lib/Ref;J)V

    return-void
.end method

.method public writeRef(Lorg/eclipse/jgit/lib/Ref;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->minUpdateIndex:J

    cmp-long v2, p2, v0

    if-ltz v2, :cond_27

    sub-long/2addr p2, v0

    .line 260
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;

    invoke-direct {v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;-><init>(Lorg/eclipse/jgit/lib/Ref;J)V

    .line 261
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->lastRef:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    if-eqz p2, :cond_1b

    invoke-static {p2, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->compare(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)I

    move-result p2

    if-ltz p2, :cond_1b

    .line 262
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->lastRef:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->throwIllegalEntry(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V

    .line 264
    :cond_1b
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->lastRef:Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    .line 266
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->refs:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->write(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)J

    move-result-wide p2

    .line 267
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->indexRef(Lorg/eclipse/jgit/lib/Ref;J)V

    return-void

    .line 257
    :cond_27
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableWriter.IndexBuilder (org.eclipse.jgit.internal.storage.reftable.ReftableWriter$IndexBuilder)
.class Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;
.super Ljava/lang/Object;
.source "ReftableWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IndexBuilder"
.end annotation


# instance fields
.field bytes:I

.field entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;",
            ">;"
        }
    .end annotation
.end field

.field final keyType:B

.field levels:I

.field rootPosition:J

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;B)V
    .registers 3

    .line 762
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 757
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->entries:Ljava/util/List;

    .line 763
    iput-byte p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->keyType:B

    return-void
.end method

.method private writeMultiLevelIndex(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 796
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->levels:I

    .line 797
    :goto_3
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$13(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I

    move-result v1

    if-eqz v1, :cond_5d

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->levels:I

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$13(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I

    move-result v2

    if-lt v1, v2, :cond_5d

    .line 807
    new-instance v1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    .line 808
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->keyType:B

    .line 810
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$2(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I

    move-result v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const v4, 0xffff

    div-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v3, 0x69

    const v4, 0xffffff

    .line 807
    invoke-direct {v1, v3, v0, v4, v2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;-><init>(BBII)V

    .line 811
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_37
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_53

    .line 814
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->rootPosition:J

    .line 815
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->writeTo(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V

    return-void

    .line 811
    :cond_53
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    .line 812
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->mustAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V

    goto :goto_37

    .line 798
    :cond_5d
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->writeOneLevel(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_64

    return-void

    .line 802
    :cond_64
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->levels:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->levels:I

    goto :goto_3
.end method

.method private writeOneLevel(Ljava/util/List;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 820
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    iget-byte v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->keyType:B

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;B)V

    .line 821
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_61

    .line 824
    iget-object p1, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->entries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_40

    .line 825
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->flushCurBlock()V

    .line 826
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->padBetweenBlocks()Z

    move-result p1

    if-eqz p1, :cond_36

    .line 827
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->padBetweenBlocksToNextBlock()V

    .line 829
    :cond_36
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {p1, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$11(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;)V

    .line 830
    iget-object p1, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->entries:Ljava/util/List;

    return-object p1

    .line 834
    :cond_40
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->rootPosition:J

    .line 835
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    move-result-object p1

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->writeTo(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V

    .line 836
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {p1, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$11(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;)V

    return-object v1

    .line 821
    :cond_61
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    .line 822
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->write(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)J

    goto :goto_d
.end method


# virtual methods
.method estimateBytes(J)I
    .registers 8

    .line 767
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    .line 768
    iget-byte v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->keyType:B

    .line 770
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$2(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I

    move-result v2

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const v4, 0xffff

    div-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v3, 0x69

    const v4, 0xffffff

    .line 767
    invoke-direct {v0, v3, v1, v4, v2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;-><init>(BBII)V

    .line 772
    :try_start_20
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_26
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4b

    .line 775
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    move-result-object v1

    if-eqz v1, :cond_46

    .line 776
    new-instance v1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->lastKey()[B

    move-result-object v2

    invoke-direct {v1, v2, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;-><init>([BJ)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->mustAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V
    :try_end_46
    .catch Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException; {:try_start_20 .. :try_end_46} :catch_55

    .line 781
    :cond_46
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->currentSize()I

    move-result p1

    return p1

    .line 772
    :cond_4b
    :try_start_4b
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    .line 773
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->mustAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V
    :try_end_54
    .catch Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException; {:try_start_4b .. :try_end_54} :catch_55

    goto :goto_26

    .line 779
    :catch_55
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->currentSize()I

    move-result p1

    return p1
.end method

.method writeIndex()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 785
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->keyType:B

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->padBetweenBlocks(B)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 786
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->padBetweenBlocksToNextBlock()V

    .line 788
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v0

    .line 789
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->entries:Ljava/util/List;

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->writeMultiLevelIndex(Ljava/util/List;)V

    .line 790
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int v0, v2

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->bytes:I

    const/4 v0, 0x0

    .line 791
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->entries:Ljava/util/List;

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableWriter.RefList (org.eclipse.jgit.internal.storage.reftable.ReftableWriter$RefList)
.class Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "ReftableWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RefList"
.end annotation


# instance fields
.field final blockPos:Lorg/eclipse/jgit/util/LongList;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3

    .line 696
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 693
    new-instance p1, Lorg/eclipse/jgit/util/LongList;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/util/LongList;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;->blockPos:Lorg/eclipse/jgit/util/LongList;

    return-void
.end method


# virtual methods
.method addBlock(J)V
    .registers 4

    .line 700
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/util/LongList;->contains(J)Z

    move-result v0

    if-nez v0, :cond_d

    .line 701
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$RefList;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/util/LongList;->add(J)V

    :cond_d
    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableWriter.Section (org.eclipse.jgit.internal.storage.reftable.ReftableWriter$Section)
.class Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;
.super Ljava/lang/Object;
.source "ReftableWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Section"
.end annotation


# instance fields
.field bytes:J

.field entryCnt:J

.field final firstBlockPosition:J

.field final idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;B)V
    .registers 4

    .line 713
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 714
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;B)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    .line 715
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide p1

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->firstBlockPosition:J

    return-void
.end method

.method private beginBlock(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException;
        }
    .end annotation

    .line 734
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->blockType()B

    move-result v0

    .line 735
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->bytesAvailableInBlock()I

    move-result v1

    .line 736
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    new-instance v3, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    iget-byte v4, v4, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->keyType:B

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$2(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I

    move-result v5

    invoke-direct {v3, v0, v4, v1, v5}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;-><init>(BBII)V

    invoke-static {v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$11(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;)V

    .line 737
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->mustAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V

    return-void
.end method


# virtual methods
.method finishSectionMaybeWriteIndex()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 746
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->flushCurBlock()V

    .line 747
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$11(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;)V

    .line 748
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$12(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 749
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->writeIndex()V

    .line 751
    :cond_18
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->firstBlockPosition:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->bytes:J

    return-void
.end method

.method flushCurBlock()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 741
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->entries:Ljava/util/List;

    new-instance v1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->lastKey()[B

    move-result-object v2

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v3

    invoke-direct {v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;-><init>([BJ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 742
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->writeTo(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V

    return-void
.end method

.method write(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)J
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 719
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    move-result-object v0

    if-nez v0, :cond_c

    .line 720
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->beginBlock(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V

    goto :goto_33

    .line 721
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->tryAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 722
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->flushCurBlock()V

    .line 723
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$10(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->padBetweenBlocks()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 724
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->padBetweenBlocksToNextBlock()V

    .line 726
    :cond_30
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->beginBlock(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V

    .line 728
    :cond_33
    :goto_33
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->entryCnt:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->entryCnt:J

    .line 729
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$9(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v0

    return-wide v0
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableWriter.Stats (org.eclipse.jgit.internal.storage.reftable.ReftableWriter$Stats)
.class public Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;
.super Ljava/lang/Object;
.source "ReftableWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Stats"
.end annotation


# instance fields
.field private final logBlockSize:I

.field private final logBytes:J

.field private final logCnt:J

.field private final maxUpdateIndex:J

.field private final minUpdateIndex:J

.field private final objBytes:J

.field private final objCnt:J

.field private final objIdLen:I

.field private final objIndexLevels:I

.field private final objIndexSize:I

.field private final paddingUsed:J

.field private final refBlockSize:I

.field private final refBytes:J

.field private final refCnt:J

.field private final refIndexLevels:I

.field private final refIndexSize:I

.field private final restartInterval:I

.field private final totalBytes:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V
    .registers 7

    .line 539
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 540
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$0(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refBlockSize:I

    .line 541
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$1(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->logBlockSize:I

    .line 542
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$2(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->restartInterval:I

    .line 544
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$3(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->minUpdateIndex:J

    .line 545
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$4(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->maxUpdateIndex:J

    .line 546
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->paddingUsed()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->paddingUsed:J

    .line 547
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->totalBytes:J

    .line 549
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$5(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    iget-wide v0, p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->entryCnt:J

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refCnt:J

    .line 550
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$5(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    iget-wide v0, p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->bytes:J

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refBytes:J

    .line 552
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$6(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    const-wide/16 v0, 0x0

    if-eqz p2, :cond_4c

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$6(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    iget-wide v2, p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->entryCnt:J

    goto :goto_4d

    :cond_4c
    move-wide v2, v0

    :goto_4d
    iput-wide v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->objCnt:J

    .line 553
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$6(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    if-eqz p2, :cond_5c

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$6(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    iget-wide v2, p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->bytes:J

    goto :goto_5d

    :cond_5c
    move-wide v2, v0

    :goto_5d
    iput-wide v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->objBytes:J

    .line 554
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$7(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)I

    move-result p2

    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->objIdLen:I

    .line 556
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$8(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    if-eqz p2, :cond_72

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$8(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    iget-wide v2, p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->entryCnt:J

    goto :goto_73

    :cond_72
    move-wide v2, v0

    :goto_73
    iput-wide v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->logCnt:J

    .line 557
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$8(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    if-eqz p2, :cond_81

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$8(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    iget-wide v0, p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->bytes:J

    :cond_81
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->logBytes:J

    .line 559
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$5(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    .line 560
    iget v0, p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->bytes:I

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refIndexSize:I

    .line 561
    iget p2, p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->levels:I

    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refIndexLevels:I

    .line 563
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$6(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p2

    if-eqz p2, :cond_9e

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->access$6(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Section;->idx:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;

    goto :goto_9f

    :cond_9e
    const/4 p1, 0x0

    :goto_9f
    const/4 p2, 0x0

    if-eqz p1, :cond_a5

    .line 564
    iget v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->bytes:I

    goto :goto_a6

    :cond_a5
    move v0, p2

    :goto_a6
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->objIndexSize:I

    if-eqz p1, :cond_ac

    .line 565
    iget p2, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$IndexBuilder;->levels:I

    :cond_ac
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->objIndexLevels:I

    return-void
.end method


# virtual methods
.method public logBlockSize()I
    .registers 2

    .line 575
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->logBlockSize:I

    return v0
.end method

.method public logBytes()J
    .registers 3

    .line 620
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->logBytes:J

    return-wide v0
.end method

.method public logCount()J
    .registers 3

    .line 605
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->logCnt:J

    return-wide v0
.end method

.method public maxUpdateIndex()J
    .registers 3

    .line 590
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->maxUpdateIndex:J

    return-wide v0
.end method

.method public minUpdateIndex()J
    .registers 3

    .line 585
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->minUpdateIndex:J

    return-wide v0
.end method

.method public objBytes()J
    .registers 3

    .line 615
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->objBytes:J

    return-wide v0
.end method

.method public objCount()J
    .registers 3

    .line 600
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->objCnt:J

    return-wide v0
.end method

.method public objIdLength()I
    .registers 2

    .line 659
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->objIdLen:I

    return v0
.end method

.method public objIndexLevels()I
    .registers 2

    .line 650
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->objIndexLevels:I

    return v0
.end method

.method public objIndexSize()I
    .registers 2

    .line 645
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->objIndexSize:I

    return v0
.end method

.method public paddingBytes()J
    .registers 3

    .line 630
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->paddingUsed:J

    return-wide v0
.end method

.method public refBlockSize()I
    .registers 2

    .line 570
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refBlockSize:I

    return v0
.end method

.method public refBytes()J
    .registers 3

    .line 610
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refBytes:J

    return-wide v0
.end method

.method public refCount()J
    .registers 3

    .line 595
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refCnt:J

    return-wide v0
.end method

.method public refIndexLevels()I
    .registers 2

    .line 640
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refIndexLevels:I

    return v0
.end method

.method public refIndexSize()I
    .registers 2

    .line 635
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refIndexSize:I

    return v0
.end method

.method public restartInterval()I
    .registers 2

    .line 580
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->restartInterval:I

    return v0
.end method

.method public totalBytes()J
    .registers 3

    .line 625
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->totalBytes:J

    return-wide v0
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableWriter$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.reftable.ReftableWriter$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->lambda$0$org-eclipse-jgit-internal-storage-reftable-ReftableWriter(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableWriter$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.reftable.ReftableWriter$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$$ExternalSyntheticLambda1;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->compare(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)I

    move-result p1

    return p1
.end method
