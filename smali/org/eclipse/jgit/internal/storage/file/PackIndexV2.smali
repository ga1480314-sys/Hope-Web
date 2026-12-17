###### Class org.eclipse.jgit.internal.storage.file.PackIndexV2 (org.eclipse.jgit.internal.storage.file.PackIndexV2)
.class Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;
.super Lorg/eclipse/jgit/internal/storage/file/PackIndex;
.source "PackIndexV2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;
    }
.end annotation


# static fields
.field private static final FANOUT:I = 0x100

.field private static final IS_O64:J = 0x80000000L

.field private static final NO_BYTES:[B

.field private static final NO_INTS:[I


# instance fields
.field private crc32:[[B

.field private final fanoutTable:[J

.field names:[[I

.field private objectCnt:J

.field offset32:[[B

.field offset64:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [I

    .line 36
    sput-object v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->NO_INTS:[I

    new-array v0, v0, [B

    .line 38
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->NO_BYTES:[B

    return-void
.end method

.method constructor <init>(Ljava/io/InputStream;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;-><init>()V

    const/16 v0, 0x400

    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 58
    invoke-static {p1, v1, v2, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    const/16 v0, 0x100

    new-array v3, v0, [J

    .line 59
    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->fanoutTable:[J

    move v3, v2

    :goto_12
    if-lt v3, v0, :cond_fd

    .line 62
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->fanoutTable:[J

    const/16 v3, 0xff

    aget-wide v3, v1, v3

    iput-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->objectCnt:J

    new-array v1, v0, [[I

    .line 64
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->names:[[I

    new-array v1, v0, [[B

    .line 65
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset32:[[B

    new-array v1, v0, [[B

    .line 66
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->crc32:[[B

    move v1, v2

    :goto_29
    if-lt v1, v0, :cond_75

    move v1, v2

    :goto_2c
    if-lt v1, v0, :cond_6a

    move v1, v2

    move v3, v1

    :goto_30
    if-lt v3, v0, :cond_52

    if-lez v1, :cond_3f

    mul-int/lit8 v1, v1, 0x8

    .line 124
    new-array v0, v1, [B

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset64:[B

    .line 125
    array-length v1, v0

    invoke-static {p1, v0, v2, v1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    goto :goto_43

    .line 127
    :cond_3f
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->NO_BYTES:[B

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset64:[B

    :goto_43
    const/16 v0, 0x14

    new-array v0, v0, [B

    .line 130
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->packChecksum:[B

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->packChecksum:[B

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->packChecksum:[B

    array-length v1, v1

    invoke-static {p1, v0, v2, v1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    return-void

    .line 114
    :cond_52
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset32:[[B

    aget-object v4, v4, v3

    .line 115
    array-length v5, v4

    invoke-static {p1, v4, v2, v5}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    move v5, v2

    .line 116
    :goto_5b
    array-length v6, v4

    if-lt v5, v6, :cond_61

    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    .line 117
    :cond_61
    aget-byte v6, v4, v5

    if-gez v6, :cond_67

    add-int/lit8 v1, v1, 0x1

    :cond_67
    add-int/lit8 v5, v5, 0x4

    goto :goto_5b

    .line 107
    :cond_6a
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->crc32:[[B

    aget-object v3, v3, v1

    array-length v4, v3

    invoke-static {p1, v3, v2, v4}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2c

    :cond_75
    if-nez v1, :cond_7c

    .line 75
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->fanoutTable:[J

    aget-wide v4, v3, v1

    goto :goto_85

    .line 77
    :cond_7c
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->fanoutTable:[J

    aget-wide v4, v3, v1

    add-int/lit8 v6, v1, -0x1

    aget-wide v6, v3, v6

    sub-long/2addr v4, v6

    :goto_85
    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-nez v3, :cond_9c

    .line 80
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->names:[[I

    sget-object v4, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->NO_INTS:[I

    aput-object v4, v3, v1

    .line 81
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset32:[[B

    sget-object v4, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->NO_BYTES:[B

    aput-object v4, v3, v1

    .line 82
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->crc32:[[B

    aput-object v4, v3, v1

    goto :goto_c9

    :cond_9c
    if-ltz v3, :cond_e4

    const-wide/16 v6, 0x14

    mul-long/2addr v6, v4

    const-wide/32 v8, 0x7ffffff7

    cmp-long v3, v6, v8

    if-gtz v3, :cond_d8

    long-to-int v3, v6

    .line 94
    new-array v6, v3, [B

    ushr-int/lit8 v7, v3, 0x2

    .line 95
    new-array v8, v7, [I

    .line 96
    invoke-static {p1, v6, v2, v3}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    move v3, v2

    :goto_b3
    if-lt v3, v7, :cond_cd

    .line 100
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->names:[[I

    aput-object v8, v3, v1

    .line 101
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset32:[[B

    const-wide/16 v6, 0x4

    mul-long/2addr v4, v6

    long-to-int v4, v4

    new-array v5, v4, [B

    aput-object v5, v3, v1

    .line 102
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->crc32:[[B

    new-array v4, v4, [B

    aput-object v4, v3, v1

    :goto_c9
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_29

    :cond_cd
    shl-int/lit8 v9, v3, 0x2

    .line 98
    invoke-static {v6, v9}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v9

    aput v9, v8, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_b3

    .line 91
    :cond_d8
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->indexFileIsTooLargeForJgit:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 85
    :cond_e4
    new-instance p1, Ljava/io/IOException;

    .line 86
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->indexFileCorruptedNegativeBucketCount:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 87
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    .line 85
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 61
    :cond_fd
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->fanoutTable:[J

    mul-int/lit8 v5, v3, 0x4

    invoke-static {v1, v5}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v5

    aput-wide v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_12
.end method

.method private binarySearchLevelTwo(Lorg/eclipse/jgit/lib/AnyObjectId;I)I
    .registers 8

    .line 261
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->names:[[I

    aget-object v0, v0, p2

    .line 262
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset32:[[B

    aget-object p2, v1, p2

    array-length p2, p2

    ushr-int/lit8 p2, p2, 0x2

    const/4 v1, -0x1

    if-nez p2, :cond_f

    return v1

    :cond_f
    const/4 v2, 0x0

    :cond_10
    add-int v3, v2, p2

    ushr-int/lit8 v3, v3, 0x1

    shl-int/lit8 v4, v3, 0x2

    add-int/2addr v4, v3

    .line 271
    invoke-virtual {p1, v0, v4}, Lorg/eclipse/jgit/lib/AnyObjectId;->compareTo([II)I

    move-result v4

    if-gez v4, :cond_1f

    move p2, v3

    goto :goto_25

    :cond_1f
    if-nez v4, :cond_22

    return v3

    :cond_22
    add-int/lit8 v3, v3, 0x1

    move v2, v3

    :goto_25
    if-lt v2, p2, :cond_10

    return v1
.end method

.method private findLevelOne(J)I
    .registers 7

    .line 147
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->fanoutTable:[J

    const-wide/16 v1, 0x1

    add-long/2addr p1, v1

    invoke-static {v0, p1, p2}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result p1

    if-ltz p1, :cond_1f

    .line 152
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->fanoutTable:[J

    aget-wide v0, p2, p1

    :goto_f
    if-lez p1, :cond_22

    .line 153
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->fanoutTable:[J

    add-int/lit8 v2, p1, -0x1

    aget-wide v2, p2, v2

    cmp-long p2, v0, v2

    if-eqz p2, :cond_1c

    goto :goto_22

    :cond_1c
    add-int/lit8 p1, p1, -0x1

    goto :goto_f

    :cond_1f
    add-int/lit8 p1, p1, 0x1

    neg-int p1, p1

    :cond_22
    :goto_22
    return p1
.end method

.method private getLevelTwo(JI)I
    .registers 7

    if-lez p3, :cond_9

    .line 164
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->fanoutTable:[J

    add-int/lit8 p3, p3, -0x1

    aget-wide v1, v0, p3

    goto :goto_b

    :cond_9
    const-wide/16 v1, 0x0

    :goto_b
    sub-long/2addr p1, v1

    long-to-int p1, p1

    return p1
.end method

.method private getOffset(II)J
    .registers 7

    .line 196
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset32:[[B

    aget-object p1, v0, p1

    shl-int/lit8 p2, p2, 0x2

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide p1

    const-wide v0, 0x80000000L

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_25

    .line 198
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset64:[B

    const-wide v1, -0x80000001L

    and-long/2addr p1, v1

    long-to-int p1, p1

    mul-int/lit8 p1, p1, 0x8

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/NB;->decodeUInt64([BI)J

    move-result-wide p1

    :cond_25
    return-wide p1
.end method

.method private static idOffset(I)I
    .registers 2

    shl-int/lit8 v0, p0, 0x2

    add-int/2addr v0, p0

    return v0
.end method


# virtual methods
.method public findCRC32(Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    .line 205
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->getFirstByte()I

    move-result v0

    .line 206
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->binarySearchLevelTwo(Lorg/eclipse/jgit/lib/AnyObjectId;I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_16

    .line 209
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->crc32:[[B

    aget-object p1, p1, v0

    shl-int/lit8 v0, v1, 0x2

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v0

    return-wide v0

    .line 208
    :cond_16
    new-instance v0, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    const-string v1, "unknown"

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0
.end method

.method public findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 4

    .line 188
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->getFirstByte()I

    move-result v0

    .line 189
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->binarySearchLevelTwo(Lorg/eclipse/jgit/lib/AnyObjectId;I)I

    move-result p1

    const/4 v1, -0x1

    if-ne p1, v1, :cond_e

    const-wide/16 v0, -0x1

    return-wide v0

    .line 192
    :cond_e
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->getOffset(II)J

    move-result-wide v0

    return-wide v0
.end method

.method public getObjectCount()J
    .registers 3

    .line 137
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->objectCnt:J

    return-wide v0
.end method

.method public getObjectId(J)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 5

    .line 171
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->findLevelOne(J)I

    move-result v0

    .line 172
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->getLevelTwo(JI)I

    move-result p1

    shl-int/lit8 p2, p1, 0x2

    .line 174
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->names:[[I

    aget-object v0, v1, v0

    add-int/2addr p2, p1

    invoke-static {v0, p2}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([II)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public getOffset(J)J
    .registers 4

    .line 180
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->findLevelOne(J)I

    move-result v0

    .line 181
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->getLevelTwo(JI)I

    move-result p1

    .line 182
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->getOffset(II)J

    move-result-wide p1

    return-wide p1
.end method

.method public getOffset64Count()J
    .registers 3

    .line 143
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset64:[B

    array-length v0, v0

    div-int/lit8 v0, v0, 0x8

    int-to-long v0, v0

    return-wide v0
.end method

.method public hasCRC32Support()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;",
            ">;"
        }
    .end annotation

    .line 221
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;)V

    return-object v0
.end method

.method public resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->names:[[I

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->getFirstByte()I

    move-result v1

    aget-object v0, v0, v1

    .line 229
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset32:[[B

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->getFirstByte()I

    move-result v2

    aget-object v1, v1, v2

    array-length v1, v1

    ushr-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_16

    return-void

    :cond_16
    const/4 v2, 0x0

    move v3, v1

    :cond_18
    add-int v4, v2, v3

    ushr-int/lit8 v4, v4, 0x1

    .line 236
    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->idOffset(I)I

    move-result v5

    invoke-virtual {p2, v0, v5}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare([II)I

    move-result v5

    if-gez v5, :cond_28

    move v3, v4

    goto :goto_62

    :cond_28
    if-nez v5, :cond_5f

    :goto_2a
    if-lez v4, :cond_3c

    add-int/lit8 v2, v4, -0x1

    .line 243
    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->idOffset(I)I

    move-result v2

    invoke-virtual {p2, v0, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare([II)I

    move-result v2

    if-eqz v2, :cond_39

    goto :goto_3c

    :cond_39
    add-int/lit8 v4, v4, -0x1

    goto :goto_2a

    :cond_3c
    :goto_3c
    if-ge v4, v1, :cond_5e

    .line 245
    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->idOffset(I)I

    move-result v2

    invoke-virtual {p2, v0, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare([II)I

    move-result v2

    if-eqz v2, :cond_49

    goto :goto_5e

    .line 246
    :cond_49
    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->idOffset(I)I

    move-result v2

    invoke-static {v0, v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([II)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 247
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v2

    if-le v2, p3, :cond_5b

    goto :goto_5e

    :cond_5b
    add-int/lit8 v4, v4, 0x1

    goto :goto_3c

    :cond_5e
    :goto_5e
    return-void

    :cond_5f
    add-int/lit8 v4, v4, 0x1

    move v2, v4

    :goto_62
    if-lt v2, v3, :cond_18

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackIndexV2.EntriesIteratorV2 (org.eclipse.jgit.internal.storage.file.PackIndexV2$EntriesIteratorV2)
.class Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;
.super Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;
.source "PackIndexV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EntriesIteratorV2"
.end annotation


# instance fields
.field levelOne:I

.field levelTwo:I

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;)V
    .registers 2

    .line 282
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;)V
    .registers 3

    .line 282
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;)V

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;)Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;
    .registers 1

    .line 282
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;

    return-object p0
.end method


# virtual methods
.method protected initEntry()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
    .registers 2

    .line 289
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2$1;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;)V

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
    .registers 7

    .line 300
    :goto_0
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelOne:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->names:[[I

    array-length v1, v1

    if-ge v0, v1, :cond_61

    .line 301
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelTwo:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->names:[[I

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelOne:I

    aget-object v1, v1, v2

    array-length v1, v1

    if-ge v0, v1, :cond_59

    .line 302
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelTwo:I

    div-int/lit8 v0, v0, 0x5

    mul-int/lit8 v0, v0, 0x4

    .line 303
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset32:[[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelOne:I

    aget-object v1, v1, v2

    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v0

    const-wide v2, 0x80000000L

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_45

    const-wide v2, -0x80000001L

    and-long/2addr v0, v2

    long-to-int v0, v0

    mul-int/lit8 v0, v0, 0x8

    .line 306
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->offset64:[B

    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/NB;->decodeUInt64([BI)J

    move-result-wide v0

    .line 308
    :cond_45
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->entry:Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    iput-wide v0, v2, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->offset:J

    .line 310
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelTwo:I

    add-int/lit8 v0, v0, 0x5

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelTwo:I

    .line 311
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->returnedNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->returnedNumber:J

    .line 312
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->entry:Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    return-object v0

    :cond_59
    const/4 v0, 0x0

    .line 314
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelTwo:I

    add-int/lit8 v2, v2, 0x1

    .line 300
    iput v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelOne:I

    goto :goto_0

    .line 316
    :cond_61
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackIndexV2.EntriesIteratorV2.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.PackIndexV2$EntriesIteratorV2$1)
.class Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2$1;
.super Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
.source "PackIndexV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->initEntry()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;)V
    .registers 2

    .line 289
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;-><init>()V

    return-void
.end method


# virtual methods
.method protected ensureId()V
    .registers 4

    .line 292
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2$1;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;)Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;->names:[[I

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;

    iget v2, v2, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelOne:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;

    iget v2, v2, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2$EntriesIteratorV2;->levelTwo:I

    add-int/lit8 v2, v2, -0x5

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([II)V

    return-void
.end method
