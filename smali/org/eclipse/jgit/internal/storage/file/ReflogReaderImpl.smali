###### Class org.eclipse.jgit.internal.storage.file.ReflogReaderImpl (org.eclipse.jgit.internal.storage.file.ReflogReaderImpl)
.class Lorg/eclipse/jgit/internal/storage/file/ReflogReaderImpl;
.super Ljava/lang/Object;
.source "ReflogReaderImpl.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/ReflogReader;


# instance fields
.field private logName:Ljava/io/File;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)V
    .registers 6

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "logs/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogReaderImpl;->logName:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public getLastEntry()Lorg/eclipse/jgit/lib/ReflogEntry;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 47
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/ReflogReaderImpl;->getReverseEntry(I)Lorg/eclipse/jgit/lib/ReflogEntry;

    move-result-object v0

    return-object v0
.end method

.method public getReverseEntries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ReflogEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x7fffffff

    .line 56
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/ReflogReaderImpl;->getReverseEntries(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getReverseEntries(I)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ReflogEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogReaderImpl;->logName:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object v0
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_6} :catch_2c

    .line 105
    array-length v1, v0

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->prevLF([BI)I

    move-result v1

    .line 106
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_10
    if-ltz v1, :cond_2b

    add-int/lit8 v3, p1, -0x1

    if-gtz p1, :cond_17

    goto :goto_2b

    .line 108
    :cond_17
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->prevLF([BI)I

    move-result v1

    .line 109
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;

    if-gez v1, :cond_21

    const/4 v4, 0x0

    goto :goto_23

    :cond_21
    add-int/lit8 v4, v1, 0x2

    :goto_23
    invoke-direct {p1, v0, v4}, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;-><init>([BI)V

    .line 110
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move p1, v3

    goto :goto_10

    :cond_2b
    :goto_2b
    return-object v2

    :catch_2c
    move-exception p1

    .line 99
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogReaderImpl;->logName:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3a

    .line 102
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 100
    :cond_3a
    throw p1
.end method

.method public getReverseEntry(I)Lorg/eclipse/jgit/lib/ReflogEntry;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_32

    const/4 v0, 0x0

    .line 70
    :try_start_3
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogReaderImpl;->logName:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object v1
    :try_end_9
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_9} :catch_27

    .line 78
    array-length v2, v1

    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->prevLF([BI)I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_10
    if-gez v2, :cond_13

    return-object v0

    .line 81
    :cond_13
    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->prevLF([BI)I

    move-result v2

    if-ne p1, v4, :cond_24

    .line 83
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;

    if-gez v2, :cond_1e

    goto :goto_20

    :cond_1e
    add-int/lit8 v3, v2, 0x2

    :goto_20
    invoke-direct {p1, v1, v3}, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;-><init>([BI)V

    return-object p1

    :cond_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    :catch_27
    move-exception p1

    .line 72
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogReaderImpl;->logName:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_31

    return-object v0

    .line 73
    :cond_31
    throw p1

    .line 66
    :cond_32
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
