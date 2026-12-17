###### Class org.eclipse.jgit.internal.storage.pack.ObjectToPack (org.eclipse.jgit.internal.storage.pack.ObjectToPack)
.class public Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;
.super Lorg/eclipse/jgit/transport/PackedObjectInfo;
.source "ObjectToPack.java"


# static fields
.field private static final ATTEMPT_DELTA_MASK:I = 0x3

.field private static final DELTA_ATTEMPTED:I = 0x2

.field private static final DELTA_SHIFT:I = 0xc

.field private static final DO_NOT_DELTA:I = 0x4

.field private static final EDGE:I = 0x8

.field private static final EXT_MASK:I = 0xf

.field private static final EXT_SHIFT:I = 0x8

.field private static final NON_DELTA_MASK:I = 0xfff

.field private static final NON_EXT_MASK:I = -0xf01

.field private static final REUSE_AS_IS:I = 0x1

.field private static final TYPE_SHIFT:I = 0x5


# instance fields
.field private cachedDelta:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

.field private deltaBase:Lorg/eclipse/jgit/lib/ObjectId;

.field private flags:I

.field private pathHash:I


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V
    .registers 3

    .line 74
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    shl-int/lit8 p1, p2, 0x5

    .line 75
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    return-void
.end method


# virtual methods
.method final clearChainLength()V
    .registers 2

    .line 182
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    and-int/lit16 v0, v0, 0xfff

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    return-void
.end method

.method final clearDeltaBase()V
    .registers 3

    const/4 v0, 0x0

    .line 131
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->deltaBase:Lorg/eclipse/jgit/lib/ObjectId;

    .line 133
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->cachedDelta:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    if-eqz v1, :cond_11

    .line 134
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;->clear()V

    .line 135
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->cachedDelta:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;->enqueue()Z

    .line 136
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->cachedDelta:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    :cond_11
    return-void
.end method

.method protected final clearExtendedFlag(I)V
    .registers 3

    .line 293
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    and-int/lit8 p1, p1, 0xf

    shl-int/lit8 p1, p1, 0x8

    not-int p1, p1

    and-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    return-void
.end method

.method protected clearReuseAsIs()V
    .registers 2

    .line 216
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    return-void
.end method

.method final doNotAttemptDelta()Z
    .registers 3

    .line 237
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    const/4 v1, 0x3

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method final getCachedSize()I
    .registers 2

    .line 337
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->pathHash:I

    return v0
.end method

.method final getChainLength()I
    .registers 2

    .line 174
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaDepth()I

    move-result v0

    return v0
.end method

.method public final getDeltaBase()Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;
    .registers 3

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->deltaBase:Lorg/eclipse/jgit/lib/ObjectId;

    instance-of v1, v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    if-eqz v1, :cond_9

    .line 101
    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getDeltaBaseId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 87
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->deltaBase:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method final getDeltaDepth()I
    .registers 2

    .line 166
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    ushr-int/lit8 v0, v0, 0xc

    return v0
.end method

.method protected final getExtendedFlags()I
    .registers 2

    .line 253
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    ushr-int/lit8 v0, v0, 0x8

    and-int/lit8 v0, v0, 0xf

    return v0
.end method

.method final getFormat()I
    .registers 2

    .line 311
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isReuseAsIs()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 312
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDeltaRepresentation()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x2

    return v0
.end method

.method final getPathHash()I
    .registers 2

    .line 329
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->pathHash:I

    return v0
.end method

.method public final getType()I
    .registers 2

    .line 162
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    shr-int/lit8 v0, v0, 0x5

    and-int/lit8 v0, v0, 0x7

    return v0
.end method

.method final getWeight()I
    .registers 2

    .line 321
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getCRC()I

    move-result v0

    return v0
.end method

