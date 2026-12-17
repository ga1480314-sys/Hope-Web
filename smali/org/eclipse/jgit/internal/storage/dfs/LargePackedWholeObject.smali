###### Class org.eclipse.jgit.internal.storage.dfs.LargePackedWholeObject (org.eclipse.jgit.internal.storage.dfs.LargePackedWholeObject)
.class final Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;
.super Lorg/eclipse/jgit/lib/ObjectLoader;
.source "LargePackedWholeObject.java"


# instance fields
.field private final db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

.field private final headerLength:I

.field private final objectOffset:J

.field private final pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

.field private final size:J

.field private final type:I


# direct methods
.method constructor <init>(IJJILorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V
    .registers 9

    .line 37
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;-><init>()V

    .line 39
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->type:I

    .line 40
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->size:J

    .line 41
    iput-wide p4, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->objectOffset:J

    .line 42
    iput p6, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->headerLength:I

    .line 43
    iput-object p7, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 44
    iput-object p8, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    return-void
.end method


# virtual methods
.method public getCachedBytes()[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    .line 68
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>()V

    throw v0
.end method

.method public getSize()J
    .registers 3

    .line 56
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->size:J

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 50
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->type:I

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

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object v0

    .line 80
    :try_start_6
    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/PackInputStream;

    .line 81
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->objectOffset:J

    iget v5, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->headerLength:I

    int-to-long v5, v5

    add-long/2addr v3, v5

    .line 80
    invoke-direct {v1, v2, v3, v4, v0}, Lorg/eclipse/jgit/internal/storage/dfs/PackInputStream;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_13} :catch_31
    .catchall {:try_start_6 .. :try_end_13} :catchall_2f

    .line 100
    new-instance v0, Ljava/io/BufferedInputStream;

    .line 101
    new-instance v2, Ljava/util/zip/InflaterInputStream;

    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/dfs/PackInputStream;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inflater()Ljava/util/zip/Inflater;

    move-result-object v3

    const/16 v4, 0x2000

    invoke-direct {v2, v1, v3, v4}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    .line 100
    invoke-direct {v0, v2, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 103
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectStream$Filter;

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->type:I

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->size:J

    invoke-direct {v1, v2, v3, v4, v0}, Lorg/eclipse/jgit/lib/ObjectStream$Filter;-><init>(IJLjava/io/InputStream;)V

    return-object v1

    :catchall_2f
    move-exception v1

    goto :goto_4d

    .line 87
    :catch_31
    :try_start_31
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getReverseIdx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    move-result-object v1

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->objectOffset:J

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->findObject(J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 88
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;->type:I

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v1
    :try_end_47
    .catchall {:try_start_31 .. :try_end_47} :catchall_2f

    if-eqz v0, :cond_4c

    .line 92
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    :cond_4c
    return-object v1

    :goto_4d
    if-eqz v0, :cond_52

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    .line 94
    :cond_52
    throw v1
.end method
