###### Class org.eclipse.jgit.internal.storage.file.ByteArrayWindow (org.eclipse.jgit.internal.storage.file.ByteArrayWindow)
.class final Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;
.super Lorg/eclipse/jgit/internal/storage/file/ByteWindow;
.source "ByteArrayWindow.java"


# instance fields
.field private final array:[B


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/Pack;J[B)V
    .registers 6

    .line 29
    array-length v0, p4

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;-><init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JI)V

    .line 30
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->array:[B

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

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->array:[B

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->start:J

    sub-long/2addr p3, v1

    long-to-int p3, p3

    invoke-virtual {p1, v0, p3, p5}, Ljava/util/zip/Inflater;->setInput([BII)V

    :cond_9
    const/4 p3, 0x0

    .line 64
    array-length p4, p2

    invoke-virtual {p1, p2, p3, p4}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result p3

    if-gtz p3, :cond_9

    return-void
.end method

.method protected copy(I[BII)I
    .registers 6

    .line 36
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->array:[B

    array-length v0, v0

    sub-int/2addr v0, p1

    invoke-static {v0, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 37
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->array:[B

    invoke-static {v0, p1, p2, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return p4
.end method

.method crc32(Ljava/util/zip/CRC32;JI)V
    .registers 8

    .line 51
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->array:[B

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->start:J

    sub-long/2addr p2, v1

    long-to-int p2, p2

    invoke-virtual {p1, v0, p2, p4}, Ljava/util/zip/CRC32;->update([BII)V

    return-void
.end method

.method protected setInput(ILjava/util/zip/Inflater;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->array:[B

    array-length v1, v0

    sub-int/2addr v1, p1

    .line 46
    invoke-virtual {p2, v0, p1, v1}, Ljava/util/zip/Inflater;->setInput([BII)V

    return v1
.end method

.method write(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;JI)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->start:J

    sub-long/2addr p2, v0

    long-to-int p2, p2

    .line 58
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;->array:[B

    invoke-virtual {p1, p3, p2, p4}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    return-void
.end method