.method public final isDeltaRepresentation()Z
    .registers 2

    .line 146
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->deltaBase:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method final isDoNotDelta()Z
    .registers 2

    .line 220
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method final isEdge()Z
    .registers 2

    .line 228
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method protected final isExtendedFlag(I)Z
    .registers 3

    .line 267
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    shl-int/lit8 p1, p1, 0x8

    and-int/2addr p1, v0

    if-eqz p1, :cond_9

    const/4 p1, 0x1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public final isReuseAsIs()Z
    .registers 3

    .line 201
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    return v1

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public final isWritten()Z
    .registers 5

    const-wide/16 v0, 0x1

    .line 156
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getOffset()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method final markWantWrite()V
    .registers 3

    const-wide/16 v0, 0x1

    .line 190
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setOffset(J)V

    return-void
.end method

.method final popCachedDelta()Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;
    .registers 3

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->cachedDelta:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    if-eqz v0, :cond_7

    const/4 v1, 0x0

    .line 126
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->cachedDelta:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    :cond_7
    return-object v0
.end method

.method public select(Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;)V
    .registers 2

    return-void
.end method

.method final setCachedDelta(Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;)V
    .registers 2

    .line 120
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->cachedDelta:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    return-void
.end method

.method final setCachedSize(I)V
    .registers 2

    .line 341
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->pathHash:I

    return-void
.end method

.method final setChainLength(I)V
    .registers 2

    .line 178
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setDeltaDepth(I)V

    return-void
.end method

.method final setDeltaAttempted(Z)V
    .registers 2

    if-eqz p1, :cond_9

    .line 242
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    goto :goto_f

    .line 244
    :cond_9
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    and-int/lit8 p1, p1, -0x3

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    :goto_f
    return-void
.end method

.method final setDeltaBase(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 2

    .line 116
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->deltaBase:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method final setDeltaDepth(I)V
    .registers 3

    shl-int/lit8 p1, p1, 0xc

    .line 170
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    and-int/lit16 v0, v0, 0xfff

    or-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    return-void
.end method

.method final setDoNotDelta()V
    .registers 2

    .line 224
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    return-void
.end method

.method final setEdge()V
    .registers 2

    .line 232
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    return-void
.end method

.method protected final setExtendedFlag(I)V
    .registers 3

    .line 280
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    and-int/lit8 p1, p1, 0xf

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    return-void
.end method

.method protected final setExtendedFlags(I)V
    .registers 3

    and-int/lit8 p1, p1, 0xf

    shl-int/lit8 p1, p1, 0x8

    .line 307
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    and-int/lit16 v0, v0, -0xf01

    or-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    return-void
.end method

.method final setPathHash(I)V
    .registers 2

    .line 333
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->pathHash:I

    return-void
.end method

.method final setReuseAsIs()V
    .registers 2

    .line 205
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->flags:I

    return-void
.end method

.method final setWeight(I)V
    .registers 2

    .line 325
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setCRC(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 364
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ObjectToPack["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 366
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getType()I

    move-result v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    .line 367
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 369
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->wantWrite()Z

    move-result v1

    if-eqz v1, :cond_29

    const-string v1, " wantWrite"

    .line 370
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    :cond_29
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isReuseAsIs()Z

    move-result v1

    if-eqz v1, :cond_34

    const-string v1, " reuseAsIs"

    .line 372
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 373
    :cond_34
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDoNotDelta()Z

    move-result v1

    if-eqz v1, :cond_3f

    const-string v1, " doNotDelta"

    .line 374
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    :cond_3f
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v1

    if-eqz v1, :cond_4a

    const-string v1, " edge"

    .line 376
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    :cond_4a
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaDepth()I

    move-result v1

    if-lez v1, :cond_5d

    const-string v1, " depth="

    .line 378
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaDepth()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 379
    :cond_5d
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDeltaRepresentation()Z

    move-result v1

    if-eqz v1, :cond_8c

    .line 380
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaBase()Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    move-result-object v1

    if-eqz v1, :cond_7b

    const-string v1, " base=inpack:"

    .line 381
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaBase()Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8c

    :cond_7b
    const-string v1, " base=edge:"

    .line 383
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaBaseId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 385
    :cond_8c
    :goto_8c
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isWritten()Z

    move-result v1

    if-eqz v1, :cond_9f

    const-string v1, " offset="

    .line 386
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getOffset()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    :cond_9f
    const-string v1, "]"

    .line 387
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method final wantWrite()Z
    .registers 5

    .line 186
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getOffset()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method
