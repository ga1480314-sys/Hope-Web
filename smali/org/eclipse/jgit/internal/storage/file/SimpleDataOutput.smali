###### Class org.eclipse.jgit.internal.storage.file.SimpleDataOutput (org.eclipse.jgit.internal.storage.file.SimpleDataOutput)
.class Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;
.super Ljava/lang/Object;
.source "SimpleDataOutput.java"

# interfaces
.implements Ljava/io/DataOutput;


# instance fields
.field private final buf:[B

.field private final fd:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(Ljava/io/OutputStream;)V
    .registers 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [B

    .line 28
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->buf:[B

    .line 31
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->fd:Ljava/io/OutputStream;

    return-void
.end method


# virtual methods
.method public write(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public write([B)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public write([BII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public writeBoolean(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public writeByte(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public writeBytes(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public writeChar(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public writeChars(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public writeDouble(D)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public writeFloat(F)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public writeInt(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->buf:[B

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 45
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->fd:Ljava/io/OutputStream;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->buf:[B

    const/4 v2, 0x4

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method

.method public writeLong(J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->buf:[B

    const/4 v1, 0x0

    invoke-static {v0, v1, p1, p2}, Lorg/eclipse/jgit/util/NB;->encodeInt64([BIJ)V

    .line 52
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->fd:Ljava/io/OutputStream;

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->buf:[B

    const/16 v0, 0x8

    invoke-virtual {p1, p2, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method

.method public writeShort(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->buf:[B

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt16([BII)V

    .line 38
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->fd:Ljava/io/OutputStream;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;->buf:[B

    const/4 v2, 0x2

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method

.method public writeUTF(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method
