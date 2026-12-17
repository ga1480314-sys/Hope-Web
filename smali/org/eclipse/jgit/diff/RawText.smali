###### Class org.eclipse.jgit.diff.RawText (org.eclipse.jgit.diff.RawText)
.class public Lorg/eclipse/jgit/diff/RawText;
.super Lorg/eclipse/jgit/diff/Sequence;
.source "RawText.java"


# static fields
.field public static final EMPTY_TEXT:Lorg/eclipse/jgit/diff/RawText;

.field static final FIRST_FEW_BYTES:I = 0x1f40


# instance fields
.field protected final content:[B

.field protected final lines:Lorg/eclipse/jgit/util/IntList;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 42
    new-instance v0, Lorg/eclipse/jgit/diff/RawText;

    const/4 v1, 0x0

    new-array v1, v1, [B

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    sput-object v0, Lorg/eclipse/jgit/diff/RawText;->EMPTY_TEXT:Lorg/eclipse/jgit/diff/RawText;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    invoke-static {p1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    return-void
.end method

.method public constructor <init>([B)V
    .registers 4

    const/4 v0, 0x0

    .line 63
    array-length v1, p1

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->lineMap([BII)Lorg/eclipse/jgit/util/IntList;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/diff/RawText;-><init>([BLorg/eclipse/jgit/util/IntList;)V

    return-void
.end method

.method public constructor <init>([BLorg/eclipse/jgit/util/IntList;)V
    .registers 3

    .line 79
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/Sequence;-><init>()V

    .line 80
    iput-object p1, p0, Lorg/eclipse/jgit/diff/RawText;->content:[B

    .line 81
    iput-object p2, p0, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    return-void
.end method

.method private getEnd(I)I
    .registers 3

    .line 235
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/lit8 p1, p1, 0x2

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p1

    return p1
.end method

.method private getStart(I)I
    .registers 3

    .line 231
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p1

    return p1
.end method

.method public static isBinary(Ljava/io/InputStream;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1f40

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_5
    if-lt v2, v0, :cond_8

    goto :goto_11

    :cond_8
    rsub-int v3, v2, 0x1f40

    .line 269
    invoke-virtual {p0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_16

    .line 274
    :goto_11
    invoke-static {v1, v2}, Lorg/eclipse/jgit/diff/RawText;->isBinary([BI)Z

    move-result p0

    return p0

    :cond_16
    add-int/2addr v2, v3

    goto :goto_5
.end method

.method public static isBinary([B)Z
    .registers 2

    .line 247
    array-length v0, p0

    invoke-static {p0, v0}, Lorg/eclipse/jgit/diff/RawText;->isBinary([BI)Z

    move-result p0

    return p0
.end method

.method public static isBinary([BI)Z
    .registers 5

    const/16 v0, 0x1f40

    if-le p1, v0, :cond_5

    move p1, v0

    :cond_5
    const/4 v0, 0x0

    move v1, v0

    :goto_7
    if-lt v1, p1, :cond_a

    return v0

    .line 294
    :cond_a
    aget-byte v2, p0, v1

    if-nez v2, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_7
.end method

.method public static isCrLfText(Ljava/io/InputStream;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1f40

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_5
    if-lt v2, v0, :cond_8

    goto :goto_11

    :cond_8
    rsub-int v3, v2, 0x1f40

    .line 335
    invoke-virtual {p0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_16

    .line 341
    :goto_11
    invoke-static {v1, v2}, Lorg/eclipse/jgit/diff/RawText;->isCrLfText([BI)Z

    move-result p0

    return p0

    :cond_16
    add-int/2addr v2, v3

    goto :goto_5
.end method

.method public static isCrLfText([B)Z
    .registers 2

    .line 311
    array-length v0, p0

    invoke-static {p0, v0}, Lorg/eclipse/jgit/diff/RawText;->isCrLfText([BI)Z

    move-result p0

    return p0
.end method

.method public static isCrLfText([BI)Z
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_3
    const/4 v3, 0x1

    add-int/lit8 v4, p1, -0x1

    if-lt v1, v4, :cond_9

    return v2

    .line 359
    :cond_9
    aget-byte v4, p0, v1

    if-nez v4, :cond_e

    return v0

    :cond_e
    const/16 v5, 0xd

    if-ne v4, v5, :cond_1b

    add-int/lit8 v4, v1, 0x1

    .line 361
    aget-byte v4, p0, v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_1b

    move v2, v3

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_3
.end method

.method public static load(Lorg/eclipse/jgit/lib/ObjectLoader;I)Lorg/eclipse/jgit/diff/RawText;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/BinaryBlobException;
        }
    .end annotation

    .line 406
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getSize()J

    move-result-wide v0

    int-to-long v2, p1

    cmp-long p1, v0, v2

    if-gtz p1, :cond_86

    const-wide/16 v2, 0x1f40

    cmp-long p1, v0, v2

    const/16 v2, 0x1f40

    if-gtz p1, :cond_27

    .line 413
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object p0

    .line 414
    invoke-static {p0}, Lorg/eclipse/jgit/diff/RawText;->isBinary([B)Z

    move-result p1

    if-nez p1, :cond_21

    .line 417
    new-instance p1, Lorg/eclipse/jgit/diff/RawText;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    return-object p1

    .line 415
    :cond_21
    new-instance p0, Lorg/eclipse/jgit/errors/BinaryBlobException;

    invoke-direct {p0}, Lorg/eclipse/jgit/errors/BinaryBlobException;-><init>()V

    throw p0

    :cond_27
    new-array p1, v2, [B

    const/4 v3, 0x0

    .line 421
    :try_start_2a
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object p0
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_7c

    const/4 v4, 0x0

    move v5, v2

    move v6, v4

    :goto_31
    if-gtz v5, :cond_55

    long-to-int v5, v0

    .line 442
    :try_start_34
    new-array v7, v5, [B
    :try_end_36
    .catch Ljava/lang/OutOfMemoryError; {:try_start_34 .. :try_end_36} :catch_4e
    .catchall {:try_start_34 .. :try_end_36} :catchall_74

    .line 447
    :try_start_36
    invoke-static {p1, v4, v7, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    int-to-long v8, v6

    sub-long/2addr v0, v8

    long-to-int p1, v0

    .line 448
    invoke-static {p0, v7, v6, p1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 449
    new-instance p1, Lorg/eclipse/jgit/diff/RawText;

    invoke-static {v7, v4, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->lineMapOrBinary([BII)Lorg/eclipse/jgit/util/IntList;

    move-result-object v0

    invoke-direct {p1, v7, v0}, Lorg/eclipse/jgit/diff/RawText;-><init>([BLorg/eclipse/jgit/util/IntList;)V
    :try_end_48
    .catchall {:try_start_36 .. :try_end_48} :catchall_74

    if-eqz p0, :cond_4d

    .line 450
    :try_start_4a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_7c

    :cond_4d
    return-object p1

    :catch_4e
    move-exception p1

    .line 444
    :try_start_4f
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;-><init>(Ljava/lang/OutOfMemoryError;)V

    throw v0

    .line 425
    :cond_55
    invoke-virtual {p0, p1, v6, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    if-ltz v7, :cond_6e

    sub-int/2addr v5, v7

    :goto_5c
    if-gtz v7, :cond_5f

    goto :goto_31

    .line 432
    :cond_5f
    aget-byte v8, p1, v6

    if-eqz v8, :cond_68

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v7, v7, -0x1

    goto :goto_5c

    .line 433
    :cond_68
    new-instance p1, Lorg/eclipse/jgit/errors/BinaryBlobException;

    invoke-direct {p1}, Lorg/eclipse/jgit/errors/BinaryBlobException;-><init>()V

    throw p1

    .line 427
    :cond_6e
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
    :try_end_74
    .catchall {:try_start_4f .. :try_end_74} :catchall_74

    :catchall_74
    move-exception p1

    move-object v3, p1

    if-eqz p0, :cond_7b

    .line 450
    :try_start_78
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_7b
    throw v3
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_7c

    :catchall_7c
    move-exception p0

    if-eqz v3, :cond_85

    if-eq v3, p0, :cond_84

    invoke-virtual {v3, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_84
    move-object p0, v3

    :cond_85
    throw p0

    .line 409
    :cond_86
    new-instance p0, Lorg/eclipse/jgit/errors/BinaryBlobException;

    invoke-direct {p0}, Lorg/eclipse/jgit/errors/BinaryBlobException;-><init>()V

    throw p0
.end method


# virtual methods
.method protected decode(II)Ljava/lang/String;
    .registers 4

    .line 227
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getLineDelimiter()Ljava/lang/String;
    .registers 6

    .line 375
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    :cond_8
    const/4 v0, 0x0

    .line 378
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/diff/RawText;->getEnd(I)I

    move-result v0

    .line 379
    iget-object v2, p0, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v3, v0, -0x1

    aget-byte v3, v2, v3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_18

    return-object v1

    .line 382
    :cond_18
    array-length v1, v2

    const/4 v3, 0x1

    if-le v1, v3, :cond_29

    if-le v0, v3, :cond_29

    add-int/lit8 v0, v0, -0x2

    aget-byte v0, v2, v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_29

    const-string v0, "\r\n"

    return-object v0

    :cond_29
    const-string v0, "\n"

    return-object v0
.end method

.method public getRawContent()[B
    .registers 2

    .line 103
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RawText;->content:[B

    return-object v0
.end method

.method public getRawString(I)Ljava/nio/ByteBuffer;
    .registers 5

    .line 181
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RawText;->getStart(I)I

    move-result v0

    .line 182
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RawText;->getEnd(I)I

    move-result p1

    if-lez p1, :cond_16

    .line 183
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v2, p1, -0x1

    aget-byte v1, v1, v2

    const/16 v2, 0xa

    if-ne v1, v2, :cond_16

    add-int/lit8 p1, p1, -0x1

    .line 186
    :cond_16
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RawText;->content:[B

    sub-int/2addr p1, v0

    invoke-static {v1, v0, p1}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public getString(I)Ljava/lang/String;
    .registers 4

    add-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    .line 165
    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/diff/RawText;->getString(IIZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getString(IIZ)Ljava/lang/String;
    .registers 5

    if-ne p1, p2, :cond_5

    const-string p1, ""

    return-object p1

    .line 206
    :cond_5
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/RawText;->getStart(I)I

    move-result p1

    add-int/lit8 p2, p2, -0x1

    .line 207
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/RawText;->getEnd(I)I

    move-result p2

    if-eqz p3, :cond_1d

    .line 208
    iget-object p3, p0, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v0, p2, -0x1

    aget-byte p3, p3, v0

    const/16 v0, 0xa

    if-ne p3, v0, :cond_1d

    add-int/lit8 p2, p2, -0x1

    .line 210
    :cond_1d
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/RawText;->decode(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public isMissingNewlineAtEnd()Z
    .registers 4

    .line 150
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/IntList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v0

    if-nez v0, :cond_f

    return v2

    .line 153
    :cond_f
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RawText;->content:[B

    sub-int/2addr v0, v2

    aget-byte v0, v1, v0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_19

    return v2

    :cond_19
    const/4 v0, 0x0

    return v0
.end method

.method public size()I
    .registers 2

    .line 114
    iget-object v0, p0, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/IntList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    return v0
.end method

.method public writeLine(Ljava/io/OutputStream;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/RawText;->getStart(I)I

    move-result v0

    .line 138
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/RawText;->getEnd(I)I

    move-result p2

    .line 139
    iget-object v1, p0, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v2, p2, -0x1

    aget-byte v2, v1, v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_14

    add-int/lit8 p2, p2, -0x1

    :cond_14
    sub-int/2addr p2, v0

    .line 141
    invoke-virtual {p1, v1, v0, p2}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method
