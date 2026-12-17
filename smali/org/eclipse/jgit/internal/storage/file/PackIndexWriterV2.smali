###### Class org.eclipse.jgit.internal.storage.file.PackIndexWriterV2 (org.eclipse.jgit.internal.storage.file.PackIndexWriterV2)
.class Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;
.super Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;
.source "PackIndexWriterV2.java"


# static fields
.field private static final IS_OFFSET_64:I = -0x80000000

.field private static final MAX_OFFSET_32:I = 0x7fffffff


# direct methods
.method constructor <init>(Ljava/io/OutputStream;)V
    .registers 2

    .line 30
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method

.method private writeCRCs()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 52
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->tmp:[B

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getCRC()I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v2, v3, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 53
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->out:Ljava/security/DigestOutputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->tmp:[B

    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4}, Ljava/security/DigestOutputStream;->write([BII)V

    goto :goto_6
.end method

.method private writeObjectNames()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 47
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->out:Ljava/security/DigestOutputStream;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->copyRawTo(Ljava/io/OutputStream;)V

    goto :goto_6
.end method

.method private writeOffset32()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_f

    return-void

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 60
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v3

    const-wide/32 v5, 0x7fffffff

    cmp-long v5, v3, v5

    if-gtz v5, :cond_27

    .line 62
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->tmp:[B

    long-to-int v3, v3

    invoke-static {v5, v1, v3}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    goto :goto_32

    .line 64
    :cond_27
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->tmp:[B

    add-int/lit8 v4, v2, 0x1

    const/high16 v5, -0x80000000

    or-int/2addr v2, v5

    invoke-static {v3, v1, v2}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    move v2, v4

    .line 65
    :goto_32
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->out:Ljava/security/DigestOutputStream;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->tmp:[B

    const/4 v5, 0x4

    invoke-virtual {v3, v4, v1, v5}, Ljava/security/DigestOutputStream;->write([BII)V

    goto :goto_8
.end method

.method private writeOffset64()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 71
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v1

    const-wide/32 v3, 0x7fffffff

    cmp-long v3, v3, v1

    if-gez v3, :cond_6

    .line 73
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->tmp:[B

    const/4 v4, 0x0

    invoke-static {v3, v4, v1, v2}, Lorg/eclipse/jgit/util/NB;->encodeInt64([BIJ)V

    .line 74
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->out:Ljava/security/DigestOutputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->tmp:[B

    const/16 v3, 0x8

    invoke-virtual {v1, v2, v4, v3}, Ljava/security/DigestOutputStream;->write([BII)V

    goto :goto_6
.end method


# virtual methods
.method protected writeImpl()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 36
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->writeTOC(I)V

    .line 37
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->writeFanOutTable()V

    .line 38
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->writeObjectNames()V

    .line 39
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->writeCRCs()V

    .line 40
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->writeOffset32()V

    .line 41
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->writeOffset64()V

    .line 42
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;->writeChecksumFooter()V

    return-void
.end method
