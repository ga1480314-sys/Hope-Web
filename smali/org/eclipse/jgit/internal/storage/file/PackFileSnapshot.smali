###### Class org.eclipse.jgit.internal.storage.file.PackFileSnapshot (org.eclipse.jgit.internal.storage.file.PackFileSnapshot)
.class Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;
.super Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
.source "PackFileSnapshot.java"


# static fields
.field private static final MISSING_CHECKSUM:Lorg/eclipse/jgit/lib/ObjectId;


# instance fields
.field private checksum:Lorg/eclipse/jgit/lib/AnyObjectId;

.field private wasChecksumChanged:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 21
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->MISSING_CHECKSUM:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method constructor <init>(Ljava/io/File;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;-><init>(Ljava/io/File;)V

    .line 37
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->MISSING_CHECKSUM:Lorg/eclipse/jgit/lib/ObjectId;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->checksum:Lorg/eclipse/jgit/lib/AnyObjectId;

    return-void
.end method

.method private readChecksum(Ljava/io/File;)Lorg/eclipse/jgit/lib/AnyObjectId;
    .registers 8

    const/4 v0, 0x0

    .line 69
    :try_start_1
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_28

    .line 70
    :try_start_8
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x14

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    const/16 p1, 0x14

    new-array v2, p1, [B

    const/4 v3, 0x0

    .line 72
    invoke-virtual {v1, v2, v3, p1}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 73
    invoke-static {v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_22

    .line 74
    :try_start_1e
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    return-object p1

    :catchall_22
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    throw v0
    :try_end_28
    .catchall {:try_start_1e .. :try_end_28} :catchall_28

    :catchall_28
    move-exception p1

    if-eqz v0, :cond_31

    if-eq v0, p1, :cond_30

    :try_start_2d
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_30
    move-object p1, v0

    :cond_31
    throw p1
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_32} :catch_32

    .line 75
    :catch_32
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->MISSING_CHECKSUM:Lorg/eclipse/jgit/lib/ObjectId;

    return-object p1
.end method

.method public static save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;
    .registers 2

    .line 34
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;-><init>(Ljava/io/File;)V

    return-object v0
.end method


# virtual methods
.method isChecksumChanged(Ljava/io/File;)Z
    .registers 4

    .line 64
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->checksum:Lorg/eclipse/jgit/lib/AnyObjectId;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->MISSING_CHECKSUM:Lorg/eclipse/jgit/lib/ObjectId;

    if-eq v0, v1, :cond_12

    .line 65
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->readChecksum(Ljava/io/File;)Lorg/eclipse/jgit/lib/AnyObjectId;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-nez p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    .line 64
    :goto_13
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->wasChecksumChanged:Z

    return p1
.end method

.method public isModified(Ljava/io/File;)Z
    .registers 3

    .line 53
    invoke-super {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p1, 0x0

    return p1

    .line 56
    :cond_8
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->wasSizeChanged()Z

    move-result v0

    if-nez v0, :cond_20

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->wasFileKeyChanged()Z

    move-result v0

    if-nez v0, :cond_20

    .line 57
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->wasLastModifiedRacilyClean()Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_20

    .line 60
    :cond_1b
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->isChecksumChanged(Ljava/io/File;)Z

    move-result p1

    return p1

    :cond_20
    :goto_20
    const/4 p1, 0x1

    return p1
.end method

.method setChecksum(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 47
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->checksum:Lorg/eclipse/jgit/lib/AnyObjectId;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PackFileSnapshot [checksum="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->checksum:Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 87
    invoke-super {p0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 86
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method wasChecksumChanged()Z
    .registers 2

    .line 80
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackFileSnapshot;->wasChecksumChanged:Z

    return v0
.end method
