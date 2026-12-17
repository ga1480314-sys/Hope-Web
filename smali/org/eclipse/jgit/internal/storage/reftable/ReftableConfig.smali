###### Class org.eclipse.jgit.internal.storage.reftable.ReftableConfig (org.eclipse.jgit.internal.storage.reftable.ReftableConfig)
.class public Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;
.super Ljava/lang/Object;
.source "ReftableConfig.java"


# instance fields
.field private alignBlocks:Z

.field private indexObjects:Z

.field private logBlockSize:I

.field private maxIndexLevels:I

.field private refBlockSize:I

.field private restartInterval:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1000

    .line 22
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->refBlockSize:I

    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->alignBlocks:Z

    .line 27
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->indexObjects:Z

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)V
    .registers 3

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1000

    .line 22
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->refBlockSize:I

    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->alignBlocks:Z

    .line 27
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->indexObjects:Z

    .line 67
    iget v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->refBlockSize:I

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->refBlockSize:I

    .line 68
    iget v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->logBlockSize:I

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->logBlockSize:I

    .line 69
    iget v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->restartInterval:I

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->restartInterval:I

    .line 70
    iget v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->maxIndexLevels:I

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->maxIndexLevels:I

    .line 71
    iget-boolean v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->alignBlocks:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->alignBlocks:Z

    .line 72
    iget-boolean p1, p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->indexObjects:Z

    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->indexObjects:Z

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 3

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1000

    .line 22
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->refBlockSize:I

    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->alignBlocks:Z

    .line 27
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->indexObjects:Z

    .line 57
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->fromConfig(Lorg/eclipse/jgit/lib/Config;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1000

    .line 22
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->refBlockSize:I

    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->alignBlocks:Z

    .line 27
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->indexObjects:Z

    .line 44
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->fromConfig(Lorg/eclipse/jgit/lib/Config;)V

    return-void
.end method


# virtual methods
.method public fromConfig(Lorg/eclipse/jgit/lib/Config;)V
    .registers 5

    const-string v0, "blockSize"

    .line 217
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->refBlockSize:I

    const-string v2, "reftable"

    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->refBlockSize:I

    const-string v0, "logBlockSize"

    .line 218
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->logBlockSize:I

    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->logBlockSize:I

    const-string v0, "restartInterval"

    .line 219
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->restartInterval:I

    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->restartInterval:I

    const-string v0, "indexLevels"

    .line 220
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->maxIndexLevels:I

    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->maxIndexLevels:I

    const-string v0, "alignBlocks"

    .line 221
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->alignBlocks:Z

    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->alignBlocks:Z

    const-string v0, "indexObjects"

    .line 222
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->indexObjects:Z

    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->indexObjects:Z

    return-void
.end method

.method public getLogBlockSize()I
    .registers 2

    .line 104
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->logBlockSize:I

    return v0
.end method

.method public getMaxIndexLevels()I
    .registers 2

    .line 148
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->maxIndexLevels:I

    return v0
.end method

.method public getRefBlockSize()I
    .registers 2

    .line 81
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->refBlockSize:I

    return v0
.end method

.method public getRestartInterval()I
    .registers 2

    .line 127
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->restartInterval:I

    return v0
.end method

.method public isAlignBlocks()Z
    .registers 2

    .line 169
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->alignBlocks:Z

    return v0
.end method

.method public isIndexObjects()Z
    .registers 2

    .line 191
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->indexObjects:Z

    return v0
.end method

.method public setAlignBlocks(Z)V
    .registers 2

    .line 182
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->alignBlocks:Z

    return-void
.end method

.method public setIndexObjects(Z)V
    .registers 2

    .line 204
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->indexObjects:Z

    return-void
.end method

.method public setLogBlockSize(I)V
    .registers 3

    const v0, 0xffffff

    if-gt p1, v0, :cond_d

    const/4 v0, 0x0

    .line 118
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->logBlockSize:I

    return-void

    .line 116
    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public setMaxIndexLevels(I)V
    .registers 3

    const/4 v0, 0x0

    .line 160
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->maxIndexLevels:I

    return-void
.end method

.method public setRefBlockSize(I)V
    .registers 3

    const v0, 0xffffff

    if-gt p1, v0, :cond_d

    const/4 v0, 0x0

    .line 94
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->refBlockSize:I

    return-void

    .line 92
    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public setRestartInterval(I)V
    .registers 3

    const/4 v0, 0x0

    .line 139
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->restartInterval:I

    return-void
.end method
