###### Class org.eclipse.jgit.internal.storage.file.ByteBufferWindow (org.eclipse.jgit.internal.storage.file.ByteBufferWindow)
.class final Lorg/eclipse/jgit/internal/storage/file/ByteBufferWindow;
.super Lorg/eclipse/jgit/internal/storage/file/ByteWindow;
.source "ByteBufferWindow.java"


# instance fields
.field private final buffer:Ljava/nio/ByteBuffer;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JLjava/nio/ByteBuffer;)V
    .registers 6

    .line 31
    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;-><init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JI)V

    .line 32
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/file/ByteBufferWindow;->buffer:Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method protected copy(I[BII)I
    .registers 6

    .line 38
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteBufferWindow;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 39
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 40
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    invoke-static {p1, p4}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 41
    invoke-virtual {v0, p2, p3, p1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return p1
.end method

.method protected setInput(ILjava/util/zip/Inflater;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteBufferWindow;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 65
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 66
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    const/16 v1, 0x200

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    new-array v1, p1, [B

    const/4 v2, 0x0

    .line 67
    invoke-virtual {v0, v1, v2, p1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 68
    invoke-virtual {p2, v1, v2, p1}, Ljava/util/zip/Inflater;->setInput([BII)V

    return p1
.end method

.method write(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;JI)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteBufferWindow;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 49
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/ByteBufferWindow;->start:J

    sub-long/2addr p2, v1

    long-to-int p2, p2

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    :goto_d
    if-gtz p4, :cond_10

    return-void

    .line 52
    :cond_10
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->getCopyBuffer()[B

    move-result-object p2

    .line 53
    array-length p3, p2

    invoke-static {p4, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v1, 0x0

    .line 54
    invoke-virtual {v0, p2, v1, p3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 55
    invoke-virtual {p1, p2, v1, p3}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    sub-int/2addr p4, p3

    goto :goto_d
.end method
