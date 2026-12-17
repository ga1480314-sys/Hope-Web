###### Class org.eclipse.jgit.internal.storage.file.LargePackedWholeObject (org.eclipse.jgit.internal.storage.file.LargePackedWholeObject)
.class Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;
.super Lorg/eclipse/jgit/lib/ObjectLoader;
.source "LargePackedWholeObject.java"


# instance fields
.field private final db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

.field private final headerLength:I

.field private final objectOffset:J

.field private final pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

.field private final size:J

.field private final type:I


# direct methods
.method constructor <init>(IJJILorg/eclipse/jgit/internal/storage/file/Pack;Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;)V
    .registers 9

    .line 37
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;-><init>()V

    .line 39
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->type:I

    .line 40
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->size:J

    .line 41
    iput-wide p4, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->objectOffset:J

    .line 42
    iput p6, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->headerLength:I

    .line 43
    iput-object p7, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 44
    iput-object p8, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    return-void
.end method

.method private getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->objectOffset:J

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->findObjectForOffset(J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getCachedBytes()[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    .line 69
    :try_start_0
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    throw v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_a

    :catch_a
    move-exception v0

    .line 71
    new-instance v1, Lorg/eclipse/jgit/errors/LargeObjectException;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getSize()J
    .registers 3

    .line 56
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->size:J

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 50
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->type:I

    return v0
.end method

.method public isLarge()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public openStream()Lorg/eclipse/jgit/lib/ObjectStream;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;)V

    .line 81
    :try_start_7
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->objectOffset:J

    iget v5, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->headerLength:I

    int-to-long v5, v5

    add-long/2addr v3, v5

    invoke-direct {v1, v2, v3, v4, v0}, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;-><init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JLorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_14} :catch_2e

    .line 90
    new-instance v2, Ljava/io/BufferedInputStream;

    .line 91
    new-instance v3, Ljava/util/zip/InflaterInputStream;

    .line 93
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->inflater()Ljava/util/zip/Inflater;

    move-result-object v0

    const/16 v4, 0x2000

    .line 91
    invoke-direct {v3, v1, v0, v4}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    .line 90
    invoke-direct {v2, v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 96
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->type:I

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->size:J

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/eclipse/jgit/lib/ObjectStream$Filter;-><init>(IJLjava/io/InputStream;)V

    return-object v0

    .line 87
    :catch_2e
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/LargePackedWholeObject;->type:I

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v0

    return-object v0
.end method
