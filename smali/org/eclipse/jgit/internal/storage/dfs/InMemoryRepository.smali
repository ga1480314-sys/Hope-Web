###### Class org.eclipse.jgit.internal.storage.dfs.InMemoryRepository (org.eclipse.jgit.internal.storage.dfs.InMemoryRepository)
.class public Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;
.source "InMemoryRepository.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;,
        Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;,
        Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;,
        Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;,
        Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;,
        Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;
    }
.end annotation


# static fields
.field static final packId:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private gitwebDescription:Ljava/lang/String;

.field private final objdb:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;

.field private final refdb:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->packId:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;)V
    .registers 3

    .line 51
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;->setRepositoryDescription(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;)V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;)V
    .registers 2

    .line 55
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;)V

    .line 56
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;

    .line 57
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;

    return-void
.end method


# virtual methods
.method public getGitwebDescription()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->gitwebDescription:Ljava/lang/String;

    return-object v0
.end method

.method public bridge synthetic getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;

    move-result-object v0

    return-object v0
.end method

.method public getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;
    .registers 2

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;

    return-object v0
.end method

.method public bridge synthetic getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;

    move-result-object v0

    return-object v0
.end method

.method public getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;
    .registers 2

    .line 69
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;

    return-object v0
.end method

.method public setGitwebDescription(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 94
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->gitwebDescription:Ljava/lang/String;

    return-void
.end method

.method public setPerformsAtomicTransactions(Z)V
    .registers 3

    .line 81
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;

    iput-boolean p1, v0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;->performsAtomicTransactions:Z

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.InMemoryRepository.Builder (org.eclipse.jgit.internal.storage.dfs.InMemoryRepository$Builder)
.class public Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;
.source "InMemoryRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder<",
        "Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;",
        "Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;->build()Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;

    move-result-object v0

    return-object v0
.end method

.method public build()Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Builder;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.InMemoryRepository.ByteArrayReadableChannel (org.eclipse.jgit.internal.storage.dfs.InMemoryRepository$ByteArrayReadableChannel)
.class Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;
.super Ljava/lang/Object;
.source "InMemoryRepository.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ByteArrayReadableChannel"
.end annotation


# instance fields
.field private final blockSize:I

.field private final data:[B

.field private open:Z

.field private position:I


# direct methods
.method constructor <init>([BI)V
    .registers 4

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 225
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->open:Z

    .line 228
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->data:[B

    .line 229
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->blockSize:I

    return-void
.end method


# virtual methods
.method public blockSize()I
    .registers 2

    .line 269
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->blockSize:I

    return v0
.end method

.method public close()V
    .registers 2

    const/4 v0, 0x0

    .line 244
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->open:Z

    return-void
.end method

.method public isOpen()Z
    .registers 2

    .line 249
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->open:Z

    return v0
.end method

.method public position()J
    .registers 3

    .line 254
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->position:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public position(J)V
    .registers 3

    long-to-int p1, p1

    .line 259
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->position:I

    return-void
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .registers 5

    .line 234
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->data:[B

    array-length v1, v1

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->position:I

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-nez v0, :cond_12

    const/4 p1, -0x1

    return p1

    .line 237
    :cond_12
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->data:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->position:I

    invoke-virtual {p1, v1, v2, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 238
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->position:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->position:I

    return v0
.end method

.method public setReadAheadBytes(I)V
    .registers 2

    return-void
.end method

.method public size()J
    .registers 3

    .line 264
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;->data:[B

    array-length v0, v0

    int-to-long v0, v0

    return-wide v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.InMemoryRepository.MemObjDatabase (org.eclipse.jgit.internal.storage.dfs.InMemoryRepository$MemObjDatabase)
.class public Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;
.source "InMemoryRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MemObjDatabase"
.end annotation


# instance fields
.field private blockSize:I

.field private packs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V
    .registers 3

    .line 103
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;)V

    .line 99
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;->packs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method protected declared-synchronized commitPackImpl(Ljava/util/Collection;Ljava/util/Collection;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 133
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;->packs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 134
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 135
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;->packs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-eqz p2, :cond_1e

    .line 137
    invoke-interface {v0, p2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 138
    :cond_1e
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;->packs:Ljava/util/List;

    .line 139
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;->clearCache()V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_25

    .line 140
    monitor-exit p0

    return-void

    :catchall_25
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected declared-synchronized listPacks()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 116
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;->packs:Ljava/util/List;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected newPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 6

    .line 121
    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;->packId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 122
    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;

    .line 123
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "pack-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 124
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    move-result-object v2

    .line 122
    invoke-direct {v1, v0, v2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)V

    return-object v1
.end method

.method protected openFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;

    .line 151
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;->get(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)[B

    move-result-object v0

    if-eqz v0, :cond_11

    .line 154
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;

    iget p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;->blockSize:I

    invoke-direct {p1, v0, p2}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$ByteArrayReadableChannel;-><init>([BI)V

    return-object p1

    .line 153
    :cond_11
    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected rollbackPack(Ljava/util/Collection;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public setReadableChannelBlockSizeForTest(I)V
    .registers 2

    .line 111
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;->blockSize:I

    return-void
.end method

.method protected writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;

    .line 161
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase$1;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase$1;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.InMemoryRepository.MemObjDatabase.AnonymousClass1 (org.eclipse.jgit.internal.storage.dfs.InMemoryRepository$MemObjDatabase$1)
.class Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase$1;
.super Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;
.source "InMemoryRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;

.field private final synthetic val$ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

.field private final synthetic val$memPack:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    .registers 4

    .line 161
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase$1;->this$1:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase$1;->val$memPack:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase$1;->val$ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;)V

    return-void
.end method


# virtual methods
.method public flush()V
    .registers 4

    .line 164
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase$1;->val$memPack:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase$1;->val$ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemObjDatabase$1;->getData()[B

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;->put(Lorg/eclipse/jgit/internal/storage/pack/PackExt;[B)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.InMemoryRepository.MemPack (org.eclipse.jgit.internal.storage.dfs.InMemoryRepository$MemPack)
.class Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
.source "InMemoryRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MemPack"
.end annotation


# instance fields
.field final fileMap:[[B


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)V
    .registers 4

    .line 174
    invoke-direct {p0, p2, p1, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)V

    .line 171
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->values()[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object p1

    array-length p1, p1

    new-array p1, p1, [[B

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;->fileMap:[[B

    return-void
.end method


# virtual methods
.method get(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)[B
    .registers 3

    .line 182
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;->fileMap:[[B

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getPosition()I

    move-result p1

    aget-object p1, v0, p1

    return-object p1
.end method

.method put(Lorg/eclipse/jgit/internal/storage/pack/PackExt;[B)V
    .registers 4

    .line 178
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemPack;->fileMap:[[B

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getPosition()I

    move-result p1

    aput-object p2, v0, p1

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.InMemoryRepository.MemRefDatabase (org.eclipse.jgit.internal.storage.dfs.InMemoryRepository$MemRefDatabase)
.class public Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;
.source "InMemoryRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "MemRefDatabase"
.end annotation


# instance fields
.field performsAtomicTransactions:Z

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;)V
    .registers 2

    .line 283
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;

    .line 284
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V

    const/4 p1, 0x1

    .line 280
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;->performsAtomicTransactions:Z

    return-void
.end method


# virtual methods
.method public getReftableConfig()Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;
    .registers 3

    .line 289
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;-><init>()V

    const/4 v1, 0x0

    .line 290
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->setAlignBlocks(Z)V

    .line 291
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->setIndexObjects(Z)V

    .line 292
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->fromConfig(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method public performsAtomicTransactions()Z
    .registers 2

    .line 298
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$MemRefDatabase;->performsAtomicTransactions:Z

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.InMemoryRepository.Out (org.eclipse.jgit.internal.storage.dfs.InMemoryRepository$Out)
.class abstract Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;
.source "InMemoryRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "Out"
.end annotation


# instance fields
.field private data:[B

.field private final dst:Ljava/io/ByteArrayOutputStream;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 186
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;-><init>()V

    .line 187
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;->dst:Ljava/io/ByteArrayOutputStream;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;)V
    .registers 2

    .line 186
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 217
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;->flush()V

    return-void
.end method

.method public abstract flush()V
.end method

.method getData()[B
    .registers 2

    .line 207
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;->data:[B

    if-nez v0, :cond_c

    .line 208
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;->dst:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;->data:[B

    .line 209
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;->data:[B

    return-object v0
.end method

.method public read(JLjava/nio/ByteBuffer;)I
    .registers 7

    .line 198
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;->getData()[B

    move-result-object v0

    .line 199
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    array-length v2, v0

    long-to-int p1, p1

    sub-int/2addr v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    if-nez p2, :cond_13

    const/4 p1, -0x1

    return p1

    .line 202
    :cond_13
    invoke-virtual {p3, v0, p1, p2}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    return p2
.end method

.method public write([BII)V
    .registers 5

    const/4 v0, 0x0

    .line 192
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;->data:[B

    .line 193
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/InMemoryRepository$Out;->dst:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    return-void
.end method
