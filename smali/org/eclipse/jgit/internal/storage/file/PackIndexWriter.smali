###### Class org.eclipse.jgit.internal.storage.file.PackIndexWriter (org.eclipse.jgit.internal.storage.file.PackIndexWriter)
.class public abstract Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;
.super Ljava/lang/Object;
.source "PackIndexWriter.java"


# static fields
.field protected static final TOC:[B


# instance fields
.field protected entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;"
        }
    .end annotation
.end field

.field protected final out:Ljava/security/DigestOutputStream;

.field protected packChecksum:[B

.field protected final tmp:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 36
    fill-array-data v0, :array_a

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->TOC:[B

    return-void

    nop

    :array_a
    .array-data 1
        -0x1t
        0x74t
        0x4ft
        0x63t
    .end array-data
.end method

.method protected constructor <init>(Ljava/io/OutputStream;)V
    .registers 4

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    new-instance v0, Ljava/security/DigestOutputStream;

    instance-of v1, p1, Ljava/io/BufferedOutputStream;

    if-eqz v1, :cond_a

    goto :goto_10

    .line 152
    :cond_a
    new-instance v1, Ljava/io/BufferedOutputStream;

    invoke-direct {v1, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object p1, v1

    .line 153
    :goto_10
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/security/DigestOutputStream;-><init>(Ljava/io/OutputStream;Ljava/security/MessageDigest;)V

    .line 151
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->out:Ljava/security/DigestOutputStream;

    const/16 p1, 0x18

    new-array p1, p1, [B

    .line 154
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->tmp:[B

    return-void
.end method

.method public static createOldestPossible(Ljava/io/OutputStream;Ljava/util/List;)Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;"
        }
    .end annotation

    .line 67
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->oldestPossibleFormat(Ljava/util/List;)I

    move-result p1

    invoke-static {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->createVersion(Ljava/io/OutputStream;I)Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;

    move-result-object p0

    return-object p0
.end method

.method public static createVersion(Ljava/io/OutputStream;I)Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;
    .registers 5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_25

    const/4 v1, 0x2

    if-ne p1, v1, :cond_c

    .line 123
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV2;-><init>(Ljava/io/OutputStream;)V

    return-object p1

    .line 125
    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 126
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unsupportedPackIndexVersion:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 127
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v2

    .line 125
    invoke-static {v1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 121
    :cond_25
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;-><init>(Ljava/io/OutputStream;)V

    return-object p1
.end method

.method public static oldestPossibleFormat(Ljava/util/List;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;)I"
        }
    .end annotation

    .line 93
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 94
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriterV1;->canStore(Lorg/eclipse/jgit/transport/PackedObjectInfo;)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 p0, 0x2

    return p0
.end method


# virtual methods
.method public write(Ljava/util/List;[B)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;[B)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->entries:Ljava/util/List;

    .line 178
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->packChecksum:[B

    .line 179
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->writeImpl()V

    .line 180
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->out:Ljava/security/DigestOutputStream;

    invoke-virtual {p1}, Ljava/security/DigestOutputStream;->flush()V

    return-void
.end method

.method protected writeChecksumFooter()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 263
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->out:Ljava/security/DigestOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->packChecksum:[B

    invoke-virtual {v0, v1}, Ljava/security/DigestOutputStream;->write([B)V

    .line 264
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->out:Ljava/security/DigestOutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/security/DigestOutputStream;->on(Z)V

    .line 265
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->out:Ljava/security/DigestOutputStream;

    invoke-virtual {v0}, Ljava/security/DigestOutputStream;->getMessageDigest()Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/DigestOutputStream;->write([B)V

    return-void
.end method

.method protected writeFanOutTable()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x100

    new-array v1, v0, [I

    .line 239
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_36

    :goto_11
    if-lt v4, v0, :cond_2a

    const/4 v2, 0x0

    move v3, v2

    :goto_15
    if-lt v3, v0, :cond_18

    return-void

    .line 243
    :cond_18
    aget v4, v1, v3

    .line 244
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->tmp:[B

    invoke-static {v5, v2, v4}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 245
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->out:Ljava/security/DigestOutputStream;

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->tmp:[B

    const/4 v6, 0x4

    invoke-virtual {v4, v5, v2, v6}, Ljava/security/DigestOutputStream;->write([BII)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 242
    :cond_2a
    aget v2, v1, v4

    add-int/lit8 v3, v4, -0x1

    aget v3, v1, v3

    add-int/2addr v2, v3

    aput v2, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 239
    :cond_36
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 240
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getFirstByte()I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    aget v5, v1, v3

    add-int/2addr v5, v4

    aput v5, v1, v3

    goto :goto_a
.end method

.method protected abstract writeImpl()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected writeTOC(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->out:Ljava/security/DigestOutputStream;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->TOC:[B

    invoke-virtual {v0, v1}, Ljava/security/DigestOutputStream;->write([B)V

    .line 222
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->tmp:[B

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 223
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->out:Ljava/security/DigestOutputStream;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->tmp:[B

    const/4 v2, 0x4

    invoke-virtual {p1, v0, v1, v2}, Ljava/security/DigestOutputStream;->write([BII)V

    return-void
.end method
