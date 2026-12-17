###### Class org.eclipse.jgit.internal.storage.dfs.DfsBlock (org.eclipse.jgit.internal.storage.dfs.DfsBlock)
.class final Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;
.super Ljava/lang/Object;
.source "DfsBlock.java"


# instance fields
.field private final block:[B

.field final end:J

.field final start:J

.field final stream:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J[B)V
    .registers 7

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->stream:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    .line 32
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    .line 33
    array-length p1, p4

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->end:J

    .line 34
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->block:[B

    return-void
.end method


# virtual methods
.method check(Ljava/util/zip/Inflater;[BJI)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->block:[B

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    sub-long/2addr p3, v1

    long-to-int p3, p3

    invoke-virtual {p1, v0, p3, p5}, Ljava/util/zip/Inflater;->setInput([BII)V

    :cond_9
    const/4 p3, 0x0

    .line 92
    array-length p4, p2

    invoke-virtual {p1, p2, p3, p4}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result p3

    if-gtz p3, :cond_9

    return-void
.end method

.method contains(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Z
    .registers 6

    .line 48
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->stream:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    cmp-long p1, v0, p2

    if-gtz p1, :cond_16

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->end:J

    cmp-long p1, p2, v0

    if-gez p1, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method copy(I[BII)I
    .registers 6

    .line 57
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->block:[B

    array-length v0, v0

    sub-int/2addr v0, p1

    invoke-static {v0, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->block:[B

    invoke-static {v0, p1, p2, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return p4
.end method

.method copy(J[BII)I
    .registers 8

    .line 52
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    sub-long/2addr p1, v0

    long-to-int p1, p1

    .line 53
    invoke-virtual {p0, p1, p3, p4, p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->copy(I[BII)I

    move-result p1

    return p1
.end method

.method crc32(Ljava/util/zip/CRC32;JI)V
    .registers 7

    .line 77
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    sub-long/2addr p2, v0

    long-to-int p2, p2

    .line 78
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->block:[B

    invoke-virtual {p1, p3, p2, p4}, Ljava/util/zip/CRC32;->update([BII)V

    return-void
.end method

.method setInput(JLjava/util/zip/Inflater;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 63
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    sub-long v0, p1, v0

    long-to-int v0, v0

    .line 64
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->block:[B

    array-length v2, v1

    sub-int/2addr v2, v0

    if-lez v2, :cond_f

    .line 72
    invoke-virtual {p3, v1, v0, v2}, Ljava/util/zip/Inflater;->setInput([BII)V

    return v2

    .line 66
    :cond_f
    new-instance p3, Ljava/util/zip/DataFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " bytes to inflate: at pos="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 67
    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "; block.start="

    .line 68
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "; ptr="

    .line 69
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "; block.length="

    .line 70
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->block:[B

    array-length p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 66
    invoke-direct {p3, p1}, Ljava/util/zip/DataFormatException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method size()I
    .registers 2

    .line 38
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->block:[B

    array-length v0, v0

    return v0
.end method

.method write(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;JI)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->block:[B

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    sub-long/2addr p2, v1

    long-to-int p2, p2

    invoke-virtual {p1, v0, p2, p4}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    return-void
.end method

.method zeroCopyByteBuffer(I)Ljava/nio/ByteBuffer;
    .registers 3

    .line 42
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->block:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 43
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0
.end method
