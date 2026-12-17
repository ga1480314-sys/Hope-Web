###### Class org.eclipse.jgit.internal.storage.file.PackReverseIndex (org.eclipse.jgit.internal.storage.file.PackReverseIndex)
.class public Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;
.super Ljava/lang/Object;
.source "PackReverseIndex.java"


# instance fields
.field private final bucketSize:J

.field private final index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

.field private final nth:[I

.field private final offsetIndex:[I


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V
    .registers 19

    move-object/from16 v0, p0

    .line 58
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v1, p1

    .line 59
    iput-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    .line 61
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long v6, v2, v4

    const-wide/32 v8, 0x7fffffff

    cmp-long v6, v6, v8

    if-gtz v6, :cond_aa

    const-wide/16 v6, 0x0

    cmp-long v8, v2, v6

    const/4 v9, 0x0

    if-nez v8, :cond_30

    const-wide v1, 0x7fffffffffffffffL

    .line 67
    iput-wide v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->bucketSize:J

    const/4 v1, 0x1

    new-array v1, v1, [I

    .line 68
    iput-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->offsetIndex:[I

    new-array v1, v9, [I

    .line 69
    iput-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->nth:[I

    return-void

    :cond_30
    long-to-int v8, v2

    .line 73
    new-array v10, v8, [J

    .line 77
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v11, v9

    :goto_38
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_95

    .line 84
    div-long/2addr v6, v2

    add-long/2addr v6, v4

    iput-wide v6, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->bucketSize:J

    .line 85
    new-array v12, v8, [I

    add-int/lit8 v1, v8, 0x1

    .line 86
    new-array v13, v1, [I

    move v1, v9

    :goto_49
    if-lt v1, v8, :cond_86

    .line 97
    new-array v1, v8, [I

    iput-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->nth:[I

    .line 98
    iput-object v12, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->offsetIndex:[I

    move v2, v9

    move v3, v2

    :goto_53
    if-lt v2, v8, :cond_56

    return-void

    .line 102
    :cond_56
    aget v1, v12, v2

    move v4, v1

    move v9, v3

    :goto_5a
    if-gtz v4, :cond_64

    .line 113
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->offsetIndex:[I

    aput v9, v1, v2

    add-int/lit8 v2, v2, 0x1

    move v3, v9

    goto :goto_53

    :cond_64
    add-int/lit8 v5, v4, -0x1

    .line 104
    aget-wide v6, v10, v5

    add-int/lit8 v11, v9, 0x1

    :goto_6a
    if-lt v3, v9, :cond_6d

    goto :goto_79

    .line 107
    :cond_6d
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->nth:[I

    add-int/lit8 v14, v9, -0x1

    aget v14, v1, v14

    aget-wide v15, v10, v14

    cmp-long v15, v6, v15

    if-lez v15, :cond_81

    .line 111
    :goto_79
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->nth:[I

    aput v5, v1, v9

    .line 102
    aget v4, v13, v4

    move v9, v11

    goto :goto_5a

    .line 109
    :cond_81
    aput v14, v1, v9

    add-int/lit8 v9, v9, -0x1

    goto :goto_6a

    .line 88
    :cond_86
    aget-wide v2, v10, v1

    .line 89
    iget-wide v4, v0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->bucketSize:J

    div-long/2addr v2, v4

    long-to-int v2, v2

    add-int/lit8 v1, v1, 0x1

    .line 91
    aget v3, v12, v2

    .line 92
    aput v1, v12, v2

    .line 93
    aput v3, v13, v1

    goto :goto_49

    .line 77
    :cond_95
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    .line 78
    invoke-virtual {v12}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->getOffset()J

    move-result-wide v12

    add-int/lit8 v14, v11, 0x1

    .line 79
    aput-wide v12, v10, v11

    cmp-long v11, v12, v6

    if-lez v11, :cond_a8

    move-wide v6, v12

    :cond_a8
    move v11, v14

    goto :goto_38

    .line 63
    :cond_aa
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 64
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->hugeIndexesAreNotSupportedByJgitYet:Ljava/lang/String;

    .line 63
    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private binarySearch(J)I
    .registers 9

    .line 166
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->bucketSize:J

    div-long v0, p1, v0

    long-to-int v0, v0

    if-nez v0, :cond_9

    const/4 v1, 0x0

    goto :goto_f

    .line 167
    :cond_9
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->offsetIndex:[I

    add-int/lit8 v2, v0, -0x1

    aget v1, v1, v2

    .line 168
    :goto_f
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->offsetIndex:[I

    aget v0, v2, v0

    :goto_13
    if-lt v1, v0, :cond_17

    const/4 p1, -0x1

    return p1

    :cond_17
    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 171
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->nth:[I

    aget v4, v4, v2

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getOffset(J)J

    move-result-wide v3

    cmp-long v3, p1, v3

    if-gez v3, :cond_2c

    move v0, v2

    goto :goto_13

    :cond_2c
    if-nez v3, :cond_2f

    return v2

    :cond_2f
    add-int/lit8 v1, v2, 0x1

    goto :goto_13
.end method


# virtual methods
.method public findNextOffset(JJ)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 149
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->binarySearch(J)I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_18

    add-int/2addr v0, v1

    .line 156
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->nth:[I

    array-length p2, p1

    if-ne v0, p2, :cond_e

    return-wide p3

    .line 158
    :cond_e
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    aget p1, p1, v0

    int-to-long p3, p1

    invoke-virtual {p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getOffset(J)J

    move-result-wide p1

    return-wide p1

    .line 151
    :cond_18
    new-instance p3, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 153
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->cantFindObjectInReversePackIndexForTheSpecifiedOffset:Ljava/lang/String;

    new-array v0, v1, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 154
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v0, v1

    .line 152
    invoke-static {p4, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 151
    invoke-direct {p3, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public findObject(J)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4

    .line 126
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->binarySearch(J)I

    move-result p1

    if-gez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 129
    :cond_8
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->nth:[I

    aget p1, v0, p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method findObjectByPosition(I)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4

    .line 183
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->nth:[I

    aget p1, v1, p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method findPostion(J)I
    .registers 3

    .line 162
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->binarySearch(J)I

    move-result p1

    return p1
.end method
