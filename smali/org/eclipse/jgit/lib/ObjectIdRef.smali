###### Class org.eclipse.jgit.lib.ObjectIdRef (org.eclipse.jgit.lib.ObjectIdRef)
.class public abstract Lorg/eclipse/jgit/lib/ObjectIdRef;
.super Ljava/lang/Object;
.source "ObjectIdRef.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/Ref;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;,
        Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;,
        Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;
    }
.end annotation


# instance fields
.field private final name:Ljava/lang/String;

.field private final objectId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final storage:Lorg/eclipse/jgit/lib/Ref$Storage;

.field private final updateIndex:J


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V
    .registers 6
    .param p3    # Lorg/eclipse/jgit/lib/ObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 201
    iput-object p2, p0, Lorg/eclipse/jgit/lib/ObjectIdRef;->name:Ljava/lang/String;

    .line 202
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectIdRef;->storage:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 203
    iput-object p3, p0, Lorg/eclipse/jgit/lib/ObjectIdRef;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 204
    iput-wide p4, p0, Lorg/eclipse/jgit/lib/ObjectIdRef;->updateIndex:J

    return-void
.end method


# virtual methods
.method public getLeaf()Lorg/eclipse/jgit/lib/Ref;
    .registers 1

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 211
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdRef;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 238
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdRef;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;
    .registers 2

    .line 245
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdRef;->storage:Lorg/eclipse/jgit/lib/Ref$Storage;

    return-object v0
.end method

.method public getTarget()Lorg/eclipse/jgit/lib/Ref;
    .registers 1

    return-object p0
.end method

.method public getUpdateIndex()J
    .registers 5

    .line 254
    iget-wide v0, p0, Lorg/eclipse/jgit/lib/ObjectIdRef;->updateIndex:J

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_9

    return-wide v0

    .line 255
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public isSymbolic()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ref["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 266
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectIdRef;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3d

    .line 267
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 268
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectIdRef;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectId;->toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x28

    .line 269
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 270
    iget-wide v1, p0, Lorg/eclipse/jgit/lib/ObjectIdRef;->updateIndex:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")]"

    .line 271
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.lib.ObjectIdRef.PeeledNonTag (org.eclipse.jgit.lib.ObjectIdRef$PeeledNonTag)
.class public Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;
.super Lorg/eclipse/jgit/lib/ObjectIdRef;
.source "ObjectIdRef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectIdRef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PeeledNonTag"
.end annotation


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 10
    .param p3    # Lorg/eclipse/jgit/lib/ObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    const-wide/16 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 142
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectIdRef;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V
    .registers 6
    .param p3    # Lorg/eclipse/jgit/lib/ObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 161
    invoke-direct/range {p0 .. p5}, Lorg/eclipse/jgit/lib/ObjectIdRef;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V

    return-void
.end method


# virtual methods
.method public getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public isPeeled()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.lib.ObjectIdRef.PeeledTag (org.eclipse.jgit.lib.ObjectIdRef$PeeledTag)
.class public Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;
.super Lorg/eclipse/jgit/lib/ObjectIdRef;
.source "ObjectIdRef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectIdRef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PeeledTag"
.end annotation


# instance fields
.field private final peeledObjectId:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 11
    .param p3    # Lorg/eclipse/jgit/lib/ObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    const-wide/16 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 89
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectIdRef;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V

    .line 90
    iput-object p4, p0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;->peeledObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;J)V
    .registers 13
    .param p3    # Lorg/eclipse/jgit/lib/ObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p5

    .line 111
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectIdRef;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V

    .line 112
    iput-object p4, p0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;->peeledObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method


# virtual methods
.method public getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;->peeledObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public isPeeled()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.lib.ObjectIdRef.Unpeeled (org.eclipse.jgit.lib.ObjectIdRef$Unpeeled)
.class public Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;
.super Lorg/eclipse/jgit/lib/ObjectIdRef;
.source "ObjectIdRef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectIdRef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Unpeeled"
.end annotation


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 10
    .param p3    # Lorg/eclipse/jgit/lib/ObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    const-wide/16 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 37
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectIdRef;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V
    .registers 6
    .param p3    # Lorg/eclipse/jgit/lib/ObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 56
    invoke-direct/range {p0 .. p5}, Lorg/eclipse/jgit/lib/ObjectIdRef;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V

    return-void
.end method


# virtual methods
.method public getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public isPeeled()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
