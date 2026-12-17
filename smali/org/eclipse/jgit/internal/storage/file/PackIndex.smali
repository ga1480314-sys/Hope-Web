###### Class org.eclipse.jgit.internal.storage.file.PackIndex (org.eclipse.jgit.internal.storage.file.PackIndex)
.class public abstract Lorg/eclipse/jgit/internal/storage/file/PackIndex;
.super Ljava/lang/Object;
.source "PackIndex.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lorg/eclipse/jgit/lib/ObjectIdSet;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;,
        Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;",
        ">;",
        "Lorg/eclipse/jgit/lib/ObjectIdSet;"
    }
.end annotation


# instance fields
.field protected packChecksum:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isTOC([B)Z
    .registers 6

    .line 110
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->TOC:[B

    const/4 v1, 0x0

    move v2, v1

    .line 111
    :goto_4
    array-length v3, v0

    if-lt v2, v3, :cond_9

    const/4 p0, 0x1

    return p0

    .line 112
    :cond_9
    aget-byte v3, p0, v2

    aget-byte v4, v0, v2

    if-eq v3, v4, :cond_10

    return v1

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_4
.end method

.method public static open(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 65
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/util/io/SilentFileInputStream;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_13

    .line 67
    :try_start_6
    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->read(Ljava/io/InputStream;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v2
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_e

    .line 68
    :try_start_a
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V

    return-object v2

    :catchall_e
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V

    throw v0
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_13

    :catchall_13
    move-exception v1

    if-eqz v0, :cond_1c

    if-eq v0, v1, :cond_1d

    :try_start_18
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    :cond_1d
    :goto_1d
    throw v0
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1e} :catch_1e

    :catch_1e
    move-exception v0

    .line 69
    new-instance v1, Ljava/io/IOException;

    .line 70
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unreadablePackIndex:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 71
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v4

    .line 70
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 69
    invoke-direct {v1, p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static read(Ljava/io/InputStream;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    const/16 v0, 0x8

    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 96
    invoke-static {p0, v1, v2, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 97
    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->isTOC([B)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x4

    .line 98
    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1c

    .line 101
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV2;-><init>(Ljava/io/InputStream;)V

    return-object v0

    .line 103
    :cond_1c
    new-instance p0, Lorg/eclipse/jgit/errors/UnsupportedPackIndexVersionException;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/UnsupportedPackIndexVersionException;-><init>(I)V

    throw p0

    .line 106
    :cond_22
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexV1;-><init>(Ljava/io/InputStream;[B)V

    return-object v0
.end method


# virtual methods
.method public contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 6

    .line 134
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public abstract findCRC32(Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/lang/UnsupportedOperationException;
        }
    .end annotation
.end method

.method public abstract findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J
.end method

.method public getChecksum()[B
    .registers 2

    .line 287
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->packChecksum:[B

    return-object v0
.end method

.method public abstract getObjectCount()J
.end method

.method public final getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 6

    if-ltz p1, :cond_8

    int-to-long v0, p1

    .line 213
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectId(J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    :cond_8
    ushr-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    and-int/2addr p1, v1

    int-to-long v2, v0

    shl-long v0, v2, v1

    int-to-long v2, p1

    or-long/2addr v0, v2

    .line 216
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectId(J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public abstract getObjectId(J)Lorg/eclipse/jgit/lib/ObjectId;
.end method

.method abstract getOffset(J)J
.end method

.method public abstract getOffset64Count()J
.end method

.method public abstract hasCRC32Support()Z
.end method

.method public hasObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 6

    .line 128
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public abstract iterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;",
            ">;"
        }
    .end annotation
.end method

.method public abstract resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackIndex.EntriesIterator (org.eclipse.jgit.internal.storage.file.PackIndex$EntriesIterator)
.class abstract Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;
.super Ljava/lang/Object;
.source "PackIndex.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackIndex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x400
    name = "EntriesIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;",
        ">;"
    }
.end annotation


# instance fields
.field protected final entry:Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

.field protected returnedNumber:J

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndex;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V
    .registers 4

    .line 335
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 336
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;->initEntry()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;->entry:Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    const-wide/16 v0, 0x0

    .line 338
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;->returnedNumber:J

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 5

    .line 344
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;->returnedNumber:J

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method protected abstract initEntry()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$EntriesIterator;->next()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    move-result-object v0

    return-object v0
.end method

.method public abstract next()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
.end method

.method public remove()V
    .registers 2

    .line 356
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackIndex.MutableEntry (org.eclipse.jgit.internal.storage.file.PackIndex$MutableEntry)
.class public Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
.super Ljava/lang/Object;
.source "PackIndex.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackIndex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MutableEntry"
.end annotation


# instance fields
.field final idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

.field offset:J


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 295
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 296
    new-instance v0, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    return-void
.end method


# virtual methods
.method public cloneEntry()Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;
    .registers 4

    .line 323
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;-><init>()V

    .line 324
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->ensureId()V

    .line 325
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 326
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->offset:J

    iput-wide v1, v0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->offset:J

    return-object v0
.end method

.method ensureId()V
    .registers 1

    return-void
.end method

.method public getOffset()J
    .registers 3

    .line 306
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->offset:J

    return-wide v0
.end method

.method public name()Ljava/lang/String;
    .registers 2

    .line 311
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->ensureId()V

    .line 312
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 317
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->ensureId()V

    .line 318
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method
