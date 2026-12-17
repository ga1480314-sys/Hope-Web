###### Class org.eclipse.jgit.internal.storage.file.LocalObjectRepresentation (org.eclipse.jgit.internal.storage.file.LocalObjectRepresentation)
.class Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;
.super Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;
.source "LocalObjectRepresentation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$Delta;
    }
.end annotation


# instance fields
.field private baseId:Lorg/eclipse/jgit/lib/ObjectId;

.field private baseOffset:J

.field length:J

.field offset:J

.field pack:Lorg/eclipse/jgit/internal/storage/file/Pack;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;-><init>()V

    return-void
.end method

.method static newDelta(Lorg/eclipse/jgit/internal/storage/file/Pack;JJJ)Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;
    .registers 9

    .line 44
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$Delta;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$Delta;-><init>(Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$Delta;)V

    .line 45
    iput-object p0, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 46
    iput-wide p1, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->offset:J

    .line 47
    iput-wide p3, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->length:J

    .line 48
    iput-wide p5, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->baseOffset:J

    return-object v0
.end method

.method static newDelta(Lorg/eclipse/jgit/internal/storage/file/Pack;JJLorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;
    .registers 8

    .line 34
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$Delta;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$Delta;-><init>(Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$Delta;)V

    .line 35
    iput-object p0, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 36
    iput-wide p1, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->offset:J

    .line 37
    iput-wide p3, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->length:J

    .line 38
    iput-object p5, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->baseId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method static newWhole(Lorg/eclipse/jgit/internal/storage/file/Pack;JJ)Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;
    .registers 6

    .line 20
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$1;-><init>()V

    .line 26
    iput-object p0, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 27
    iput-wide p1, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->offset:J

    .line 28
    iput-wide p3, v0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->length:J

    return-object v0
.end method


# virtual methods
.method public getDeltaBase()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->baseId:Lorg/eclipse/jgit/lib/ObjectId;

    if-nez v0, :cond_17

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->getFormat()I

    move-result v0

    if-nez v0, :cond_17

    .line 73
    :try_start_a
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->baseOffset:J

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->findObjectForOffset(J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->baseId:Lorg/eclipse/jgit/lib/ObjectId;
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_14} :catch_15

    goto :goto_17

    :catch_15
    const/4 v0, 0x0

    return-object v0

    .line 78
    :cond_17
    :goto_17
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->baseId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getWeight()I
    .registers 5

    .line 65
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->length:J

    const-wide/32 v2, 0x7fffffff

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.LocalObjectRepresentation.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.LocalObjectRepresentation$1)
.class Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$1;
.super Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;
.source "LocalObjectRepresentation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->newWhole(Lorg/eclipse/jgit/internal/storage/file/Pack;JJ)Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;-><init>()V

    return-void
.end method


# virtual methods
.method public getFormat()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.LocalObjectRepresentation.Delta (org.eclipse.jgit.internal.storage.file.LocalObjectRepresentation$Delta)
.class final Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$Delta;
.super Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;
.source "LocalObjectRepresentation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Delta"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$Delta;)V
    .registers 2

    .line 81
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation$Delta;-><init>()V

    return-void
.end method


# virtual methods
.method public getFormat()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
