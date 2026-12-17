###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndexWriterV1 (org.eclipse.jgit.internal.storage.file.PackBitmapIndexWriterV1)
.class public Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;
.super Ljava/lang/Object;
.source "PackBitmapIndexWriterV1.java"


# instance fields
.field private final dataOutput:Ljava/io/DataOutput;

.field private final out:Ljava/security/DigestOutputStream;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 4

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/security/DigestOutputStream;

    instance-of v1, p1, Ljava/io/BufferedOutputStream;

    if-eqz v1, :cond_a

    goto :goto_10

    .line 43
    :cond_a
    new-instance v1, Ljava/io/BufferedOutputStream;

    invoke-direct {v1, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object p1, v1

    .line 44
    :goto_10
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/security/DigestOutputStream;-><init>(Ljava/io/OutputStream;Ljava/security/MessageDigest;)V

    .line 42
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->out:Ljava/security/DigestOutputStream;

    .line 45
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/SimpleDataOutput;-><init>(Ljava/io/OutputStream;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->dataOutput:Ljava/io/DataOutput;

    return-void
.end method

.method private writeBitmap(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->dataOutput:Ljava/io/DataOutput;

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->serialize(Ljava/io/DataOutput;)V

    return-void
.end method

.method private writeBitmapEntry(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->dataOutput:Ljava/io/DataOutput;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->getObjectId()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-interface {v0, v1}, Ljava/io/DataOutput;->writeInt(I)V

    .line 117
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->out:Ljava/security/DigestOutputStream;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->getXorOffset()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/security/DigestOutputStream;->write(I)V

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->out:Ljava/security/DigestOutputStream;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->getFlags()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/security/DigestOutputStream;->write(I)V

    .line 119
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->getBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->writeBitmap(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-void
.end method

.method private writeBitmaps(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getCompressedBitmaps()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_37

    .line 106
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getBitmapCount()I

    move-result p1

    if-ne p1, v2, :cond_17

    return-void

    .line 108
    :cond_17
    new-instance v0, Ljava/io/IOException;

    .line 109
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->expectedGot:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 110
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v1

    .line 111
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v4, v1

    .line 108
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 101
    :cond_37
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;

    .line 102
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->writeBitmapEntry(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_a
.end method

.method private writeBody(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getCommits()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->writeBitmap(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    .line 88
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getTrees()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->writeBitmap(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    .line 89
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getBlobs()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->writeBitmap(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    .line 90
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getTags()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->writeBitmap(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    .line 91
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->writeBitmaps(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;)V

    return-void
.end method

.method private writeFooter()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->out:Ljava/security/DigestOutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/security/DigestOutputStream;->on(Z)V

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->out:Ljava/security/DigestOutputStream;

    invoke-virtual {v0}, Ljava/security/DigestOutputStream;->getMessageDigest()Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/DigestOutputStream;->write([B)V

    return-void
.end method

.method private writeHeader(II[B)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->out:Ljava/security/DigestOutputStream;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;->MAGIC:[B

    invoke-virtual {v0, v1}, Ljava/security/DigestOutputStream;->write([B)V

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->dataOutput:Ljava/io/DataOutput;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/io/DataOutput;->writeShort(I)V

    .line 81
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->dataOutput:Ljava/io/DataOutput;

    invoke-interface {v0, p1}, Ljava/io/DataOutput;->writeShort(I)V

    .line 82
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->dataOutput:Ljava/io/DataOutput;

    invoke-interface {p1, p2}, Ljava/io/DataOutput;->writeInt(I)V

    .line 83
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->out:Ljava/security/DigestOutputStream;

    invoke-virtual {p1, p3}, Ljava/security/DigestOutputStream;->write([B)V

    return-void
.end method


# virtual methods
.method public write(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_1e

    .line 65
    array-length v0, p2

    const/16 v1, 0x14

    if-ne v0, v1, :cond_1e

    .line 68
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getOptions()I

    move-result v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getBitmapCount()I

    move-result v1

    invoke-direct {p0, v0, v1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->writeHeader(II[B)V

    .line 70
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->writeBody(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;)V

    .line 71
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->writeFooter()V

    .line 73
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexWriterV1;->out:Ljava/security/DigestOutputStream;

    invoke-virtual {p1}, Ljava/security/DigestOutputStream;->flush()V

    return-void

    .line 66
    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method
