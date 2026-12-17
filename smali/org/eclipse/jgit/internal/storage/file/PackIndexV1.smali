###### Class org.eclipse.jgit.internal.storage.file.PackIndexV1 (org.eclipse.jgit.internal.storage.file.PackIndexV1)
.class Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;
.super Lorg/eclipse/jgit/internal/storage/file/PackIndex;
.source "PackIndexV1.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;
    }
.end annotation


# static fields
.field private static final IDX_HDR_LEN:I = 0x400


# instance fields
.field private final idxHeader:[J

.field idxdata:[[B

.field private objectCnt:J


# direct methods
.method constructor <init>(Ljava/io/InputStream;[B)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;-><init>()V

    const/16 v0, 0x400

    new-array v1, v0, [B

    .line 44
    array-length v2, p2

    const/4 v3, 0x0

    invoke-static {p2, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 45
    array-length v2, p2

    array-length p2, p2

    sub-int/2addr v0, p2

    invoke-static {p1, v1, v2, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    const/16 p2, 0x100

    new-array p2, p2, [J

    .line 47
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxHeader:[J

    move p2, v3

    .line 48
    :goto_19
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxHeader:[J

    array-length v2, v0

    if-lt p2, v2, :cond_75

    .line 50
    array-length p2, v0

    new-array p2, p2, [[B

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    move p2, v3

    .line 51
    :goto_24
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxHeader:[J

    array-length v1, v0

    if-lt p2, v1, :cond_3e

    const/16 p2, 0xff

    .line 67
    aget-wide v1, v0, p2

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->objectCnt:J

    const/16 p2, 0x14

    new-array p2, p2, [B

    .line 69
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->packChecksum:[B

    .line 70
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->packChecksum:[B

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->packChecksum:[B

    array-length v0, v0

    invoke-static {p1, p2, v3, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    return-void

    :cond_3e
    if-nez p2, :cond_43

    .line 54
    aget-wide v1, v0, p2

    goto :goto_4a

    .line 56
    :cond_43
    aget-wide v1, v0, p2

    add-int/lit8 v4, p2, -0x1

    aget-wide v4, v0, v4

    sub-long/2addr v1, v4

    :goto_4a
    const-wide/16 v4, 0x0

    cmp-long v0, v1, v4

    if-lez v0, :cond_72

    const-wide/16 v4, 0x18

    mul-long/2addr v1, v4

    const-wide/32 v4, 0x7ffffff7

    cmp-long v0, v1, v4

    if-gtz v0, :cond_66

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    long-to-int v1, v1

    new-array v1, v1, [B

    aput-object v1, v0, p2

    .line 64
    array-length v0, v1

    invoke-static {p1, v1, v3, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    goto :goto_72

    .line 61
    :cond_66
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->indexFileIsTooLargeForJgit:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_72
    :goto_72
    add-int/lit8 p2, p2, 0x1

    goto :goto_24

    :cond_75
    mul-int/lit8 v2, p2, 0x4

    .line 49
    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v4

    aput-wide v4, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_19
.end method

.method private findLevelOne(J)I
    .registers 7

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxHeader:[J

    const-wide/16 v1, 0x1

    add-long/2addr p1, v1

    invoke-static {v0, p1, p2}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result p1

    if-ltz p1, :cond_1f

    .line 96
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxHeader:[J

    aget-wide v0, p2, p1

    :goto_f
    if-lez p1, :cond_22

    .line 97
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxHeader:[J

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

    .line 108
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxHeader:[J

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

.method private static idOffset(I)I
    .registers 1

    mul-int/lit8 p0, p0, 0x18

    add-int/lit8 p0, p0, 0x4

    return p0
.end method


# virtual methods
.method public findCRC32(Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 2

    .line 159
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 11

    .line 132
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->getFirstByte()I

    move-result v0

    .line 133
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    aget-object v0, v1, v0

    const-wide/16 v1, -0x1

    if-nez v0, :cond_d

    return-wide v1

    .line 136
    :cond_d
    array-length v3, v0

    const/16 v4, 0x18

    div-int/2addr v3, v4

    const/4 v5, 0x0

    :cond_12
    add-int v6, v5, v3

    ushr-int/lit8 v6, v6, 0x1

    .line 140
    invoke-static {v6}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idOffset(I)I

    move-result v7

    .line 141
    invoke-virtual {p1, v0, v7}, Lorg/eclipse/jgit/lib/AnyObjectId;->compareTo([BI)I

    move-result v8

    if-gez v8, :cond_22

    move v3, v6

    goto :goto_4e

    :cond_22
    if-nez v8, :cond_4b

    add-int/lit8 p1, v7, -0x4

    .line 145
    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    add-int/lit8 v1, v7, -0x3

    .line 146
    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, v7, -0x2

    .line 147
    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v7, v7, -0x1

    .line 148
    aget-byte v0, v0, v7

    and-int/lit16 v0, v0, 0xff

    int-to-long v5, p1

    shl-long v3, v5, v4

    shl-int/lit8 p1, v1, 0x10

    int-to-long v5, p1

    or-long/2addr v3, v5

    shl-int/lit8 p1, v2, 0x8

    int-to-long v1, p1

    or-long/2addr v1, v3

    int-to-long v3, v0

    or-long v0, v1, v3

    return-wide v0

    :cond_4b
    add-int/lit8 v6, v6, 0x1

    move v5, v6

    :goto_4e
    if-lt v5, v3, :cond_12

    return-wide v1
.end method

.method public getObjectCount()J
    .registers 3

    .line 76
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->objectCnt:J

    return-wide v0
.end method

.method public getObjectId(J)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4

    .line 115
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->findLevelOne(J)I

    move-result v0

    .line 116
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->getLevelTwo(JI)I

    move-result p1

    .line 117
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idOffset(I)I

    move-result p1

    .line 118
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    aget-object p2, p2, v0

    invoke-static {p2, p1}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method getOffset(J)J
    .registers 4

    .line 123
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->findLevelOne(J)I

    move-result v0

    .line 124
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->getLevelTwo(JI)I

    move-result p1

    mul-int/lit8 p1, p1, 0x18

    .line 126
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    aget-object p2, p2, v0

    invoke-static {p2, p1}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide p1

    return-wide p1
.end method

.method public getOffset64Count()J
    .registers 8

    .line 83
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_d

    return-wide v1

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    .line 84
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->getOffset()J

    move-result-wide v3

    const-wide/32 v5, 0x7fffffff

    cmp-long v3, v3, v5

    if-ltz v3, :cond_6

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    goto :goto_6
.end method

.method public hasCRC32Support()Z
    .registers 2

    const/4 v0, 0x0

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

    .line 171
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;)V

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

    .line 178
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->getFirstByte()I

    move-result v1

    aget-object v0, v0, v1

    if-nez v0, :cond_b

    return-void

    .line 181
    :cond_b
    array-length v1, v0

    div-int/lit8 v1, v1, 0x18

    const/4 v2, 0x0

    move v3, v1

    :cond_10
    add-int v4, v2, v3

    ushr-int/lit8 v4, v4, 0x1

    .line 186
    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idOffset(I)I

    move-result v5

    invoke-virtual {p2, v0, v5}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare([BI)I

    move-result v5

    if-gez v5, :cond_20

    move v3, v4

    goto :goto_5a

    :cond_20
    if-nez v5, :cond_57

    :goto_22
    if-lez v4, :cond_34

    add-int/lit8 v2, v4, -0x1

    .line 193
    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idOffset(I)I

    move-result v2

    invoke-virtual {p2, v0, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare([BI)I

    move-result v2

    if-eqz v2, :cond_31

    goto :goto_34

    :cond_31
    add-int/lit8 v4, v4, -0x1

    goto :goto_22

    :cond_34
    :goto_34
    if-ge v4, v1, :cond_56

    .line 195
    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idOffset(I)I

    move-result v2

    invoke-virtual {p2, v0, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare([BI)I

    move-result v2

    if-eqz v2, :cond_41

    goto :goto_56

    .line 196
    :cond_41
    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idOffset(I)I

    move-result v2

    invoke-static {v0, v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 197
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v2

    if-le v2, p3, :cond_53

    goto :goto_56

    :cond_53
    add-int/lit8 v4, v4, 0x1

    goto :goto_34

    :cond_56
    :goto_56
    return-void

    :cond_57
    add-int/lit8 v4, v4, 0x1

    move v2, v4

    :goto_5a
    if-lt v2, v3, :cond_10

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackIndexV1.IndexV1Iterator (org.eclipse.jgit.internal.storage.file.PackIndexV1$IndexV1Iterator)
.class Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;
.super Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;
.source "PackIndexV1.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IndexV1Iterator"
.end annotation


# instance fields
.field levelOne:I

.field levelTwo:I

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;)V
    .registers 2

    .line 210
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;)V
    .registers 3

    .line 210
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;)V

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;)Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;
    .registers 1

    .line 210
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;

    return-object p0
.end method


# virtual methods
.method protected initEntry()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
    .registers 2

    .line 217
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator$1;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;)V

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
    .registers 5

    .line 228
    :goto_0
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelOne:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    array-length v1, v1

    if-ge v0, v1, :cond_4d

    .line 229
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelOne:I

    aget-object v0, v0, v1

    if-nez v0, :cond_14

    goto :goto_46

    .line 231
    :cond_14
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelTwo:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelOne:I

    aget-object v1, v1, v2

    array-length v1, v1

    if-ge v0, v1, :cond_43

    .line 232
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->entry:Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelOne:I

    aget-object v1, v1, v2

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelTwo:I

    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v1

    iput-wide v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->offset:J

    .line 233
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelTwo:I

    add-int/lit8 v0, v0, 0x18

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelTwo:I

    .line 234
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->returnedNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->returnedNumber:J

    .line 235
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->entry:Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    return-object v0

    :cond_43
    const/4 v0, 0x0

    .line 237
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelTwo:I

    .line 228
    :goto_46
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelOne:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelOne:I

    goto :goto_0

    .line 239
    :cond_4d
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackIndexV1.IndexV1Iterator.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.PackIndexV1$IndexV1Iterator$1)
.class Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator$1;
.super Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
.source "PackIndexV1.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->initEntry()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;)V
    .registers 2

    .line 217
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;-><init>()V

    return-void
.end method


# virtual methods
.method protected ensureId()V
    .registers 4

    .line 220
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator$1;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;)Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;->idxdata:[[B

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;

    iget v2, v2, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelOne:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;

    iget v2, v2, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1$IndexV1Iterator;->levelTwo:I

    add-int/lit8 v2, v2, -0x14

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([BI)V

    return-void
.end method
