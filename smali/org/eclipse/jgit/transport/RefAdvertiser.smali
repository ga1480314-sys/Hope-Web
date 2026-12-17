###### Class org.eclipse.jgit.transport.RefAdvertiser (org.eclipse.jgit.transport.RefAdvertiser)
.class public abstract Lorg/eclipse/jgit/transport/RefAdvertiser;
.super Ljava/lang/Object;
.source "RefAdvertiser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;
    }
.end annotation


# instance fields
.field final capablities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private derefTags:Z

.field first:Z

.field private repository:Lorg/eclipse/jgit/lib/Repository;

.field private final sent:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private final symrefs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final tmpId:[C

.field private final tmpLine:Ljava/lang/StringBuilder;

.field private useProtocolV2:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    const/16 v0, 0x28

    new-array v0, v0, [C

    .line 136
    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpId:[C

    .line 138
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->capablities:Ljava/util/Set;

    .line 140
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->sent:Ljava/util/Set;

    const/4 v0, 0x1

    .line 146
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->first:Z

    .line 151
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->symrefs:Ljava/util/Map;

    return-void
.end method

.method private advertiseAny(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 363
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->sent:Ljava/util/Set;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 364
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseId(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    return-void
.end method

.method private advertiseAnyOnce(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->sent:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 358
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseAny(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    :cond_b
    return-void
.end method


# virtual methods
.method public addSymref(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 243
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->useProtocolV2:Z

    if-eqz v0, :cond_a

    .line 244
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->symrefs:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_26

    .line 246
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "symref"

    invoke-virtual {p0, p2, p1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;Ljava/lang/String;)V

    :goto_26
    return-void
.end method

.method public advertiseCapability(Ljava/lang/String;)V
    .registers 3

    .line 208
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->capablities:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public advertiseCapability(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    if-eqz p2, :cond_1e

    .line 222
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->capablities:Ljava/util/Set;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x3d

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1e
    return-void
.end method

.method public advertiseHave(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ".have"

    .line 343
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseAnyOnce(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    return-void
.end method

.method public advertiseId(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 384
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 385
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpId:[C

    iget-object v2, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0, v2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copyTo([CLjava/lang/StringBuilder;)V

    .line 386
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 387
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->first:Z

    if-eqz p1, :cond_4f

    .line 389
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->first:Z

    .line 390
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->capablities:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4f

    .line 391
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 392
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->capablities:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_32
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_3e

    .line 396
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4f

    .line 392
    :cond_3e
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 393
    iget-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 394
    iget-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_32

    .line 399
    :cond_4f
    :goto_4f
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 400
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->tmpLine:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->writeOne(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected abstract end()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public init(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 160
    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method

.method public isEmpty()Z
    .registers 2

    .line 352
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->first:Z

    return v0
.end method

.method public send(Ljava/util/Collection;)Ljava/util/Set;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 282
    invoke-static {p1}, Lorg/eclipse/jgit/lib/RefComparator;->sort(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_11

    .line 325
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->sent:Ljava/util/Set;

    return-object p1

    .line 282
    :cond_11
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    .line 285
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-nez v1, :cond_1e

    goto :goto_8

    .line 290
    :cond_1e
    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->useProtocolV2:Z

    if-eqz v2, :cond_ae

    .line 291
    iget-object v2, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->symrefs:Ljava/util/Map;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, ""

    if-eqz v2, :cond_4c

    .line 292
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, " symref-target:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 293
    iget-object v4, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->symrefs:Ljava/util/Map;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 292
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4d

    :cond_4c
    move-object v2, v3

    .line 296
    :goto_4d
    iget-boolean v4, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->derefTags:Z

    if-eqz v4, :cond_7c

    .line 297
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v4

    if-nez v4, :cond_63

    iget-object v4, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->repository:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v4, :cond_63

    .line 298
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v4

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/lib/RefDatabase;->peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 300
    :cond_63
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    if-eqz v4, :cond_7c

    .line 302
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, " peeled:"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 303
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 302
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 306
    :cond_7c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 307
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 306
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->writeOne(Ljava/lang/CharSequence;)V

    goto/16 :goto_8

    .line 311
    :cond_ae
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseAny(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 313
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->derefTags:Z

    if-nez v1, :cond_bb

    goto/16 :goto_8

    .line 316
    :cond_bb
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v1

    if-nez v1, :cond_cf

    .line 317
    iget-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->repository:Lorg/eclipse/jgit/lib/Repository;

    if-nez v1, :cond_c7

    goto/16 :goto_8

    .line 319
    :cond_c7
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/RefDatabase;->peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 322
    :cond_cf
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 323
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "^{}"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseAny(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto/16 :goto_8
.end method

.method public send(Ljava/util/Map;)Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 265
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->send(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public setDerefTags(Z)V
    .registers 2

    .line 188
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->derefTags:Z

    return-void
.end method

.method public setUseProtocolV2(Z)V
    .registers 2

    .line 170
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser;->useProtocolV2:Z

    return-void
.end method

.method protected abstract writeOne(Ljava/lang/CharSequence;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.RefAdvertiser.PacketLineOutRefAdvertiser (org.eclipse.jgit.transport.RefAdvertiser$PacketLineOutRefAdvertiser)
.class public Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;
.super Lorg/eclipse/jgit/transport/RefAdvertiser;
.source "RefAdvertiser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/RefAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PacketLineOutRefAdvertiser"
.end annotation


# instance fields
.field private binArr:[B

.field private binBuf:Ljava/nio/ByteBuffer;

.field private chArr:[C

.field private chBuf:Ljava/nio/CharBuffer;

.field private final pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

.field private final utf8:Ljava/nio/charset/CharsetEncoder;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/transport/PacketLineOut;)V
    .registers 4

    .line 61
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/RefAdvertiser;-><init>()V

    .line 46
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->utf8:Ljava/nio/charset/CharsetEncoder;

    const/16 v0, 0x100

    new-array v1, v0, [B

    .line 49
    iput-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binArr:[B

    .line 50
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binBuf:Ljava/nio/ByteBuffer;

    new-array v0, v0, [C

    .line 52
    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->chArr:[C

    .line 53
    invoke-static {v0}, Ljava/nio/CharBuffer;->wrap([C)Ljava/nio/CharBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->chBuf:Ljava/nio/CharBuffer;

    .line 62
    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    return-void
.end method

.method private append(I)V
    .registers 3

    .line 108
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_b

    .line 109
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->grow()V

    .line 111
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binBuf:Ljava/nio/ByteBuffer;

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private append(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 87
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 88
    iget-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->chArr:[C

    array-length v1, v1

    if-le v0, v1, :cond_15

    add-int/lit16 v1, v0, 0x100

    .line 89
    new-array v1, v1, [C

    iput-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->chArr:[C

    .line 90
    invoke-static {v1}, Ljava/nio/CharBuffer;->wrap([C)Ljava/nio/CharBuffer;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->chBuf:Ljava/nio/CharBuffer;

    .line 92
    :cond_15
    iget-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->chArr:[C

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v1, v2}, Ljava/lang/String;->getChars(II[CI)V

    .line 93
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->chBuf:Ljava/nio/CharBuffer;

    invoke-virtual {p1, v2}, Ljava/nio/CharBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    .line 94
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->utf8:Ljava/nio/charset/CharsetEncoder;

    invoke-virtual {p1}, Ljava/nio/charset/CharsetEncoder;->reset()Ljava/nio/charset/CharsetEncoder;

    .line 96
    :goto_29
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->utf8:Ljava/nio/charset/CharsetEncoder;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->chBuf:Ljava/nio/CharBuffer;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binBuf:Ljava/nio/ByteBuffer;

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v1, v2}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object p1

    .line 97
    invoke-virtual {p1}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 98
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->grow()V

    goto :goto_29

    .line 99
    :cond_3e
    invoke-virtual {p1}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v0

    if-eqz v0, :cond_45

    return-void

    .line 102
    :cond_45
    invoke-virtual {p1}, Ljava/nio/charset/CoderResult;->throwException()V

    goto :goto_29
.end method

.method private grow()V
    .registers 5

    .line 115
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 116
    iget-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binArr:[B

    array-length v2, v1

    shl-int/lit8 v2, v2, 0x1

    new-array v2, v2, [B

    const/4 v3, 0x0

    .line 117
    invoke-static {v1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 118
    iput-object v2, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binArr:[B

    .line 119
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binBuf:Ljava/nio/ByteBuffer;

    .line 120
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method


# virtual methods
.method public advertiseId(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binArr:[B

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copyTo([BI)V

    .line 69
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binArr:[B

    const/16 v0, 0x28

    const/16 v2, 0x20

    aput-byte v2, p1, v0

    .line 70
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binBuf:Ljava/nio/ByteBuffer;

    const/16 v0, 0x29

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 71
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->append(Ljava/lang/String;)V

    .line 72
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->first:Z

    if-eqz p1, :cond_43

    .line 73
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->first:Z

    .line 74
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->capablities:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_43

    .line 75
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->append(I)V

    .line 76
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->capablities:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_36

    goto :goto_43

    :cond_36
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 77
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->append(I)V

    .line 78
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->append(Ljava/lang/String;)V

    goto :goto_2f

    :cond_43
    :goto_43
    const/16 p1, 0xa

    .line 82
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->append(I)V

    .line 83
    iget-object p1, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binArr:[B

    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->binBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p1, p2, v1, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->writePacket([BII)V

    return-void
.end method

.method protected end()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    return-void
.end method

.method protected writeOne(Ljava/lang/CharSequence;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    return-void
.end method
