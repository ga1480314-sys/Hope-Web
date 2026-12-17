###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndexV1 (org.eclipse.jgit.internal.storage.file.PackBitmapIndexV1)
.class Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;
.super Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;
.source "PackBitmapIndexV1.java"


# static fields
.field static final MAGIC:[B

.field private static final MAX_XOR_OFFSET:I = 0x7e

.field static final OPT_FULL:I = 0x1


# instance fields
.field private final bitmaps:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final blobs:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field private final commits:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field private final packIndex:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

.field private final reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

.field private final tags:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field private final trees:Lcom/googlecode/javaewah/EWAHCompressedBitmap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 35
    fill-array-data v0, :array_a

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->MAGIC:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x42t
        0x49t
        0x54t
        0x4dt
    .end array-data
.end method

.method constructor <init>(Ljava/io/InputStream;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 51
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v3}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    invoke-direct {v0, v3}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;-><init>(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;)V

    .line 52
    iput-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-object/from16 v3, p3

    .line 53
    iput-object v3, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    .line 54
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->getBitmaps()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object v3

    iput-object v3, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->bitmaps:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    const/16 v3, 0x20

    new-array v4, v3, [B

    const/4 v5, 0x0

    .line 57
    invoke-static {v1, v4, v5, v3}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    move v3, v5

    .line 60
    :goto_23
    sget-object v6, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->MAGIC:[B

    array-length v7, v6

    const/4 v9, 0x1

    if-lt v3, v7, :cond_188

    const/4 v3, 0x4

    .line 71
    invoke-static {v4, v3}, Lorg/eclipse/jgit/util/NB;->decodeUInt16([BI)I

    move-result v6

    if-ne v6, v9, :cond_170

    const/4 v6, 0x6

    .line 78
    invoke-static {v4, v6}, Lorg/eclipse/jgit/util/NB;->decodeUInt16([BI)I

    move-result v7

    and-int/lit8 v10, v7, 0x1

    if-eqz v10, :cond_151

    const/16 v7, 0x8

    .line 85
    invoke-static {v4, v7}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v10

    const-wide/32 v12, 0x7fffffff

    cmp-long v7, v10, v12

    if-gtz v7, :cond_145

    const/16 v7, 0x14

    new-array v7, v7, [B

    .line 90
    iput-object v7, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->packChecksum:[B

    .line 91
    iget-object v7, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->packChecksum:[B

    iget-object v12, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->packChecksum:[B

    array-length v12, v12

    const/16 v13, 0xc

    invoke-static {v4, v13, v7, v5, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 94
    new-instance v7, Lorg/eclipse/jgit/internal/storage/file/SimpleDataInput;

    invoke-direct {v7, v1}, Lorg/eclipse/jgit/internal/storage/file/SimpleDataInput;-><init>(Ljava/io/InputStream;)V

    .line 95
    invoke-static {v7}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->readBitmap(Ljava/io/DataInput;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v12

    iput-object v12, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->commits:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 96
    invoke-static {v7}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->readBitmap(Ljava/io/DataInput;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v12

    iput-object v12, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->trees:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 97
    invoke-static {v7}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->readBitmap(Ljava/io/DataInput;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v12

    iput-object v12, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->blobs:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 98
    invoke-static {v7}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->readBitmap(Ljava/io/DataInput;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v12

    iput-object v12, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->tags:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    const/16 v12, 0x7e

    new-array v13, v12, [Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    move v14, v5

    :goto_78
    long-to-int v15, v10

    if-lt v14, v15, :cond_7c

    return-void

    .line 105
    :cond_7c
    invoke-static {v1, v4, v5, v6}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 106
    invoke-static {v4, v5}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v15

    aget-byte v6, v4, v3

    const/16 v16, 0x5

    aget-byte v3, v4, v16

    .line 109
    invoke-static {v7}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->readBitmap(Ljava/io/DataInput;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v8

    if-ltz v15, :cond_12d

    if-ltz v6, :cond_115

    if-gt v6, v12, :cond_f4

    if-gt v6, v14, :cond_d5

    .line 127
    invoke-virtual {v2, v15}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v15

    if-lez v6, :cond_bc

    sub-int v17, v14, v6

    .line 131
    rem-int/lit8 v17, v17, 0x7e

    aget-object v17, v13, v17

    if-eqz v17, :cond_a4

    goto :goto_be

    .line 133
    :cond_a4
    new-instance v1, Ljava/io/IOException;

    .line 134
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidId:Ljava/lang/String;

    new-array v3, v9, [Ljava/lang/Object;

    .line 135
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    .line 133
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_bc
    const/16 v17, 0x0

    :goto_be
    move-object/from16 v6, v17

    .line 138
    new-instance v12, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    invoke-direct {v12, v15, v8, v6, v3}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;I)V

    .line 140
    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->bitmaps:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v3, v12}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    .line 141
    rem-int/lit8 v3, v14, 0x7e

    aput-object v12, v13, v3

    add-int/lit8 v14, v14, 0x1

    const/4 v3, 0x4

    const/4 v6, 0x6

    const/16 v12, 0x7e

    goto :goto_78

    .line 123
    :cond_d5
    new-instance v1, Ljava/io/IOException;

    .line 124
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->expectedLessThanGot:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    .line 125
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v9

    .line 123
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_f4
    const/4 v3, 0x2

    .line 118
    new-instance v1, Ljava/io/IOException;

    .line 119
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->expectedLessThanGot:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    const/16 v4, 0x7e

    .line 120
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    .line 121
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v9

    .line 118
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 115
    :cond_115
    new-instance v1, Ljava/io/IOException;

    .line 116
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidId:Ljava/lang/String;

    new-array v3, v9, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    .line 115
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 112
    :cond_12d
    new-instance v1, Ljava/io/IOException;

    .line 113
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidId:Ljava/lang/String;

    new-array v3, v9, [Ljava/lang/Object;

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    .line 112
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 87
    :cond_145
    new-instance v1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->indexFileIsTooLargeForJgit:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 80
    :cond_151
    new-instance v1, Ljava/io/IOException;

    .line 81
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->expectedGot:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    .line 82
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v9

    .line 80
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 73
    :cond_170
    new-instance v1, Ljava/io/IOException;

    .line 74
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unsupportedPackIndexVersion:Ljava/lang/String;

    new-array v3, v9, [Ljava/lang/Object;

    .line 75
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    .line 73
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 61
    :cond_188
    aget-byte v7, v4, v3

    aget-byte v8, v6, v3

    if-ne v7, v8, :cond_192

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_23

    .line 62
    :cond_192
    array-length v1, v6

    new-array v1, v1, [B

    .line 63
    array-length v2, v6

    invoke-static {v4, v5, v1, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 64
    new-instance v2, Ljava/io/IOException;

    .line 65
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->expectedGot:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 66
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v9

    .line 64
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static readBitmap(Ljava/io/DataInput;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 213
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    .line 214
    invoke-virtual {v0, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->deserialize(Ljava/io/DataInput;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 4

    .line 196
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 197
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->getPackIndex()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->getPackIndex()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1

    if-ne v0, p1, :cond_13

    const/4 p1, 0x1

    return p1

    :cond_13
    return v1
.end method

.method public findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 6

    .line 148
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-nez p1, :cond_e

    const/4 p1, -0x1

    return p1

    .line 151
    :cond_e
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->findPostion(J)I

    move-result p1

    return p1
.end method

.method public getBitmapCount()I
    .registers 2

    .line 189
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->bitmaps:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->size()I

    move-result v0

    return v0
.end method

.method public getObject(I)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->findObjectByPosition(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    if-eqz p1, :cond_9

    return-object p1

    .line 159
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public getObjectCount()I
    .registers 3

    .line 166
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method getPackIndex()Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    .registers 2

    .line 208
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 204
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->getPackIndex()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public ofObjectType(Lcom/googlecode/javaewah/EWAHCompressedBitmap;I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    const/4 v0, 0x1

    if-eq p2, v0, :cond_27

    const/4 v0, 0x2

    if-eq p2, v0, :cond_20

    const/4 v0, 0x3

    if-eq p2, v0, :cond_19

    const/4 v0, 0x4

    if-ne p2, v0, :cond_13

    .line 181
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->tags:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p2, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1

    .line 183
    :cond_13
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 175
    :cond_19
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->blobs:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p2, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1

    .line 177
    :cond_20
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->trees:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p2, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1

    .line 179
    :cond_27
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->commits:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p2, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1
.end method
