###### Class org.apache.tools.tar.TarInputStream (org.apache.tools.tar.TarInputStream)
.class public Lorg/apache/tools/tar/TarInputStream;
.super Ljava/io/FilterInputStream;
.source "TarInputStream.java"


# static fields
.field private static final BUFFER_SIZE:I = 0x2000

.field private static final BYTE_MASK:I = 0xff

.field private static final LARGE_BUFFER_SIZE:I = 0x8000

.field private static final SMALL_BUFFER_SIZE:I = 0x100


# instance fields
.field private final SKIP_BUF:[B

.field private final SMALL_BUF:[B

.field protected buffer:Lorg/apache/tools/tar/TarBuffer;

.field protected currEntry:Lorg/apache/tools/tar/TarEntry;

.field protected debug:Z

.field private final encoding:Lorg/apache/tools/zip/ZipEncoding;

.field protected entryOffset:J

.field protected entrySize:J

.field protected hasHitEOF:Z

.field protected oneBuf:[B

.field protected readBuf:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 4

    const/16 v0, 0x2800

    const/16 v1, 0x200

    .line 79
    invoke-direct {p0, p1, v0, v1}, Lorg/apache/tools/tar/TarInputStream;-><init>(Ljava/io/InputStream;II)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;I)V
    .registers 4

    const/16 v0, 0x200

    .line 97
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/tools/tar/TarInputStream;-><init>(Ljava/io/InputStream;II)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;II)V
    .registers 5

    const/4 v0, 0x0

    .line 117
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/apache/tools/tar/TarInputStream;-><init>(Ljava/io/InputStream;IILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;IILjava/lang/String;)V
    .registers 6

    .line 129
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 51
    iput-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->SKIP_BUF:[B

    const/16 v0, 0x100

    new-array v0, v0, [B

    .line 52
    iput-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->SMALL_BUF:[B

    .line 130
    new-instance v0, Lorg/apache/tools/tar/TarBuffer;

    invoke-direct {v0, p1, p2, p3}, Lorg/apache/tools/tar/TarBuffer;-><init>(Ljava/io/InputStream;II)V

    iput-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    const/4 p1, 0x0

    .line 131
    iput-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    const/4 p1, 0x1

    new-array p1, p1, [B

    .line 132
    iput-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->oneBuf:[B

    const/4 p1, 0x0

    .line 133
    iput-boolean p1, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    .line 134
    iput-boolean p1, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    .line 135
    invoke-static {p4}, Lorg/apache/tools/zip/ZipEncodingHelper;->getZipEncoding(Ljava/lang/String;)Lorg/apache/tools/zip/ZipEncoding;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->encoding:Lorg/apache/tools/zip/ZipEncoding;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;ILjava/lang/String;)V
    .registers 5

    const/16 v0, 0x200

    .line 107
    invoke-direct {p0, p1, p2, v0, p3}, Lorg/apache/tools/tar/TarInputStream;-><init>(Ljava/io/InputStream;IILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/lang/String;)V
    .registers 5

    const/16 v0, 0x2800

    const/16 v1, 0x200

    .line 88
    invoke-direct {p0, p1, v0, v1, p2}, Lorg/apache/tools/tar/TarInputStream;-><init>(Ljava/io/InputStream;IILjava/lang/String;)V

    return-void
.end method

.method private applyPaxHeadersToCurrentEntry(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 486
    new-instance v0, Lorg/apache/tools/tar/TarInputStream$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/apache/tools/tar/TarInputStream$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/tar/TarInputStream;)V

    invoke-interface {p1, v0}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-void
.end method

.method private getRecord()[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 394
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    .line 398
    :cond_6
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarBuffer;->readRecord()[B

    move-result-object v0

    const/4 v2, 0x1

    if-nez v0, :cond_1d

    .line 401
    iget-boolean v3, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    if-eqz v3, :cond_1a

    .line 402
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "READ NULL RECORD"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 404
    :cond_1a
    iput-boolean v2, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    goto :goto_32

    .line 405
    :cond_1d
    iget-object v3, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v3, v0}, Lorg/apache/tools/tar/TarBuffer;->isEOFRecord([B)Z

    move-result v3

    if-eqz v3, :cond_32

    .line 406
    iget-boolean v3, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    if-eqz v3, :cond_30

    .line 407
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "READ EOF RECORD"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 409
    :cond_30
    iput-boolean v2, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    .line 412
    :cond_32
    :goto_32
    iget-boolean v2, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    if-eqz v2, :cond_37

    goto :goto_38

    :cond_37
    move-object v1, v0

    :goto_38
    return-object v1
.end method

.method private isDirectory()Z
    .registers 2

    .line 680
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private paxHeaders()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 416
    invoke-virtual {p0, p0}, Lorg/apache/tools/tar/TarInputStream;->parsePaxHeaders(Ljava/io/InputStream;)Ljava/util/Map;

    move-result-object v0

    .line 417
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarInputStream;->getNextEntry()Lorg/apache/tools/tar/TarEntry;

    .line 418
    invoke-direct {p0, v0}, Lorg/apache/tools/tar/TarInputStream;->applyPaxHeadersToCurrentEntry(Ljava/util/Map;)V

    return-void
.end method

.method private readGNUSparse()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 535
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->isExtended()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 538
    :cond_8
    invoke-direct {p0}, Lorg/apache/tools/tar/TarInputStream;->getRecord()[B

    move-result-object v0

    .line 539
    iget-boolean v1, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    if-eqz v1, :cond_14

    const/4 v0, 0x0

    .line 540
    iput-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    goto :goto_1f

    .line 543
    :cond_14
    new-instance v1, Lorg/apache/tools/tar/TarArchiveSparseEntry;

    invoke-direct {v1, v0}, Lorg/apache/tools/tar/TarArchiveSparseEntry;-><init>([B)V

    .line 547
    invoke-virtual {v1}, Lorg/apache/tools/tar/TarArchiveSparseEntry;->isExtended()Z

    move-result v0

    if-nez v0, :cond_8

    :cond_1f
    :goto_1f
    return-void
.end method


# virtual methods
.method public available()I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    invoke-direct {p0}, Lorg/apache/tools/tar/TarInputStream;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 183
    :cond_8
    iget-wide v0, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    iget-wide v2, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    sub-long v4, v0, v2

    const-wide/32 v6, 0x7fffffff

    cmp-long v4, v4, v6

    if-lez v4, :cond_19

    const v0, 0x7fffffff

    return v0

    :cond_19
    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public canReadEntryData(Lorg/apache/tools/tar/TarEntry;)Z
    .registers 2

    .line 676
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->isGNUSparse()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarBuffer;->close()V

    return-void
.end method

.method public copyEntryContents(Ljava/io/OutputStream;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x8000

    new-array v1, v0, [B

    :goto_5
    const/4 v2, 0x0

    .line 657
    invoke-virtual {p0, v1, v2, v0}, Lorg/apache/tools/tar/TarInputStream;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_e

    return-void

    .line 663
    :cond_e
    invoke-virtual {p1, v1, v2, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_5
.end method

.method protected getLongNameData()[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 356
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 358
    :goto_5
    iget-object v1, p0, Lorg/apache/tools/tar/TarInputStream;->SMALL_BUF:[B

    invoke-virtual {p0, v1}, Lorg/apache/tools/tar/TarInputStream;->read([B)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_14

    .line 359
    iget-object v3, p0, Lorg/apache/tools/tar/TarInputStream;->SMALL_BUF:[B

    invoke-virtual {v0, v3, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_5

    .line 361
    :cond_14
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarInputStream;->getNextEntry()Lorg/apache/tools/tar/TarEntry;

    .line 362
    iget-object v1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    if-nez v1, :cond_1d

    const/4 v0, 0x0

    return-object v0

    .line 367
    :cond_1d
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 369
    array-length v1, v0

    :goto_22
    if-lez v1, :cond_2d

    add-int/lit8 v3, v1, -0x1

    .line 370
    aget-byte v3, v0, v3

    if-nez v3, :cond_2d

    add-int/lit8 v1, v1, -0x1

    goto :goto_22

    .line 373
    :cond_2d
    array-length v3, v0

    if-eq v1, v3, :cond_36

    .line 374
    new-array v3, v1, [B

    .line 375
    invoke-static {v0, v2, v3, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v0, v3

    :cond_36
    return-object v0
.end method

.method public getNextEntry()Lorg/apache/tools/tar/TarEntry;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    .line 265
    :cond_6
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_6f

    .line 266
    iget-wide v4, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    iget-wide v6, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    sub-long/2addr v4, v6

    .line 268
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    if-eqz v0, :cond_57

    .line 269
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "TarInputStream: SKIP currENTRY \'"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    .line 270
    invoke-virtual {v7}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\' SZ "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v7, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " OFF "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v7, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "  skipping "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " bytes"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 269
    invoke-virtual {v0, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_57
    :goto_57
    cmp-long v0, v4, v2

    if-lez v0, :cond_6d

    .line 277
    invoke-virtual {p0, v4, v5}, Lorg/apache/tools/tar/TarInputStream;->skip(J)J

    move-result-wide v6

    cmp-long v0, v6, v2

    if-lez v0, :cond_65

    sub-long/2addr v4, v6

    goto :goto_57

    .line 279
    :cond_65
    new-instance v0, Ljava/io/IOException;

    const-string v1, "failed to skip current tar entry"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 285
    :cond_6d
    iput-object v1, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    .line 288
    :cond_6f
    invoke-direct {p0}, Lorg/apache/tools/tar/TarInputStream;->getRecord()[B

    move-result-object v0

    .line 290
    iget-boolean v4, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    if-eqz v4, :cond_7a

    .line 291
    iput-object v1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    return-object v1

    .line 296
    :cond_7a
    :try_start_7a
    new-instance v4, Lorg/apache/tools/tar/TarEntry;

    iget-object v5, p0, Lorg/apache/tools/tar/TarInputStream;->encoding:Lorg/apache/tools/zip/ZipEncoding;

    invoke-direct {v4, v0, v5}, Lorg/apache/tools/tar/TarEntry;-><init>([BLorg/apache/tools/zip/ZipEncoding;)V

    iput-object v4, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;
    :try_end_83
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7a .. :try_end_83} :catch_110

    .line 300
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    if-eqz v0, :cond_b1

    .line 301
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "TarInputStream: SET CURRENTRY \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    .line 302
    invoke-virtual {v5}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\' size = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    .line 304
    invoke-virtual {v5}, Lorg/apache/tools/tar/TarEntry;->getSize()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 301
    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 307
    :cond_b1
    iput-wide v2, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    .line 308
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->getSize()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    .line 310
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->isGNULongLinkEntry()Z

    move-result v0

    if-eqz v0, :cond_d5

    .line 311
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarInputStream;->getLongNameData()[B

    move-result-object v0

    if-nez v0, :cond_ca

    return-object v1

    .line 318
    :cond_ca
    iget-object v2, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    iget-object v3, p0, Lorg/apache/tools/tar/TarInputStream;->encoding:Lorg/apache/tools/zip/ZipEncoding;

    invoke-interface {v3, v0}, Lorg/apache/tools/zip/ZipEncoding;->decode([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/apache/tools/tar/TarEntry;->setLinkName(Ljava/lang/String;)V

    .line 321
    :cond_d5
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->isGNULongNameEntry()Z

    move-result v0

    if-eqz v0, :cond_ef

    .line 322
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarInputStream;->getLongNameData()[B

    move-result-object v0

    if-nez v0, :cond_e4

    return-object v1

    .line 329
    :cond_e4
    iget-object v1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    iget-object v2, p0, Lorg/apache/tools/tar/TarInputStream;->encoding:Lorg/apache/tools/zip/ZipEncoding;

    invoke-interface {v2, v0}, Lorg/apache/tools/zip/ZipEncoding;->decode([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/apache/tools/tar/TarEntry;->setName(Ljava/lang/String;)V

    .line 332
    :cond_ef
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->isPaxHeader()Z

    move-result v0

    if-eqz v0, :cond_fa

    .line 333
    invoke-direct {p0}, Lorg/apache/tools/tar/TarInputStream;->paxHeaders()V

    .line 336
    :cond_fa
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->isGNUSparse()Z

    move-result v0

    if-eqz v0, :cond_105

    .line 337
    invoke-direct {p0}, Lorg/apache/tools/tar/TarInputStream;->readGNUSparse()V

    .line 344
    :cond_105
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->getSize()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    .line 345
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    return-object v0

    :catch_110
    move-exception v0

    .line 298
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Error detected parsing the header"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getRecordSize()I
    .registers 2

    .line 163
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarBuffer;->getRecordSize()I

    move-result v0

    return v0
.end method

.method synthetic lambda$applyPaxHeadersToCurrentEntry$0$org-apache-tools-tar-TarInputStream(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 487
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_e0

    goto/16 :goto_80

    :sswitch_d
    const-string v0, "linkpath"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    goto/16 :goto_80

    :cond_17
    const/16 v1, 0x9

    goto/16 :goto_80

    :sswitch_1b
    const-string v0, "uname"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_25

    goto/16 :goto_80

    :cond_25
    const/16 v1, 0x8

    goto/16 :goto_80

    :sswitch_29
    const-string v0, "mtime"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32

    goto :goto_80

    :cond_32
    const/4 v1, 0x7

    goto :goto_80

    :sswitch_34
    const-string v0, "gname"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3d

    goto :goto_80

    :cond_3d
    const/4 v1, 0x6

    goto :goto_80

    :sswitch_3f
    const-string v0, "size"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_48

    goto :goto_80

    :cond_48
    const/4 v1, 0x5

    goto :goto_80

    :sswitch_4a
    const-string v0, "path"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_53

    goto :goto_80

    :cond_53
    const/4 v1, 0x4

    goto :goto_80

    :sswitch_55
    const-string v0, "uid"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5e

    goto :goto_80

    :cond_5e
    const/4 v1, 0x3

    goto :goto_80

    :sswitch_60
    const-string v0, "gid"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_69

    goto :goto_80

    :cond_69
    const/4 v1, 0x2

    goto :goto_80

    :sswitch_6b
    const-string v0, "SCHILY.devminor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_74

    goto :goto_80

    :cond_74
    const/4 v1, 0x1

    goto :goto_80

    :sswitch_76
    const-string v0, "SCHILY.devmajor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7f

    goto :goto_80

    :cond_7f
    const/4 v1, 0x0

    :goto_80
    packed-switch v1, :pswitch_data_10a

    goto :goto_de

    .line 492
    :pswitch_84
    iget-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {p1, p2}, Lorg/apache/tools/tar/TarEntry;->setLinkName(Ljava/lang/String;)V

    goto :goto_de

    .line 504
    :pswitch_8a
    iget-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {p1, p2}, Lorg/apache/tools/tar/TarEntry;->setUserName(Ljava/lang/String;)V

    goto :goto_de

    .line 510
    :pswitch_90
    iget-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-static {p2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    double-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Lorg/apache/tools/tar/TarEntry;->setModTime(J)V

    goto :goto_de

    .line 498
    :pswitch_a1
    iget-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {p1, p2}, Lorg/apache/tools/tar/TarEntry;->setGroupName(Ljava/lang/String;)V

    goto :goto_de

    .line 507
    :pswitch_a7
    iget-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/apache/tools/tar/TarEntry;->setSize(J)V

    goto :goto_de

    .line 489
    :pswitch_b1
    iget-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {p1, p2}, Lorg/apache/tools/tar/TarEntry;->setName(Ljava/lang/String;)V

    goto :goto_de

    .line 501
    :pswitch_b7
    iget-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/apache/tools/tar/TarEntry;->setUserId(J)V

    goto :goto_de

    .line 495
    :pswitch_c1
    iget-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/apache/tools/tar/TarEntry;->setGroupId(J)V

    goto :goto_de

    .line 513
    :pswitch_cb
    iget-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/tar/TarEntry;->setDevMinor(I)V

    goto :goto_de

    .line 516
    :pswitch_d5
    iget-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/tar/TarEntry;->setDevMajor(I)V

    :goto_de
    return-void

    nop

    :sswitch_data_e0
    .sparse-switch
        -0x7240fdec -> :sswitch_76
        -0x723d4bf0 -> :sswitch_6b
        0x18fc2 -> :sswitch_60
        0x1c450 -> :sswitch_55
        0x346425 -> :sswitch_4a
        0x35e001 -> :sswitch_3f
        0x5deef72 -> :sswitch_34
        0x63654ba -> :sswitch_29
        0x6a43880 -> :sswitch_1b
        0x473a871f -> :sswitch_d
    .end sparse-switch

    :pswitch_data_10a
    .packed-switch 0x0
        :pswitch_d5
        :pswitch_cb
        :pswitch_c1
        :pswitch_b7
        :pswitch_b1
        :pswitch_a7
        :pswitch_a1
        :pswitch_90
        :pswitch_8a
        :pswitch_84
    .end packed-switch
.end method

.method public mark(I)V
    .registers 2

    return-void
.end method

.method public markSupported()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method parsePaxHeaders(Ljava/io/InputStream;)Ljava/util/Map;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 422
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :cond_5
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    .line 428
    :goto_8
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_84

    add-int/lit8 v2, v2, 0x1

    const/16 v6, 0x20

    if-ne v4, v6, :cond_7e

    .line 432
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 433
    :goto_1a
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v6

    if-eq v6, v5, :cond_7c

    add-int/lit8 v2, v2, 0x1

    const/16 v7, 0x3d

    if-ne v6, v7, :cond_77

    const-string v7, "UTF-8"

    .line 436
    invoke-virtual {v4, v7}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sub-int/2addr v3, v2

    .line 439
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move v7, v1

    :goto_33
    if-ge v7, v3, :cond_42

    .line 441
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v6

    if-eq v6, v5, :cond_42

    int-to-byte v8, v6

    .line 442
    invoke-virtual {v2, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_33

    .line 445
    :cond_42
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V

    if-ne v7, v3, :cond_58

    .line 453
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 455
    new-instance v7, Ljava/lang/String;

    add-int/lit8 v3, v3, -0x1

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v2, v1, v3, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 457
    invoke-interface {v0, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7c

    .line 447
    :cond_58
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to read Paxheader. Expected "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes, read "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_77
    int-to-byte v6, v6

    .line 460
    invoke-virtual {v4, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1a

    :cond_7c
    :goto_7c
    move v4, v6

    goto :goto_84

    :cond_7e
    mul-int/lit8 v3, v3, 0xa

    add-int/lit8 v4, v4, -0x30

    add-int/2addr v3, v4

    goto :goto_8

    :cond_84
    :goto_84
    if-ne v4, v5, :cond_5

    return-object v0
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 561
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->oneBuf:[B

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lorg/apache/tools/tar/TarInputStream;->read([BII)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_c

    goto :goto_12

    .line 562
    :cond_c
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->oneBuf:[B

    aget-byte v0, v0, v2

    and-int/lit16 v1, v0, 0xff

    :goto_12
    return v1
.end method

.method public read([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 582
    iget-wide v0, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    iget-wide v2, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_85

    invoke-direct {p0}, Lorg/apache/tools/tar/TarInputStream;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_85

    :cond_10
    int-to-long v0, p3

    .line 586
    iget-wide v2, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    add-long/2addr v0, v2

    iget-wide v4, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    cmp-long v0, v0, v4

    if-lez v0, :cond_1c

    sub-long/2addr v4, v2

    long-to-int p3, v4

    .line 590
    :cond_1c
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_41

    .line 591
    array-length v2, v0

    if-le p3, v2, :cond_26

    array-length v2, v0

    goto :goto_27

    :cond_26
    move v2, p3

    .line 594
    :goto_27
    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 596
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    array-length v3, v0

    if-lt v2, v3, :cond_33

    const/4 v0, 0x0

    .line 597
    iput-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    goto :goto_3c

    .line 599
    :cond_33
    array-length v3, v0

    sub-int/2addr v3, v2

    .line 600
    new-array v4, v3, [B

    .line 602
    invoke-static {v0, v2, v4, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 604
    iput-object v4, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    :goto_3c
    add-int/lit8 v0, v2, 0x0

    sub-int/2addr p3, v2

    add-int/2addr p2, v2

    goto :goto_42

    :cond_41
    move v0, v1

    :goto_42
    if-lez p3, :cond_7e

    .line 613
    iget-object v2, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v2}, Lorg/apache/tools/tar/TarBuffer;->readRecord()[B

    move-result-object v2

    if-eqz v2, :cond_63

    .line 622
    array-length v3, v2

    if-le v3, p3, :cond_5c

    .line 625
    invoke-static {v2, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr v3, p3

    .line 627
    new-array v4, v3, [B

    iput-object v4, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    .line 629
    invoke-static {v2, p3, v4, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v3, p3

    goto :goto_5f

    .line 633
    :cond_5c
    invoke-static {v2, v1, p1, p2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_5f
    add-int/2addr v0, v3

    sub-int/2addr p3, v3

    add-int/2addr p2, v3

    goto :goto_42

    .line 617
    :cond_63
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "unexpected EOF with "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " bytes unread"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 641
    :cond_7e
    iget-wide p1, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    int-to-long v1, v0

    add-long/2addr p1, v1

    iput-wide p1, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    return v0

    :cond_85
    :goto_85
    const/4 p1, -0x1

    return p1
.end method

.method public reset()V
    .registers 1

    return-void
.end method

.method public setDebug(Z)V
    .registers 3

    .line 144
    iput-boolean p1, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    .line 145
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0, p1}, Lorg/apache/tools/tar/TarBuffer;->setDebug(Z)V

    return-void
.end method

.method public skip(J)J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_2d

    .line 201
    invoke-direct {p0}, Lorg/apache/tools/tar/TarInputStream;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_2d

    :cond_d
    move-wide v2, p1

    :goto_e
    cmp-long v4, v2, v0

    if-lez v4, :cond_2b

    .line 210
    iget-object v4, p0, Lorg/apache/tools/tar/TarInputStream;->SKIP_BUF:[B

    array-length v5, v4

    int-to-long v5, v5

    cmp-long v5, v2, v5

    if-lez v5, :cond_1d

    .line 211
    array-length v5, v4

    int-to-long v5, v5

    goto :goto_1e

    :cond_1d
    move-wide v5, v2

    :goto_1e
    long-to-int v5, v5

    const/4 v6, 0x0

    .line 212
    invoke-virtual {p0, v4, v6, v5}, Lorg/apache/tools/tar/TarInputStream;->read([BII)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_28

    goto :goto_2b

    :cond_28
    int-to-long v4, v4

    sub-long/2addr v2, v4

    goto :goto_e

    :cond_2b
    :goto_2b
    sub-long/2addr p1, v2

    return-wide p1

    :cond_2d
    :goto_2d
    return-wide v0
.end method

###### Class org.apache.tools.tar.TarInputStream$$ExternalSyntheticLambda0 (org.apache.tools.tar.TarInputStream$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/tar/TarInputStream$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/tar/TarInputStream;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/tar/TarInputStream;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/tar/TarInputStream$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/tar/TarInputStream;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/tar/TarInputStream;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/tar/TarInputStream;->lambda$applyPaxHeadersToCurrentEntry$0$org-apache-tools-tar-TarInputStream(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
