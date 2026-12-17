###### Class org.eclipse.jgit.internal.storage.reftable.BlockWriter (org.eclipse.jgit.internal.storage.reftable.BlockWriter)
.class Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;
.super Ljava/lang/Object;
.source "BlockWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$DeleteLogEntry;,
        Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;,
        Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;,
        Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;,
        Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;,
        Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;
    }
.end annotation


# instance fields
.field private final blockLimitBytes:I

.field private final blockType:B

.field private final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private entriesSumBytes:I

.field private final keyType:B

.field private restartCnt:I

.field private final restartInterval:I


# direct methods
.method constructor <init>(BBII)V
    .registers 5

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-byte p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockType:B

    .line 58
    iput-byte p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->keyType:B

    .line 59
    iput p3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockLimitBytes:I

    .line 60
    iput p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->restartInterval:I

    .line 61
    new-instance p4, Ljava/util/ArrayList;

    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->estimateEntryCount(BBI)I

    move-result p1

    invoke-direct {p4, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->entries:Ljava/util/List;

    return-void
.end method

.method private blockSizeTooSmall(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException;
    .registers 3

    .line 224
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->sizeBytes()I

    move-result p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->computeBlockBytes(II)I

    move-result p1

    add-int/lit8 p1, p1, 0x18

    .line 225
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException;-><init>(I)V

    return-object v0
.end method

.method static commonPrefix([BI[B)I
    .registers 6

    .line 229
    array-length v0, p0

    array-length v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    :goto_b
    if-lt v0, p1, :cond_e

    return p1

    .line 231
    :cond_e
    aget-byte v1, p0, v0

    aget-byte v2, p2, v0

    if-eq v1, v2, :cond_15

    return v0

    :cond_15
    add-int/lit8 v0, v0, 0x1

    goto :goto_b
.end method

.method static compare([BII[BII)I
    .registers 10

    add-int v0, p1, p2

    add-int v1, p4, p5

    :goto_4
    if-ge p1, v0, :cond_1c

    if-lt p4, v1, :cond_9

    goto :goto_1c

    :cond_9
    add-int/lit8 v2, p1, 0x1

    .line 248
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    add-int/lit8 v3, p4, 0x1

    aget-byte p4, p3, p4

    and-int/lit16 p4, p4, 0xff

    sub-int/2addr p1, p4

    if-eqz p1, :cond_19

    return p1

    :cond_19
    move p1, v2

    move p4, v3

    goto :goto_4

    :cond_1c
    :goto_1c
    sub-int/2addr p2, p5

    return p2
.end method

.method private static computeBlockBytes(II)I
    .registers 2

    add-int/lit8 p0, p0, 0x4

    mul-int/lit8 p1, p1, 0x3

    add-int/2addr p0, p1

    add-int/lit8 p0, p0, 0x2

    return p0
.end method

.method private computeBlockBytes(IZ)I
    .registers 4

    .line 191
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->entriesSumBytes:I

    add-int/2addr v0, p1

    .line 192
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->restartCnt:I

    add-int/2addr p1, p2

    .line 190
    invoke-static {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->computeBlockBytes(II)I

    move-result p1

    return p1
.end method

.method static encodeSuffixAndType(II)I
    .registers 2

    shl-int/lit8 p0, p0, 0x3

    or-int/2addr p0, p1

    return p0
.end method

.method private static estimateEntryCount(BBI)I
    .registers 5

    const/16 v0, 0x67

    if-eq p0, v0, :cond_26

    const/16 v0, 0x69

    const/16 v1, 0x6f

    if-eq p0, v0, :cond_18

    if-eq p0, v1, :cond_12

    const-wide p0, 0x4041a7ae147ae148L    # 35.31

    goto :goto_2b

    :cond_12
    const-wide p0, 0x4010c28f5c28f5c3L    # 4.19

    goto :goto_2b

    :cond_18
    if-eq p1, v1, :cond_20

    const-wide p0, 0x403b70a3d70a3d71L    # 27.44

    goto :goto_2b

    :cond_20
    const-wide p0, 0x402723d70a3d70a4L    # 11.57

    goto :goto_2b

    :cond_26
    const-wide p0, 0x405948f5c28f5c29L    # 101.14

    :goto_2b
    int-to-double v0, p2

    div-double/2addr v0, p0

    .line 95
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p0

    double-to-int p0, p0

    const/16 p1, 0x1000

    .line 96
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private nextShouldBeRestart()Z
    .registers 4

    .line 184
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_f

    add-int/2addr v0, v1

    .line 185
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->restartInterval:I

    rem-int/2addr v0, v2

    if-nez v0, :cond_17

    .line 186
    :cond_f
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->restartCnt:I

    const v2, 0xffff

    if-ge v0, v2, :cond_17

    return v1

    :cond_17
    const/4 v0, 0x0

    return v0
.end method

.method static padBetweenBlocks(B)Z
    .registers 2

    const/16 v0, 0x72

    if-eq p0, v0, :cond_a

    const/16 v0, 0x6f

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    const/4 p0, 0x1

    return p0
.end method

.method private tryAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Z)Z
    .registers 8

    .line 151
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_e

    .line 153
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->nextShouldBeRestart()Z

    move-result p2

    if-eqz p2, :cond_e

    move p2, v1

    goto :goto_f

    :cond_e
    move p2, v2

    :goto_f
    if-nez p2, :cond_34

    .line 155
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    .line 156
    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    .line 157
    array-length v4, v3

    invoke-static {v3, v4, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->commonPrefix([BI[B)I

    move-result v0

    const/4 v3, 0x5

    if-gt v0, v3, :cond_30

    .line 158
    iget-byte v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->keyType:B

    const/16 v4, 0x72

    if-ne v3, v4, :cond_30

    move p2, v1

    goto :goto_34

    :cond_30
    if-nez v0, :cond_35

    move p2, v1

    goto :goto_35

    :cond_34
    :goto_34
    move v0, v2

    .line 168
    :cond_35
    :goto_35
    iput-boolean p2, p1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->restart:Z

    .line 169
    iput v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->prefixLen:I

    .line 170
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->sizeBytes()I

    move-result v0

    .line 171
    invoke-direct {p0, v0, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->computeBlockBytes(IZ)I

    move-result v3

    iget v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockLimitBytes:I

    if-le v3, v4, :cond_46

    return v2

    .line 175
    :cond_46
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->entriesSumBytes:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->entriesSumBytes:I

    .line 176
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->entries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_57

    .line 178
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->restartCnt:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->restartCnt:I

    :cond_57
    return v1
.end method


# virtual methods
.method blockType()B
    .registers 2

    .line 100
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockType:B

    return v0
.end method

.method currentSize()I
    .registers 2

    const/4 v0, 0x0

    .line 117
    invoke-direct {p0, v0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->computeBlockBytes(IZ)I

    move-result v0

    return v0
.end method

.method lastKey()[B
    .registers 3

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    return-object v0
.end method

.method mustAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 121
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->tryAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Z)Z

    move-result v0

    if-eqz v0, :cond_8

    return-void

    .line 123
    :cond_8
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockSizeTooSmall(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException;

    move-result-object p1

    throw p1
.end method

.method padBetweenBlocks()Z
    .registers 3

    .line 104
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockType:B

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->padBetweenBlocks(B)Z

    move-result v0

    if-nez v0, :cond_18

    .line 105
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockType:B

    const/16 v1, 0x69

    if-ne v0, v1, :cond_16

    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->keyType:B

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->padBetweenBlocks(B)Z

    move-result v0

    if-nez v0, :cond_18

    :cond_16
    const/4 v0, 0x0

    return v0

    :cond_18
    const/4 v0, 0x1

    return v0
.end method

.method tryAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)Z
    .registers 5

    .line 128
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;

    const/4 v1, 0x1

    if-eqz v0, :cond_17

    .line 129
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->sizeBytes()I

    move-result v0

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->computeBlockBytes(II)I

    move-result v0

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockLimitBytes:I

    if-le v0, v2, :cond_17

    .line 135
    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->markScanRequired()V

    .line 138
    :cond_17
    invoke-direct {p0, p1, v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->tryAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Z)Z

    move-result v0

    if-eqz v0, :cond_1e

    return v1

    .line 140
    :cond_1e
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->nextShouldBeRestart()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2a

    .line 145
    invoke-direct {p0, p1, v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->tryAdd(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Z)Z

    move-result p1

    return p1

    :cond_2a
    return v1
.end method

.method writeTo(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 203
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->blockType:B

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->beginBlock(B)V

    .line 204
    new-instance v0, Lorg/eclipse/jgit/util/IntList;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->restartCnt:I

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/IntList;-><init>(I)V

    .line 205
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_49

    .line 212
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/IntList;->size()I

    move-result v1

    if-eqz v1, :cond_43

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/IntList;->size()I

    move-result v1

    const v2, 0xffff

    if-gt v1, v2, :cond_43

    const/4 v1, 0x0

    .line 215
    :goto_28
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/IntList;->size()I

    move-result v2

    if-lt v1, v2, :cond_39

    .line 218
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/IntList;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeInt16(I)V

    .line 219
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->flushBlock()V

    return-void

    .line 216
    :cond_39
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeInt24(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 213
    :cond_43
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 205
    :cond_49
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;

    .line 206
    iget-boolean v3, v2, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->restart:Z

    if-eqz v3, :cond_5a

    .line 207
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->bytesWrittenInBlock()I

    move-result v3

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    .line 209
    :cond_5a
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->writeKey(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V

    .line 210
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->writeValue(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V

    goto :goto_12
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.BlockWriter.DeleteLogEntry (org.eclipse.jgit.internal.storage.reftable.BlockWriter$DeleteLogEntry)
.class Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$DeleteLogEntry;
.super Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;
.source "BlockWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DeleteLogEntry"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;J)V
    .registers 4

    .line 488
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->key(Ljava/lang/String;J)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;-><init>([B)V

    return-void
.end method


# virtual methods
.method blockType()B
    .registers 2

    const/16 v0, 0x67

    return v0
.end method

.method valueSize()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method valueType()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method writeValue(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V
    .registers 2

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.BlockWriter.Entry (org.eclipse.jgit.internal.storage.reftable.BlockWriter$Entry)
.class abstract Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;
.super Ljava/lang/Object;
.source "BlockWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Entry"
.end annotation


# instance fields
.field final key:[B

.field prefixLen:I

.field restart:Z


# direct methods
.method constructor <init>([B)V
    .registers 2

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 268
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    return-void
.end method

.method static compare(Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;)I
    .registers 8

    .line 258
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    .line 259
    iget-object v3, p1, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    const/4 v1, 0x0

    .line 260
    array-length v2, v0

    const/4 v4, 0x0

    array-length v5, v3

    invoke-static/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->compare([BII[BII)I

    move-result p0

    return p0
.end method


# virtual methods
.method abstract blockType()B
.end method

.method sizeBytes()I
    .registers 6

    .line 279
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    array-length v0, v0

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->prefixLen:I

    sub-int/2addr v0, v1

    .line 280
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->valueType()I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->encodeSuffixAndType(II)I

    move-result v1

    .line 281
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->prefixLen:I

    int-to-long v2, v2

    invoke-static {v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v2

    int-to-long v3, v1

    .line 282
    invoke-static {v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v1

    add-int/2addr v2, v1

    add-int/2addr v2, v0

    .line 284
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->valueSize()I

    move-result v0

    add-int/2addr v2, v0

    return v2
.end method

.method abstract valueSize()I
.end method

.method abstract valueType()I
.end method

.method writeKey(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V
    .registers 5

    .line 272
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    array-length v0, v0

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->prefixLen:I

    sub-int/2addr v0, v1

    int-to-long v1, v1

    .line 273
    invoke-virtual {p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarint(J)V

    .line 274
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->valueType()I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->encodeSuffixAndType(II)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarint(J)V

    .line 275
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->key:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;->prefixLen:I

    invoke-virtual {p1, v1, v2, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->write([BII)V

    return-void
.end method

.method abstract writeValue(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.BlockWriter.IndexEntry (org.eclipse.jgit.internal.storage.reftable.BlockWriter$IndexEntry)
.class Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;
.super Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;
.source "BlockWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "IndexEntry"
.end annotation


# instance fields
.field private final blockPosition:J


# direct methods
.method constructor <init>([BJ)V
    .registers 4

    .line 297
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;-><init>([B)V

    .line 298
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;->blockPosition:J

    return-void
.end method


# virtual methods
.method blockType()B
    .registers 2

    const/16 v0, 0x69

    return v0
.end method

.method valueSize()I
    .registers 3

    .line 313
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;->blockPosition:J

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v0

    return v0
.end method

.method valueType()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method writeValue(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V
    .registers 4

    .line 318
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$IndexEntry;->blockPosition:J

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarint(J)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.BlockWriter.LogEntry (org.eclipse.jgit.internal.storage.reftable.BlockWriter$LogEntry)
.class Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;
.super Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;
.source "BlockWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "LogEntry"
.end annotation


# instance fields
.field final email:[B

.field final msg:[B

.field final name:[B

.field final newId:Lorg/eclipse/jgit/lib/ObjectId;

.field final oldId:Lorg/eclipse/jgit/lib/ObjectId;

.field final timeSecs:J

.field final tz:S


# direct methods
.method constructor <init>(Ljava/lang/String;JLorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V
    .registers 8

    .line 523
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->key(Ljava/lang/String;J)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;-><init>([B)V

    .line 525
    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 526
    iput-object p6, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 527
    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide p1

    const-wide/16 p5, 0x3e8

    div-long/2addr p1, p5

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->timeSecs:J

    .line 528
    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/PersonIdent;->getTimeZoneOffset()I

    move-result p1

    int-to-short p1, p1

    iput-short p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->tz:S

    .line 529
    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/PersonIdent;->getName()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->name:[B

    .line 530
    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->email:[B

    .line 531
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p7, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->msg:[B

    return-void
.end method

.method static key(Ljava/lang/String;J)[B
    .registers 4

    .line 535
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 536
    array-length v0, p0

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, 0x8

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    .line 537
    array-length v0, p0

    add-int/lit8 v0, v0, -0x8

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConstants;->reverseUpdateIndex(J)J

    move-result-wide p1

    invoke-static {p0, v0, p1, p2}, Lorg/eclipse/jgit/util/NB;->encodeInt64([BIJ)V

    return-object p0
.end method


# virtual methods
.method blockType()B
    .registers 2

    const/16 v0, 0x67

    return v0
.end method

.method valueSize()I
    .registers 4

    .line 554
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->name:[B

    array-length v0, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v0

    add-int/lit8 v0, v0, 0x28

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->name:[B

    array-length v1, v1

    add-int/2addr v0, v1

    .line 555
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->email:[B

    array-length v1, v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->email:[B

    array-length v1, v1

    add-int/2addr v0, v1

    .line 556
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->timeSecs:J

    invoke-static {v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x2

    .line 558
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->msg:[B

    array-length v1, v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->msg:[B

    array-length v1, v1

    add-int/2addr v0, v1

    return v0
.end method

.method valueType()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method writeValue(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V
    .registers 4

    .line 563
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeId(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 564
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeId(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 565
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->name:[B

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarintString([B)V

    .line 566
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->email:[B

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarintString([B)V

    .line 567
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->timeSecs:J

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarint(J)V

    .line 568
    iget-short v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->tz:S

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeInt16(I)V

    .line 569
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->msg:[B

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarintString([B)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.BlockWriter.ObjEntry (org.eclipse.jgit.internal.storage.reftable.BlockWriter$ObjEntry)
.class Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;
.super Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;
.source "BlockWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ObjEntry"
.end annotation


# instance fields
.field final blockPos:Lorg/eclipse/jgit/util/LongList;


# direct methods
.method constructor <init>(ILorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/util/LongList;)V
    .registers 4

    .line 418
    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->key(ILorg/eclipse/jgit/lib/ObjectId;)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;-><init>([B)V

    .line 419
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    return-void
.end method

.method private static key(ILorg/eclipse/jgit/lib/ObjectId;)[B
    .registers 5

    const/16 v0, 0x14

    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 424
    invoke-virtual {p1, v1, v2}, Lorg/eclipse/jgit/lib/ObjectId;->copyRawTo([BI)V

    if-ge p0, v0, :cond_f

    .line 426
    invoke-static {v1, p0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0

    :cond_f
    return-object v1
.end method


# virtual methods
.method blockType()B
    .registers 2

    const/16 v0, 0x6f

    return v0
.end method

.method markScanRequired()V
    .registers 2

    .line 432
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/LongList;->clear()V

    return-void
.end method

.method valueSize()I
    .registers 8

    .line 448
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/LongList;->size()I

    move-result v0

    if-nez v0, :cond_f

    const-wide/16 v0, 0x0

    .line 450
    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v0

    return v0

    :cond_f
    const/4 v1, 0x7

    const/4 v2, 0x0

    if-le v0, v1, :cond_1a

    int-to-long v3, v0

    .line 455
    invoke-static {v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v1

    add-int/2addr v1, v2

    goto :goto_1b

    :cond_1a
    move v1, v2

    .line 457
    :goto_1b
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v2

    add-int/2addr v1, v2

    const/4 v2, 0x1

    :goto_27
    if-lt v2, v0, :cond_2a

    return v1

    .line 459
    :cond_2a
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    add-int/lit8 v4, v2, -0x1

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v3

    .line 460
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v5, v2}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v5

    sub-long/2addr v5, v3

    .line 461
    invoke-static {v5, v6}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_27
.end method

.method valueType()I
    .registers 3

    .line 442
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/LongList;->size()I

    move-result v0

    if-eqz v0, :cond_c

    const/4 v1, 0x7

    if-gt v0, v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method writeValue(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 468
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/LongList;->size()I

    move-result v0

    if-nez v0, :cond_e

    const-wide/16 v0, 0x0

    .line 470
    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarint(J)V

    return-void

    :cond_e
    const/4 v1, 0x7

    if-le v0, v1, :cond_15

    int-to-long v1, v0

    .line 475
    invoke-virtual {p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarint(J)V

    .line 477
    :cond_15
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarint(J)V

    const/4 v1, 0x1

    :goto_20
    if-lt v1, v0, :cond_23

    return-void

    .line 479
    :cond_23
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v2

    .line 480
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$ObjEntry;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v4, v1}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v4

    sub-long/2addr v4, v2

    .line 481
    invoke-virtual {p1, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarint(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_20
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.BlockWriter.RefEntry (org.eclipse.jgit.internal.storage.reftable.BlockWriter$RefEntry)
.class Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;
.super Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;
.source "BlockWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RefEntry"
.end annotation


# instance fields
.field final ref:Lorg/eclipse/jgit/lib/Ref;

.field final updateIndexDelta:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/Ref;J)V
    .registers 5

    .line 327
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->nameUtf8(Lorg/eclipse/jgit/lib/Ref;)[B

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$Entry;-><init>([B)V

    .line 328
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    .line 329
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->updateIndexDelta:J

    return-void
.end method

.method private static nameUtf8(Lorg/eclipse/jgit/lib/Ref;)[B
    .registers 2

    .line 410
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method blockType()B
    .registers 2

    const/16 v0, 0x72

    return v0
.end method

.method valueSize()I
    .registers 5

    .line 352
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->updateIndexDelta:J

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v0

    .line 353
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->valueType()I

    move-result v1

    if-eqz v1, :cond_3b

    const/4 v2, 0x1

    if-eq v1, v2, :cond_39

    const/4 v2, 0x2

    if-eq v1, v2, :cond_36

    const/4 v2, 0x3

    if-ne v1, v2, :cond_30

    .line 361
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 362
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->nameUtf8(Lorg/eclipse/jgit/lib/Ref;)[B

    move-result-object v1

    array-length v1, v1

    int-to-long v2, v1

    .line 363
    invoke-static {v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->computeVarintSize(J)I

    move-result v2

    add-int/2addr v0, v2

    add-int/2addr v0, v1

    return v0

    .line 366
    :cond_30
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_36
    add-int/lit8 v0, v0, 0x28

    return v0

    :cond_39
    add-int/lit8 v0, v0, 0x14

    :cond_3b
    return v0
.end method

.method valueType()I
    .registers 3

    .line 339
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x3

    return v0

    .line 341
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-nez v0, :cond_1e

    const/4 v0, 0x0

    return v0

    .line 343
    :cond_1e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_28

    const/4 v0, 0x2

    return v0

    :cond_28
    const/4 v0, 0x1

    return v0
.end method

.method writeValue(Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 371
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->updateIndexDelta:J

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarint(J)V

    .line 372
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->valueType()I

    move-result v0

    if-eqz v0, :cond_93

    const/4 v1, 0x1

    if-eq v0, v1, :cond_67

    const/4 v1, 0x2

    if-eq v0, v1, :cond_30

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2a

    .line 401
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 402
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarintString(Ljava/lang/String;)V

    return-void

    .line 406
    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 388
    :cond_30
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 389
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 390
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v2

    if-eqz v2, :cond_5b

    if-eqz v0, :cond_4f

    if-eqz v1, :cond_4f

    .line 395
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeId(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 396
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeId(Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void

    .line 393
    :cond_4f
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidId0:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 391
    :cond_5b
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->peeledRefIsRequired:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 377
    :cond_67
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 378
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$RefEntry;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v1

    if-eqz v1, :cond_87

    if-eqz v0, :cond_7b

    .line 383
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeId(Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void

    .line 381
    :cond_7b
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidId0:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 379
    :cond_87
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->peeledRefIsRequired:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_93
    return-void
.end method
