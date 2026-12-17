###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndex (org.eclipse.jgit.internal.storage.file.PackBitmapIndex)
.class public abstract Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;
.super Ljava/lang/Object;
.source "PackBitmapIndex.java"


# static fields
.field public static final FLAG_REUSE:I = 0x1


# instance fields
.field packChecksum:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static open(Ljava/io/File;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 63
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/util/io/SilentFileInputStream;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_30

    .line 66
    :try_start_6
    invoke-static {v1, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->read(Ljava/io/InputStream;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    move-result-object p0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_a} :catch_11
    .catchall {:try_start_6 .. :try_end_a} :catchall_e

    .line 73
    :try_start_a
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_30

    return-object p0

    :catchall_e
    move-exception p0

    move-object v0, p0

    goto :goto_2c

    :catch_11
    move-exception p1

    .line 68
    :try_start_12
    new-instance p2, Ljava/io/IOException;

    .line 69
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unreadablePackIndex:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 70
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    aput-object p0, v2, v3

    .line 69
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 68
    invoke-direct {p2, p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
    :try_end_2c
    .catchall {:try_start_12 .. :try_end_2c} :catchall_e

    .line 73
    :goto_2c
    :try_start_2c
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V

    throw v0
    :try_end_30
    .catchall {:try_start_2c .. :try_end_30} :catchall_30

    :catchall_30
    move-exception p0

    if-eqz v0, :cond_39

    if-eq v0, p0, :cond_38

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_38
    move-object p0, v0

    :cond_39
    throw p0
.end method

.method public static read(Ljava/io/InputStream;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexV1;-><init>(Ljava/io/InputStream;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)V

    return-object v0
.end method


# virtual methods
.method public abstract findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I
.end method

.method public abstract getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
.end method

.method public abstract getBitmapCount()I
.end method

.method public abstract getObject(I)Lorg/eclipse/jgit/lib/ObjectId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public abstract getObjectCount()I
.end method

.method public abstract ofObjectType(Lcom/googlecode/javaewah/EWAHCompressedBitmap;I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
.end method
