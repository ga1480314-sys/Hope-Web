###### Class org.eclipse.jgit.internal.storage.reftable.ReftableOutputStream (org.eclipse.jgit.internal.storage.reftable.ReftableOutputStream)
.class Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;
.super Ljava/io/OutputStream;
.source "ReftableOutputStream.java"


# instance fields
.field private final alignBlocks:Z

.field private blockBuf:[B

.field private blockSize:I

.field private blockStart:I

.field private blockType:I

.field private compressor:Ljava/util/zip/DeflaterOutputStream;

.field private cur:I

.field private deflater:Ljava/util/zip/Deflater;

.field private final out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

.field private paddingUsed:J

.field private final tmp:[B


# direct methods
.method constructor <init>(Ljava/io/OutputStream;IZ)V
    .registers 5

    .line 51
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/16 v0, 0xa

    new-array v0, v0, [B

    .line 37
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->tmp:[B

    .line 52
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockSize:I

    .line 53
    new-array p2, p2, [B

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    .line 54
    iput-boolean p3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->alignBlocks:Z

    .line 55
    new-instance p2, Lorg/eclipse/jgit/util/io/CountingOutputStream;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/util/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    return-void
.end method

.method static computeVarintSize(J)I
    .registers 5

    const/4 v0, 0x1

    :goto_1
    const/4 v1, 0x7

    ushr-long/2addr p0, v1

    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-nez v1, :cond_a

    return v0

    :cond_a
    const-wide/16 v1, 0x1

    sub-long/2addr p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private ensureBytesAvailableInBlockBuf(I)V
    .registers 6

    .line 139
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    add-int v1, v0, p1

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    array-length v3, v2

    if-le v1, v3, :cond_19

    add-int/2addr v0, p1

    .line 140
    array-length p1, v2

    mul-int/lit8 p1, p1, 0x2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 141
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    :cond_19
    return-void
.end method


# virtual methods
.method beginBlock(B)V
    .registers 2

    .line 153
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockType:I

    .line 154
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockStart:I

    add-int/lit8 p1, p1, 0x4

    .line 155
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    return-void
.end method

.method bytesAvailableInBlock()I
    .registers 3

    .line 82
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockSize:I

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    sub-int/2addr v0, v1

    return v0
.end method

.method bytesWrittenInBlock()I
    .registers 2

    .line 78
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    return v0
.end method

.method estimatePadBetweenBlocks(I)I
    .registers 8

    .line 199
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->alignBlocks:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    .line 200
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v2

    int-to-long v4, p1

    add-long/2addr v2, v4

    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockSize:I

    int-to-long v4, p1

    rem-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_18

    long-to-int v0, v2

    sub-int v1, p1, v0

    :cond_18
    return v1
.end method

.method finishFile()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->write([BII)V

    .line 210
    iput v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    .line 212
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->deflater:Ljava/util/zip/Deflater;

    if-eqz v0, :cond_13

    .line 213
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    :cond_13
    return-void
.end method

.method flushBlock()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockSize:I

    if-le v0, v1, :cond_19

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockType:I

    const/16 v2, 0x69

    if-ne v1, v2, :cond_d

    goto :goto_19

    .line 160
    :cond_d
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->overflowedReftableBlock:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 162
    :cond_19
    :goto_19
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockStart:I

    iget v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockType:I

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v0, v3

    invoke-static {v1, v2, v0}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 164
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockType:I

    const/16 v1, 0x67

    const/4 v2, 0x0

    if-ne v0, v1, :cond_60

    .line 166
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->write([BII)V

    .line 167
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->deflater:Ljava/util/zip/Deflater;

    if-eqz v0, :cond_3c

    .line 168
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->reset()V

    goto :goto_50

    .line 170
    :cond_3c
    new-instance v0, Ljava/util/zip/Deflater;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->deflater:Ljava/util/zip/Deflater;

    .line 171
    new-instance v0, Ljava/util/zip/DeflaterOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->deflater:Ljava/util/zip/Deflater;

    invoke-direct {v0, v1, v4}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->compressor:Ljava/util/zip/DeflaterOutputStream;

    .line 173
    :goto_50
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->compressor:Ljava/util/zip/DeflaterOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    iget v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    sub-int/2addr v4, v3

    invoke-virtual {v0, v1, v3, v4}, Ljava/util/zip/DeflaterOutputStream;->write([BII)V

    .line 174
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->compressor:Ljava/util/zip/DeflaterOutputStream;

    invoke-virtual {v0}, Ljava/util/zip/DeflaterOutputStream;->finish()V

    goto :goto_69

    .line 177
    :cond_60
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    iget v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->write([BII)V

    .line 180
    :goto_69
    iput v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    .line 181
    iput v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockType:I

    .line 182
    iput v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockStart:I

    return-void
.end method

.method flushFileHeader()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    const/16 v1, 0x18

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1e

    .line 147
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->write([BII)V

    .line 148
    iput v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    :cond_1e
    return-void
.end method

.method padBetweenBlocksToNextBlock()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->alignBlocks:Z

    if-eqz v0, :cond_2a

    .line 187
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->size()J

    move-result-wide v0

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockSize:I

    int-to-long v3, v2

    rem-long/2addr v0, v3

    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-lez v3, :cond_2a

    long-to-int v0, v0

    sub-int/2addr v2, v0

    .line 190
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->ensureBytesAvailableInBlockBuf(I)V

    .line 191
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    const/4 v1, 0x0

    invoke-static {v0, v1, v2, v1}, Ljava/util/Arrays;->fill([BIIB)V

    .line 192
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->write([BII)V

    .line 193
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->paddingUsed:J

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->paddingUsed:J

    :cond_2a
    return-void
.end method

.method paddingUsed()J
    .registers 3

    .line 86
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->paddingUsed:J

    return-wide v0
.end method

.method setBlockSize(I)V
    .registers 2

    .line 59
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockSize:I

    return-void
.end method

.method size()J
    .registers 3

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->getCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public write(I)V
    .registers 5

    const/4 v0, 0x1

    .line 65
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->ensureBytesAvailableInBlockBuf(I)V

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    return-void
.end method

.method public write([BII)V
    .registers 6

    .line 72
    invoke-direct {p0, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->ensureBytesAvailableInBlockBuf(I)V

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 74
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    return-void
.end method

.method writeId(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5

    const/16 v0, 0x14

    .line 124
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->ensureBytesAvailableInBlockBuf(I)V

    .line 125
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    invoke-virtual {p1, v1, v2}, Lorg/eclipse/jgit/lib/ObjectId;->copyRawTo([BI)V

    .line 126
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    return-void
.end method

.method writeInt16(I)V
    .registers 5

    const/4 v0, 0x2

    .line 112
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->ensureBytesAvailableInBlockBuf(I)V

    .line 113
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    invoke-static {v1, v2, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt16([BII)V

    .line 114
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    return-void
.end method

.method writeInt24(I)V
    .registers 5

    const/4 v0, 0x3

    .line 118
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->ensureBytesAvailableInBlockBuf(I)V

    .line 119
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->blockBuf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    invoke-static {v1, v2, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt24([BII)V

    .line 120
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->cur:I

    return-void
.end method

.method writeVarint(J)V
    .registers 11

    .line 103
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->tmp:[B

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    const-wide/16 v2, 0x7f

    and-long v4, p1, v2

    long-to-int v4, v4

    int-to-byte v4, v4

    .line 104
    aput-byte v4, v0, v1

    :goto_d
    const/4 v0, 0x7

    ushr-long/2addr p1, v0

    const-wide/16 v4, 0x0

    cmp-long v0, p1, v4

    if-nez v0, :cond_1d

    .line 108
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->tmp:[B

    array-length p2, p1

    sub-int/2addr p2, v1

    invoke-virtual {p0, p1, v1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->write([BII)V

    return-void

    .line 106
    :cond_1d
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->tmp:[B

    add-int/lit8 v1, v1, -0x1

    const-wide/16 v4, 0x1

    sub-long/2addr p1, v4

    and-long v4, p1, v2

    const-wide/16 v6, 0x80

    or-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v1

    goto :goto_d
.end method

.method writeVarintString(Ljava/lang/String;)V
    .registers 3

    .line 130
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarintString([B)V

    return-void
.end method

.method writeVarintString([B)V
    .registers 4

    .line 134
    array-length v0, p1

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->writeVarint(J)V

    const/4 v0, 0x0

    .line 135
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableOutputStream;->write([BII)V

    return-void
.end method
