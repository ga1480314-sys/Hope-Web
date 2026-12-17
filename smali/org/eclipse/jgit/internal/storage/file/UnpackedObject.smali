###### Class org.eclipse.jgit.internal.storage.file.UnpackedObject (org.eclipse.jgit.internal.storage.file.UnpackedObject)
.class public Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;
.super Ljava/lang/Object;
.source "UnpackedObject.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;
    }
.end annotation


# static fields
.field private static final BUFFER_SIZE:I = 0x2000


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static buffer(Ljava/io/InputStream;)Ljava/io/BufferedInputStream;
    .registers 3

    .line 311
    new-instance v0, Ljava/io/BufferedInputStream;

    const/16 v1, 0x2000

    invoke-direct {v0, p0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    return-object v0
.end method

.method static checkValidEndOfStream(Ljava/io/InputStream;Ljava/util/zip/Inflater;Lorg/eclipse/jgit/lib/AnyObjectId;[B)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 210
    :goto_0
    :try_start_0
    invoke-virtual {p1, p3}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v0
    :try_end_4
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_4} :catch_5b

    if-nez v0, :cond_4f

    .line 221
    invoke-virtual {p1}, Ljava/util/zip/Inflater;->finished()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 222
    invoke-virtual {p1}, Ljava/util/zip/Inflater;->getRemaining()I

    move-result p1

    if-nez p1, :cond_1a

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    const/4 p1, -0x1

    if-ne p0, p1, :cond_1a

    return-void

    .line 223
    :cond_1a
    new-instance p0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 224
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadStream:Ljava/lang/String;

    .line 223
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p0

    .line 228
    :cond_26
    invoke-virtual {p1}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 232
    invoke-virtual {p0, p3}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_37

    const/4 v1, 0x0

    .line 236
    invoke-virtual {p1, p3, v1, v0}, Ljava/util/zip/Inflater;->setInput([BII)V

    goto :goto_0

    .line 234
    :cond_37
    new-instance p0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 235
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadStream:Ljava/lang/String;

    .line 234
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p0

    .line 229
    :cond_43
    new-instance p0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 230
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadStream:Ljava/lang/String;

    .line 229
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p0

    .line 218
    :cond_4f
    new-instance p0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 219
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectIncorrectLength:Ljava/lang/String;

    .line 218
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p0

    :catch_5b
    move-exception p0

    .line 212
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 213
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadStream:Ljava/lang/String;

    .line 212
    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 214
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/errors/CorruptObjectException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 215
    throw p1
.end method

.method static getSize(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    :try_start_0
    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->buffer(Ljava/io/InputStream;)Ljava/io/BufferedInputStream;

    move-result-object p0

    const/16 v0, 0x14

    .line 163
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->mark(I)V

    const/16 v0, 0x40

    new-array v1, v0, [B

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 165
    invoke-static {p0, v1, v3, v2}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 167
    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->isStandardFormat([B)Z

    move-result v4

    if-eqz v4, :cond_59

    .line 168
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 169
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inflater()Ljava/util/zip/Inflater;

    move-result-object p2

    .line 170
    invoke-static {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->inflate(Ljava/io/InputStream;Ljava/util/zip/Inflater;)Ljava/util/zip/InflaterInputStream;

    move-result-object p0

    .line 171
    invoke-static {p0, v1, v3, v0}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->readSome(Ljava/io/InputStream;[BII)I

    move-result p0

    const/4 p2, 0x5

    if-lt p0, p2, :cond_4d

    .line 176
    new-instance p0, Lorg/eclipse/jgit/util/MutableInteger;

    invoke-direct {p0}, Lorg/eclipse/jgit/util/MutableInteger;-><init>()V

    const/16 p2, 0x20

    .line 177
    invoke-static {p1, v1, p2, p0}, Lorg/eclipse/jgit/lib/Constants;->decodeTypeString(Lorg/eclipse/jgit/lib/AnyObjectId;[BBLorg/eclipse/jgit/util/MutableInteger;)I

    .line 178
    iget p2, p0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {v1, p2, p0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseLongBase10([BILorg/eclipse/jgit/util/MutableInteger;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-ltz p0, :cond_41

    return-wide v0

    .line 180
    :cond_41
    new-instance p0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 181
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNegativeSize:Ljava/lang/String;

    .line 180
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p0

    .line 173
    :cond_4d
    new-instance p0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 174
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNoHeader:Ljava/lang/String;

    .line 173
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p0

    :cond_59
    const/16 p2, 0x12

    .line 185
    invoke-static {p0, v1, v2, p2}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->readSome(Ljava/io/InputStream;[BII)I

    aget-byte p0, v1, v3

    and-int/lit16 p0, p0, 0xff

    and-int/lit8 p2, p0, 0xf

    int-to-long v2, p2

    const/4 p2, 0x1

    const/4 v0, 0x4

    :goto_67
    and-int/lit16 p0, p0, 0x80

    if-nez p0, :cond_6c

    return-wide v2

    :cond_6c
    add-int/lit8 p0, p2, 0x1

    .line 191
    aget-byte p2, v1, p2
    :try_end_70
    .catch Ljava/util/zip/ZipException; {:try_start_0 .. :try_end_70} :catch_7d

    and-int/lit16 p2, p2, 0xff

    and-int/lit8 v4, p2, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v0

    add-long/2addr v2, v4

    add-int/lit8 v0, v0, 0x7

    move v6, p2

    move p2, p0

    move p0, v6

    goto :goto_67

    :catch_7d
    move-exception p0

    .line 197
    new-instance p2, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 198
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadStream:Ljava/lang/String;

    .line 197
    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 199
    invoke-virtual {p2, p0}, Lorg/eclipse/jgit/errors/CorruptObjectException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 200
    throw p2
.end method

.method static inflate(Ljava/io/InputStream;JLorg/eclipse/jgit/lib/ObjectId;)Ljava/io/InputStream;
    .registers 11

    .line 274
    invoke-static {}, Lorg/eclipse/jgit/lib/InflaterCache;->get()Ljava/util/zip/Inflater;

    move-result-object v2

    .line 275
    new-instance v6, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;

    move-object v0, v6

    move-object v1, p0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;JLorg/eclipse/jgit/lib/ObjectId;)V

    return-object v6
.end method

.method private static inflate(Ljava/io/InputStream;Ljava/util/zip/Inflater;)Ljava/util/zip/InflaterInputStream;
    .registers 4

    .line 307
    new-instance v0, Ljava/util/zip/InflaterInputStream;

    const/16 v1, 0x2000

    invoke-direct {v0, p0, p1, v1}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    return-object v0
.end method

.method static isStandardFormat([B)Z
    .registers 5

    const/4 v0, 0x0

    .line 268
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v2, v1, 0x8f

    const/16 v3, 0x8

    if-ne v2, v3, :cond_17

    shl-int/2addr v1, v3

    const/4 v2, 0x1

    .line 269
    aget-byte p0, p0, v2

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v1

    rem-int/lit8 p0, p0, 0x1f

    if-nez p0, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method static open(Ljava/io/InputStream;Ljava/io/File;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v8, p2

    move-object/from16 v0, p3

    .line 69
    :try_start_4
    invoke-static/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->buffer(Ljava/io/InputStream;)Ljava/io/BufferedInputStream;

    move-result-object v1

    const/16 v2, 0x14

    .line 70
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->mark(I)V

    const/16 v2, 0x40

    new-array v3, v2, [B

    const/4 v4, 0x2

    const/4 v5, 0x0

    .line 72
    invoke-static {v1, v3, v5, v4}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 74
    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->isStandardFormat([B)Z

    move-result v6

    const-wide/32 v9, 0x7fffffff

    if-eqz v6, :cond_bb

    .line 75
    invoke-virtual {v1}, Ljava/io/InputStream;->reset()V

    .line 76
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inflater()Ljava/util/zip/Inflater;

    move-result-object v4

    .line 77
    invoke-static {v1, v4}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->inflate(Ljava/io/InputStream;Ljava/util/zip/Inflater;)Ljava/util/zip/InflaterInputStream;

    move-result-object v6

    .line 78
    invoke-static {v6, v3, v5, v2}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->readSome(Ljava/io/InputStream;[BII)I

    move-result v2

    const/4 v7, 0x5

    if-lt v2, v7, :cond_af

    .line 83
    new-instance v7, Lorg/eclipse/jgit/util/MutableInteger;

    invoke-direct {v7}, Lorg/eclipse/jgit/util/MutableInteger;-><init>()V

    const/16 v11, 0x20

    .line 84
    invoke-static {v8, v3, v11, v7}, Lorg/eclipse/jgit/lib/Constants;->decodeTypeString(Lorg/eclipse/jgit/lib/AnyObjectId;[BBLorg/eclipse/jgit/util/MutableInteger;)I

    move-result v11

    .line 85
    iget v12, v7, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {v3, v12, v7}, Lorg/eclipse/jgit/util/RawParseUtils;->parseLongBase10([BILorg/eclipse/jgit/util/MutableInteger;)J

    move-result-wide v12

    const-wide/16 v14, 0x0

    cmp-long v14, v12, v14

    if-ltz v14, :cond_a3

    .line 89
    iget v14, v7, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/lit8 v15, v14, 0x1

    iput v15, v7, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    aget-byte v14, v3, v14

    if-nez v14, :cond_97

    if-nez p1, :cond_62

    cmp-long v9, v9, v12

    if-ltz v9, :cond_59

    goto :goto_62

    .line 94
    :cond_59
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;-><init>()V

    .line 95
    invoke-virtual {v0, v8}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 96
    throw v0

    .line 98
    :cond_62
    :goto_62
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->getStreamFileThreshold()I

    move-result v9

    int-to-long v9, v9

    cmp-long v9, v12, v9

    if-ltz v9, :cond_7d

    if-nez p1, :cond_6e

    goto :goto_7d

    .line 107
    :cond_6e
    new-instance v9, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;

    iget-object v7, v0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    move-object v1, v9

    move v2, v11

    move-wide v3, v12

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;-><init>(IJLjava/io/File;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;)V

    return-object v9

    :cond_7d
    :goto_7d
    long-to-int v0, v12

    .line 99
    new-array v9, v0, [B

    .line 100
    iget v10, v7, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    sub-int/2addr v2, v10

    if-lez v2, :cond_8a

    .line 102
    iget v7, v7, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {v3, v7, v9, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_8a
    sub-int/2addr v0, v2

    .line 103
    invoke-static {v6, v9, v2, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 104
    invoke-static {v1, v4, v8, v3}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->checkValidEndOfStream(Ljava/io/InputStream;Ljava/util/zip/Inflater;Lorg/eclipse/jgit/lib/AnyObjectId;[B)V

    .line 105
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;

    invoke-direct {v0, v11, v9}, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;-><init>(I[B)V

    return-object v0

    .line 90
    :cond_97
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 91
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectGarbageAfterSize:Ljava/lang/String;

    .line 90
    invoke-direct {v0, v8, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_a3
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 88
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNegativeSize:Ljava/lang/String;

    .line 87
    invoke-direct {v0, v8, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw v0

    .line 80
    :cond_af
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 81
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNoHeader:Ljava/lang/String;

    .line 80
    invoke-direct {v0, v8, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw v0

    :cond_bb
    const/16 v2, 0x12

    .line 110
    invoke-static {v1, v3, v4, v2}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->readSome(Ljava/io/InputStream;[BII)I

    aget-byte v2, v3, v5

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v6, v2, 0x4

    and-int/lit8 v6, v6, 0x7

    and-int/lit8 v7, v2, 0xf

    int-to-long v11, v7

    const/4 v7, 0x4

    const/4 v13, 0x1

    move v15, v7

    move v14, v13

    :goto_cf
    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_132

    if-eq v6, v13, :cond_e9

    if-eq v6, v4, :cond_e9

    const/4 v2, 0x3

    if-eq v6, v2, :cond_e9

    if-ne v6, v7, :cond_dd

    goto :goto_e9

    .line 130
    :cond_dd
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 131
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidType:Ljava/lang/String;

    .line 130
    invoke-direct {v0, v8, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw v0

    :cond_e9
    :goto_e9
    if-nez p1, :cond_f9

    cmp-long v2, v9, v11

    if-ltz v2, :cond_f0

    goto :goto_f9

    .line 136
    :cond_f0
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;-><init>()V

    .line 137
    invoke-virtual {v0, v8}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 138
    throw v0

    .line 140
    :cond_f9
    :goto_f9
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->getStreamFileThreshold()I

    move-result v2

    int-to-long v9, v2

    cmp-long v2, v11, v9

    if-ltz v2, :cond_114

    if-nez p1, :cond_105

    goto :goto_114

    .line 150
    :cond_105
    new-instance v9, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;

    iget-object v7, v0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    move-object v1, v9

    move v2, v6

    move-wide v3, v11

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;-><init>(IJLjava/io/File;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;)V

    return-object v9

    .line 141
    :cond_114
    :goto_114
    invoke-virtual {v1}, Ljava/io/InputStream;->reset()V

    int-to-long v9, v14

    .line 142
    invoke-static {v1, v9, v10}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V

    .line 143
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inflater()Ljava/util/zip/Inflater;

    move-result-object v0

    .line 144
    invoke-static {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->inflate(Ljava/io/InputStream;Ljava/util/zip/Inflater;)Ljava/util/zip/InflaterInputStream;

    move-result-object v2

    long-to-int v4, v11

    .line 145
    new-array v7, v4, [B

    .line 146
    invoke-static {v2, v7, v5, v4}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 147
    invoke-static {v1, v0, v8, v3}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->checkValidEndOfStream(Ljava/io/InputStream;Ljava/util/zip/Inflater;Lorg/eclipse/jgit/lib/AnyObjectId;[B)V

    .line 148
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;

    invoke-direct {v0, v6, v7}, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;-><init>(I[B)V

    return-object v0

    :cond_132
    add-int/lit8 v2, v14, 0x1

    .line 117
    aget-byte v14, v3, v14
    :try_end_136
    .catch Ljava/util/zip/ZipException; {:try_start_4 .. :try_end_136} :catch_14c

    and-int/lit16 v14, v14, 0xff

    and-int/lit8 v4, v14, 0x7f

    move/from16 v16, v6

    int-to-long v5, v4

    shl-long v4, v5, v15

    add-long/2addr v11, v4

    add-int/lit8 v15, v15, 0x7

    move/from16 v6, v16

    const/4 v4, 0x2

    const/4 v5, 0x0

    move/from16 v17, v14

    move v14, v2

    move/from16 v2, v17

    goto :goto_cf

    :catch_14c
    move-exception v0

    .line 152
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 153
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadStream:Ljava/lang/String;

    .line 152
    invoke-direct {v1, v8, v2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 154
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 155
    throw v1
.end method

.method public static parse([BLorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 61
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_19

    .line 62
    :try_start_6
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v2, v0, p1, v1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->open(Ljava/io/InputStream;Ljava/io/File;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p0
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_13

    .line 63
    :try_start_f
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->close()V

    return-object p0

    :catchall_13
    move-exception p0

    move-object v0, p0

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->close()V

    throw v0
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_19

    :catchall_19
    move-exception p0

    if-eqz v0, :cond_22

    if-eq v0, p0, :cond_21

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_21
    move-object p0, v0

    :cond_22
    throw p0
.end method

.method static readSome(Ljava/io/InputStream;[BII)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    if-gtz p3, :cond_4

    goto :goto_a

    .line 318
    :cond_4
    invoke-virtual {p0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-gez v1, :cond_b

    :goto_a
    return v0

    :cond_b
    add-int/2addr v0, v1

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    goto :goto_1
.end method

###### Class org.eclipse.jgit.internal.storage.file.UnpackedObject.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.UnpackedObject$1)
.class Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;
.super Ljava/util/zip/InflaterInputStream;
.source "UnpackedObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->inflate(Ljava/io/InputStream;JLorg/eclipse/jgit/lib/ObjectId;)Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private remaining:J

.field private final synthetic val$id:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method constructor <init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;JLorg/eclipse/jgit/lib/ObjectId;)V
    .registers 6

    .line 275
    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->val$id:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-direct {p0, p1, p2}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;)V

    .line 276
    iput-wide p3, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->remaining:J

    return-void
.end method


# virtual methods
.method public close()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 296
    :try_start_0
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->remaining:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_15

    .line 297
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->inf:Ljava/util/zip/Inflater;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->val$id:Lorg/eclipse/jgit/lib/ObjectId;

    const/16 v3, 0x40

    new-array v3, v3, [B

    invoke-static {v0, v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->checkValidEndOfStream(Ljava/io/InputStream;Ljava/util/zip/Inflater;Lorg/eclipse/jgit/lib/AnyObjectId;[B)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_1e

    .line 299
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->inf:Ljava/util/zip/Inflater;

    invoke-static {v0}, Lorg/eclipse/jgit/lib/InflaterCache;->release(Ljava/util/zip/Inflater;)V

    .line 300
    invoke-super {p0}, Ljava/util/zip/InflaterInputStream;->close()V

    return-void

    :catchall_1e
    move-exception v0

    .line 299
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->inf:Ljava/util/zip/Inflater;

    invoke-static {v1}, Lorg/eclipse/jgit/lib/InflaterCache;->release(Ljava/util/zip/Inflater;)V

    .line 300
    invoke-super {p0}, Ljava/util/zip/InflaterInputStream;->close()V

    .line 301
    throw v0
.end method

.method public read([BII)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 281
    :try_start_0
    invoke-super {p0, p1, p2, p3}, Ljava/util/zip/InflaterInputStream;->read([BII)I

    move-result p1

    if-lez p1, :cond_c

    .line 283
    iget-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->remaining:J

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->remaining:J
    :try_end_c
    .catch Ljava/util/zip/ZipException; {:try_start_0 .. :try_end_c} :catch_d

    :cond_c
    return p1

    :catch_d
    move-exception p1

    .line 286
    new-instance p2, Lorg/eclipse/jgit/errors/CorruptObjectException;

    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$1;->val$id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 287
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadStream:Ljava/lang/String;

    .line 286
    invoke-direct {p2, p3, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    .line 288
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 289
    throw p2
.end method

###### Class org.eclipse.jgit.internal.storage.file.UnpackedObject.LargeObject (org.eclipse.jgit.internal.storage.file.UnpackedObject$LargeObject)
.class final Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;
.super Lorg/eclipse/jgit/lib/ObjectLoader;
.source "UnpackedObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LargeObject"
.end annotation


# instance fields
.field private final id:Lorg/eclipse/jgit/lib/ObjectId;

.field private final path:Ljava/io/File;

.field private final size:J

.field private final source:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

.field private final type:I


# direct methods
.method constructor <init>(IJLjava/io/File;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;)V
    .registers 7

    .line 339
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;-><init>()V

    .line 341
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->type:I

    .line 342
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->size:J

    .line 343
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->path:Ljava/io/File;

    .line 344
    invoke-virtual {p5}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 345
    iput-object p6, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->source:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    return-void
.end method


# virtual methods
.method public getCachedBytes()[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    .line 365
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    throw v0
.end method

.method public getSize()J
    .registers 3

    .line 355
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->size:J

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 350
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->type:I

    return v0
.end method

.method public isLarge()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public openStream()Lorg/eclipse/jgit/lib/ObjectStream;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 373
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->path:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->buffer(Ljava/io/InputStream;)Ljava/io/BufferedInputStream;

    move-result-object v0
    :try_end_b
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_b} :catch_75

    const/16 v1, 0x40

    const/4 v2, 0x0

    :try_start_e
    new-array v1, v1, [B

    const/16 v3, 0x14

    .line 388
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->mark(I)V

    const/4 v3, 0x2

    .line 389
    invoke-static {v0, v1, v2, v3}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 391
    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->isStandardFormat([B)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_36

    .line 392
    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    .line 393
    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->size:J

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, v3, v4, v1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->inflate(Ljava/io/InputStream;JLorg/eclipse/jgit/lib/ObjectId;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->buffer(Ljava/io/InputStream;)Ljava/io/BufferedInputStream;

    move-result-object v0

    .line 394
    :cond_2f
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v1

    if-gtz v1, :cond_2f

    goto :goto_57

    :cond_36
    const/16 v4, 0x12

    .line 397
    invoke-static {v0, v1, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->readSome(Ljava/io/InputStream;[BII)I

    aget-byte v3, v1, v2

    and-int/lit16 v3, v3, 0xff

    move v4, v5

    :goto_40
    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_64

    .line 403
    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    int-to-long v3, v4

    .line 404
    invoke-static {v0, v3, v4}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V

    .line 405
    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->size:J

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, v3, v4, v1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->inflate(Ljava/io/InputStream;JLorg/eclipse/jgit/lib/ObjectId;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject;->buffer(Ljava/io/InputStream;)Ljava/io/BufferedInputStream;

    move-result-object v0
    :try_end_57
    .catchall {:try_start_e .. :try_end_57} :catchall_6e

    .line 409
    :goto_57
    :try_start_57
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectStream$Filter;

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->type:I

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->size:J

    invoke-direct {v1, v2, v3, v4, v0}, Lorg/eclipse/jgit/lib/ObjectStream$Filter;-><init>(IJLjava/io/InputStream;)V
    :try_end_60
    .catchall {:try_start_57 .. :try_end_60} :catchall_61

    return-object v1

    :catchall_61
    move-exception v1

    move v2, v5

    goto :goto_6f

    :cond_64
    add-int/lit8 v3, v4, 0x1

    .line 401
    :try_start_66
    aget-byte v4, v1, v4
    :try_end_68
    .catchall {:try_start_66 .. :try_end_68} :catchall_6e

    and-int/lit16 v4, v4, 0xff

    move v6, v4

    move v4, v3

    move v3, v6

    goto :goto_40

    :catchall_6e
    move-exception v1

    :goto_6f
    if-nez v2, :cond_74

    .line 412
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 413
    :cond_74
    throw v1

    :catch_75
    move-exception v0

    .line 375
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->path:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_8d

    .line 382
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->source:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObject$LargeObject;->type:I

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v0

    return-object v0

    .line 376
    :cond_8d
    throw v0
.end method
