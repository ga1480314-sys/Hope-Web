###### Class org.eclipse.jgit.internal.storage.file.PackIndexWriterV1 (org.eclipse.jgit.internal.storage.file.PackIndexWriterV1)
.class Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;
.super Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;
.source "PackIndexWriterV1.java"


# direct methods
.method constructor <init>(Ljava/io/OutputStream;)V
    .registers 2

    .line 35
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method

.method static canStore(Lorg/eclipse/jgit/transport/PackedObjectInfo;)Z
    .registers 5

    .line 31
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v0

    const/4 p0, 0x1

    ushr-long/2addr v0, p0

    const-wide/32 v2, 0x7fffffff

    cmp-long v0, v0, v2

    if-gez v0, :cond_e

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method protected writeImpl()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;->writeFanOutTable()V

    .line 43
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_13

    .line 51
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;->writeChecksumFooter()V

    return-void

    .line 43
    :cond_13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 44
    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;->canStore(Lorg/eclipse/jgit/transport/PackedObjectInfo;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 46
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;->tmp:[B

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v3

    long-to-int v3, v3

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 47
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;->tmp:[B

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->copyRawTo([BI)V

    .line 48
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;->out:Ljava/security/DigestOutputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;->tmp:[B

    invoke-virtual {v1, v2}, Ljava/security/DigestOutputStream;->write([B)V

    goto :goto_9

    .line 45
    :cond_38
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->packTooLargeForIndexVersion1:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
