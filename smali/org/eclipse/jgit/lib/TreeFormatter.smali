###### Class org.eclipse.jgit.lib.TreeFormatter (org.eclipse.jgit.lib.TreeFormatter)
.class public Lorg/eclipse/jgit/lib/TreeFormatter;
.super Ljava/lang/Object;
.source "TreeFormatter.java"


# instance fields
.field private buf:[B

.field private overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

.field private ptr:I


# direct methods
.method public constructor <init>()V
    .registers 2

    const/16 v0, 0x2000

    .line 68
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/TreeFormatter;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-array p1, p1, [B

    iput-object p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    return-void
.end method

.method public static entrySize(Lorg/eclipse/jgit/lib/FileMode;I)I
    .registers 2

    .line 55
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/FileMode;->copyToLength()I

    move-result p0

    add-int/2addr p0, p1

    add-int/lit8 p0, p0, 0x14

    add-int/lit8 p0, p0, 0x2

    return p0
.end method

.method private fmtBuf([BIILorg/eclipse/jgit/lib/FileMode;)Z
    .registers 9

    .line 246
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_38

    array-length v0, v0

    iget v2, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    invoke-static {p4, p3}, Lorg/eclipse/jgit/lib/TreeFormatter;->entrySize(Lorg/eclipse/jgit/lib/FileMode;I)I

    move-result v3

    add-int/2addr v2, v3

    if-ge v0, v2, :cond_10

    goto :goto_38

    .line 249
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    iget v2, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    invoke-virtual {p4, v0, v2}, Lorg/eclipse/jgit/lib/FileMode;->copyTo([BI)V

    .line 250
    iget v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/FileMode;->copyToLength()I

    move-result p4

    add-int/2addr v0, p4

    .line 251
    iget-object p4, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    const/16 v3, 0x20

    aput-byte v3, p4, v0

    .line 253
    invoke-static {p1, p2, p4, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 254
    iget p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    add-int/2addr p1, p3

    .line 255
    iget-object p2, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    add-int/lit8 p3, p1, 0x1

    iput p3, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    aput-byte v1, p2, p1

    const/4 p1, 0x1

    return p1

    :cond_38
    :goto_38
    return v1
.end method

.method private fmtOverflowBuffer([BIILorg/eclipse/jgit/lib/FileMode;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    .line 262
    new-instance v0, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    const v2, 0x7fffffff

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    .line 263
    iget-object v2, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    iget v3, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    invoke-virtual {v0, v2, v1, v3}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->write([BII)V

    const/4 v0, 0x0

    .line 264
    iput-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    .line 267
    :cond_19
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {p4, v0}, Lorg/eclipse/jgit/lib/FileMode;->copyTo(Ljava/io/OutputStream;)V

    .line 268
    iget-object p4, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    const/16 v0, 0x20

    invoke-virtual {p4, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->write(I)V

    .line 269
    iget-object p4, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {p4, p1, p2, p3}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->write([BII)V

    .line 270
    iget-object p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->write(I)V

    return-void
.end method


# virtual methods
.method public append(Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 4

    .line 130
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/TreeFormatter;->append([BLorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method public append(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevBlob;)V
    .registers 4

    .line 116
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p0, p1, v0, p2}, Lorg/eclipse/jgit/lib/TreeFormatter;->append(Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method public append(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 4

    .line 92
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p0, p1, v0, p2}, Lorg/eclipse/jgit/lib/TreeFormatter;->append(Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method public append(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevTree;)V
    .registers 4

    .line 104
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p0, p1, v0, p2}, Lorg/eclipse/jgit/lib/TreeFormatter;->append(Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method public append([BIILorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 13

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 166
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/lib/TreeFormatter;->append([BIILorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;Z)V

    return-void
.end method

.method public append([BIILorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;Z)V
    .registers 7

    if-nez p3, :cond_11

    if-eqz p6, :cond_5

    goto :goto_11

    .line 191
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 192
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->invalidTreeZeroLengthName:Ljava/lang/String;

    .line 191
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 194
    :cond_11
    :goto_11
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/TreeFormatter;->fmtBuf([BIILorg/eclipse/jgit/lib/FileMode;)Z

    move-result p6

    if-eqz p6, :cond_25

    .line 195
    iget-object p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    iget p2, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    invoke-virtual {p5, p1, p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copyRawTo([BI)V

    .line 196
    iget p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    add-int/lit8 p1, p1, 0x14

    iput p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    goto :goto_2d

    .line 200
    :cond_25
    :try_start_25
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/TreeFormatter;->fmtOverflowBuffer([BIILorg/eclipse/jgit/lib/FileMode;)V

    .line 201
    iget-object p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {p5, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copyRawTo(Ljava/io/OutputStream;)V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_2d} :catch_2e

    :goto_2d
    return-void

    :catch_2e
    move-exception p1

    .line 204
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public append([BIILorg/eclipse/jgit/lib/FileMode;[BI)V
    .registers 9

    .line 229
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/TreeFormatter;->fmtBuf([BIILorg/eclipse/jgit/lib/FileMode;)Z

    move-result v0

    const/16 v1, 0x14

    if-eqz v0, :cond_15

    .line 230
    iget-object p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    iget p2, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    invoke-static {p5, p6, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 231
    iget p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    goto :goto_1d

    .line 235
    :cond_15
    :try_start_15
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/TreeFormatter;->fmtOverflowBuffer([BIILorg/eclipse/jgit/lib/FileMode;)V

    .line 236
    iget-object p1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {p1, p5, p6, v1}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->write([BII)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_1d} :catch_1e

    :goto_1d
    return-void

    :catch_1e
    move-exception p1

    .line 239
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public append([BLorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 10

    const/4 v2, 0x0

    .line 145
    array-length v3, p1

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/TreeFormatter;->append([BIILorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method public computeId(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 6

    .line 297
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    const/4 v1, 0x2

    if-eqz v0, :cond_d

    const/4 v2, 0x0

    .line 298
    iget v3, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    invoke-virtual {p1, v1, v0, v2, v3}, Lorg/eclipse/jgit/lib/ObjectInserter;->idFor(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 300
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->length()J

    move-result-wide v2

    .line 302
    :try_start_13
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->openInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p1, v1, v2, v3, v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->idFor(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1d} :catch_1e

    return-object p1

    :catch_1e
    move-exception p1

    .line 305
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public insertTo(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 283
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    const/4 v1, 0x2

    if-eqz v0, :cond_d

    const/4 v2, 0x0

    .line 284
    iget v3, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    invoke-virtual {p1, v1, v0, v2, v3}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 286
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->length()J

    move-result-wide v2

    .line 287
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->openInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p1, v1, v2, v3, v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public toByteArray()[B
    .registers 5

    .line 321
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->buf:[B

    if-eqz v0, :cond_d

    .line 322
    iget v1, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->ptr:I

    new-array v2, v1, [B

    const/4 v3, 0x0

    .line 323
    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2

    .line 328
    :cond_d
    :try_start_d
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TreeFormatter;->overflowBuffer:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->toByteArray()[B

    move-result-object v0
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_13} :catch_14

    return-object v0

    :catch_14
    move-exception v0

    .line 331
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 339
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TreeFormatter;->toByteArray()[B

    move-result-object v0

    .line 341
    new-instance v1, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-direct {v1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>()V

    .line 342
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset([B)V

    .line 344
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Tree={"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 346
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->eof()Z

    move-result v3

    const/16 v4, 0xa

    if-nez v3, :cond_3b

    .line 347
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 349
    :try_start_1e
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-direct {v3}, Lorg/eclipse/jgit/lib/ObjectChecker;-><init>()V

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkTree([B)V
    :try_end_26
    .catch Lorg/eclipse/jgit/errors/CorruptObjectException; {:try_start_1e .. :try_end_26} :catch_27

    goto :goto_3b

    :catch_27
    move-exception v0

    const-string v3, "*** ERROR: "

    .line 351
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 355
    :cond_3b
    :goto_3b
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->eof()Z

    move-result v0

    if-eqz v0, :cond_4b

    const-string v0, "}"

    .line 367
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 356
    :cond_4b
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    .line 357
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v3, 0x20

    .line 358
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 359
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/FileMode;->getObjectType()I

    move-result v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 361
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 363
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryPathString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 365
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->next()Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    goto :goto_3b
.end method
