###### Class org.eclipse.jgit.internal.storage.pack.StoredObjectRepresentation (org.eclipse.jgit.internal.storage.pack.StoredObjectRepresentation)
.class public Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;
.super Ljava/lang/Object;
.source "StoredObjectRepresentation.java"


# static fields
.field public static final FORMAT_OTHER:I = 0x2

.field public static final PACK_DELTA:I = 0x0

.field public static final PACK_WHOLE:I = 0x1

.field public static final WEIGHT_UNKNOWN:I = 0x7fffffff


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDeltaBase()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getFormat()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

.method public getWeight()I
    .registers 2

    const v0, 0x7fffffff

    return v0
.end method

.method public wasDeltaAttempted()Z
    .registers 3

    .line 76
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;->getFormat()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_b

    if-eq v0, v1, :cond_b

    const/4 v0, 0x0

    return v0

    :cond_b
    return v1
.end method
