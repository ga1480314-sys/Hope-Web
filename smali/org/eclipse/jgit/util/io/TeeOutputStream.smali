###### Class org.eclipse.jgit.util.io.TeeOutputStream (org.eclipse.jgit.util.io.TeeOutputStream)
.class public Lorg/eclipse/jgit/util/io/TeeOutputStream;
.super Ljava/io/OutputStream;
.source "TeeOutputStream.java"


# instance fields
.field private final stream1:Ljava/io/OutputStream;

.field private final stream2:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    .registers 3

    .line 32
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 33
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream1:Ljava/io/OutputStream;

    .line 34
    iput-object p2, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream2:Ljava/io/OutputStream;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream1:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_b

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream2:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_b
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream2:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 72
    throw v0
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream1:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream2:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public write(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream1:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 55
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream2:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method public write([B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream1:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 41
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream2:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream1:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 48
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeOutputStream;->stream2:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method
