###### Class org.eclipse.jgit.internal.storage.dfs.DfsOutputStream (org.eclipse.jgit.internal.storage.dfs.DfsOutputStream)
.class public abstract Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;
.super Ljava/io/OutputStream;
.source "DfsOutputStream.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public blockSize()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public abstract read(JLjava/nio/ByteBuffer;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public write(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [B

    const/4 v1, 0x0

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    .line 45
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->write([B)V

    return-void
.end method

.method public abstract write([BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
