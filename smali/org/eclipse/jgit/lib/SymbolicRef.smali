###### Class org.eclipse.jgit.lib.SymbolicRef (org.eclipse.jgit.lib.SymbolicRef)
.class public Lorg/eclipse/jgit/lib/SymbolicRef;
.super Ljava/lang/Object;
.source "SymbolicRef.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/Ref;


# instance fields
.field private final name:Ljava/lang/String;

.field private final target:Lorg/eclipse/jgit/lib/Ref;

.field private final updateIndex:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V
    .registers 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lorg/eclipse/jgit/lib/SymbolicRef;->name:Ljava/lang/String;

    .line 40
    iput-object p2, p0, Lorg/eclipse/jgit/lib/SymbolicRef;->target:Lorg/eclipse/jgit/lib/Ref;

    const-wide/16 p1, -0x1

    .line 41
    iput-wide p1, p0, Lorg/eclipse/jgit/lib/SymbolicRef;->updateIndex:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;J)V
    .registers 5

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lorg/eclipse/jgit/lib/SymbolicRef;->name:Ljava/lang/String;

    .line 58
    iput-object p2, p0, Lorg/eclipse/jgit/lib/SymbolicRef;->target:Lorg/eclipse/jgit/lib/Ref;

    .line 59
    iput-wide p3, p0, Lorg/eclipse/jgit/lib/SymbolicRef;->updateIndex:J

    return-void
.end method


# virtual methods
.method public getLeaf()Lorg/eclipse/jgit/lib/Ref;
    .registers 3

    .line 79
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/SymbolicRef;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 80
    :goto_4
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v1

    if-nez v1, :cond_b

    return-object v0

    .line 81
    :cond_b
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    goto :goto_4
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/lib/SymbolicRef;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 96
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/SymbolicRef;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 110
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/SymbolicRef;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;
    .registers 2

    .line 103
    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    return-object v0
.end method

.method public getTarget()Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    .line 89
    iget-object v0, p0, Lorg/eclipse/jgit/lib/SymbolicRef;->target:Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method public getUpdateIndex()J
    .registers 5

    .line 125
    iget-wide v0, p0, Lorg/eclipse/jgit/lib/SymbolicRef;->updateIndex:J

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_9

    return-wide v0

    .line 126
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public isPeeled()Z
    .registers 2

    .line 116
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/SymbolicRef;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v0

    return v0
.end method

.method public isSymbolic()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SymbolicRef["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v1, p0

    .line 138
    :goto_8
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v2

    if-nez v2, :cond_39

    .line 143
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3d

    .line 144
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 145
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectId;->toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    .line 146
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    iget-wide v1, p0, Lorg/eclipse/jgit/lib/SymbolicRef;->updateIndex:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")]"

    .line 148
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 139
    :cond_39
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    .line 140
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    goto :goto_8
.end method
