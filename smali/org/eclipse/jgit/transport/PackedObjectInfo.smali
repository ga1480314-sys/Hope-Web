###### Class org.eclipse.jgit.transport.PackedObjectInfo (org.eclipse.jgit.transport.PackedObjectInfo)
.class public Lorg/eclipse/jgit/transport/PackedObjectInfo;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "PackedObjectInfo.java"


# instance fields
.field private crc:I

.field private offset:J

.field private sizeBeforeInflating:J

.field private type:I


# direct methods
.method constructor <init>(JILorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 5

    .line 36
    invoke-direct {p0, p4}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 p4, -0x1

    .line 30
    iput p4, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->type:I

    .line 37
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->offset:J

    .line 38
    iput p3, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->crc:I

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 48
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 p1, -0x1

    .line 30
    iput p1, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->type:I

    return-void
.end method


# virtual methods
.method public getCRC()I
    .registers 2

    .line 77
    iget v0, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->crc:I

    return v0
.end method

.method public getOffset()J
    .registers 3

    .line 58
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->offset:J

    return-wide v0
.end method

.method getSize()J
    .registers 3

    .line 119
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->sizeBeforeInflating:J

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 100
    iget v0, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->type:I

    return v0
.end method

.method public setCRC(I)V
    .registers 2

    .line 89
    iput p1, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->crc:I

    return-void
.end method

.method public setOffset(J)V
    .registers 3

    .line 68
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->offset:J

    return-void
.end method

.method setSize(J)V
    .registers 3

    .line 115
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->sizeBeforeInflating:J

    return-void
.end method

.method public setType(I)V
    .registers 2

    .line 111
    iput p1, p0, Lorg/eclipse/jgit/transport/PackedObjectInfo;->type:I

    return-void
.end method
