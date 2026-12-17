###### Class org.eclipse.jgit.lib.RefUpdate (org.eclipse.jgit.lib.RefUpdate)
.class public abstract Lorg/eclipse/jgit/lib/RefUpdate;
.super Ljava/lang/Object;
.source "RefUpdate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/RefUpdate$Result;,
        Lorg/eclipse/jgit/lib/RefUpdate$Store;
    }
.end annotation


# instance fields
.field private checkConflicting:Z

.field private detachingSymbolicRef:Z

.field private expValue:Lorg/eclipse/jgit/lib/ObjectId;

.field private force:Z

.field private forceRefLog:Z

.field private newValue:Lorg/eclipse/jgit/lib/ObjectId;

.field private oldValue:Lorg/eclipse/jgit/lib/ObjectId;

.field private pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

.field private final ref:Lorg/eclipse/jgit/lib/Ref;

.field private refLogIdent:Lorg/eclipse/jgit/lib/PersonIdent;

.field private refLogIncludeResult:Z

.field private refLogMessage:Ljava/lang/String;

.field private result:Lorg/eclipse/jgit/lib/RefUpdate$Result;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Ref;)V
    .registers 3

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 169
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const/4 v0, 0x1

    .line 187
    iput-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->checkConflicting:Z

    .line 199
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->ref:Lorg/eclipse/jgit/lib/Ref;

    .line 200
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->oldValue:Lorg/eclipse/jgit/lib/ObjectId;

    const-string p1, ""

    .line 201
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogMessage:Ljava/lang/String;

    return-void
.end method

.method private requireCanDoUpdate()V
    .registers 3

    .line 534
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->newValue:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v0, :cond_5

    return-void

    .line 535
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->aNewObjectIdIsRequired:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static safeParseNew(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_12

    .line 774
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_12

    .line 777
    :cond_d
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p0

    return-object p0

    :cond_12
    :goto_12
    const/4 p0, 0x0

    return-object p0
.end method

.method private static safeParseOld(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    .line 783
    :try_start_3
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0
    :try_end_7
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_3 .. :try_end_7} :catch_8

    nop

    :catch_8
    :cond_8
    return-object v0
.end method

.method private updateImpl(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/RefUpdate$Store;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 710
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->oldValue:Lorg/eclipse/jgit/lib/ObjectId;

    if-nez v0, :cond_19

    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->checkConflicting:Z

    if-eqz v0, :cond_19

    .line 711
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->isNameConflicting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 712
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 718
    :cond_19
    :try_start_19
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->detachingSymbolicRef:Z

    if-eqz v0, :cond_1f

    const/4 v0, 0x0

    goto :goto_20

    :cond_1f
    const/4 v0, 0x1

    :goto_20
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->tryLock(Z)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 719
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_28
    .catchall {:try_start_19 .. :try_end_28} :catchall_ab

    .line 756
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    .line 721
    :cond_2c
    :try_start_2c
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->expValue:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v0, :cond_47

    .line 723
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->oldValue:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v0, :cond_35

    goto :goto_39

    :cond_35
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 724
    :goto_39
    iget-object v1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->expValue:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_47

    .line 725
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_43
    .catchall {:try_start_2c .. :try_end_43} :catchall_ab

    .line 756
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    .line 729
    :cond_47
    :try_start_47
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->newValue:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->safeParseNew(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0
    :try_end_4d
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_47 .. :try_end_4d} :catch_a5
    .catchall {:try_start_47 .. :try_end_4d} :catchall_ab

    .line 734
    :try_start_4d
    iget-object v1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->oldValue:Lorg/eclipse/jgit/lib/ObjectId;

    if-nez v1, :cond_5b

    .line 735
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/RefUpdate$Store;->execute(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1
    :try_end_57
    .catchall {:try_start_4d .. :try_end_57} :catchall_ab

    .line 756
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    .line 738
    :cond_5b
    :try_start_5b
    invoke-static {p1, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->safeParseOld(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    .line 739
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/References;->isSameObject(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_73

    .line 740
    iget-boolean v2, p0, Lorg/eclipse/jgit/lib/RefUpdate;->detachingSymbolicRef:Z

    if-nez v2, :cond_73

    .line 741
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/RefUpdate$Store;->execute(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1
    :try_end_6f
    .catchall {:try_start_5b .. :try_end_6f} :catchall_ab

    .line 756
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    .line 744
    :cond_73
    :try_start_73
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->isForceUpdate()Z

    move-result v2

    if-eqz v2, :cond_83

    .line 745
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/RefUpdate$Store;->execute(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1
    :try_end_7f
    .catchall {:try_start_73 .. :try_end_7f} :catchall_ab

    .line 756
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    .line 748
    :cond_83
    :try_start_83
    instance-of v2, v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v2, :cond_9f

    instance-of v2, v1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v2, :cond_9f

    .line 749
    check-cast v1, Lorg/eclipse/jgit/revwalk/RevCommit;

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p1, v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result p1

    if-eqz p1, :cond_9f

    .line 750
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FAST_FORWARD:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/RefUpdate$Store;->execute(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1
    :try_end_9b
    .catchall {:try_start_83 .. :try_end_9b} :catchall_ab

    .line 756
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    .line 754
    :cond_9f
    :try_start_9f
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_a1
    .catchall {:try_start_9f .. :try_end_a1} :catchall_ab

    .line 756
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    .line 731
    :catch_a5
    :try_start_a5
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_a7
    .catchall {:try_start_a5 .. :try_end_a7} :catchall_ab

    .line 756
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    :catchall_ab
    move-exception p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    .line 757
    throw p1
.end method


# virtual methods
.method public delete()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 617
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_1b

    const/4 v2, 0x0

    .line 618
    :try_start_b
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 619
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->delete(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v2
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_16

    .line 620
    :try_start_12
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v2

    :catchall_16
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_1b
    .catchall {:try_start_12 .. :try_end_1b} :catchall_1b

    :catchall_1b
    move-exception v1

    if-eqz v0, :cond_24

    if-eq v0, v1, :cond_25

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_25

    :cond_24
    move-object v0, v1

    :cond_25
    :goto_25
    throw v0
.end method

.method public delete(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 633
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->detachingSymbolicRef:Z

    if-eqz v0, :cond_d

    .line 634
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_19

    .line 635
    :cond_d
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_19
    const-string v1, "refs/heads/"

    .line 636
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v1

    if-nez v1, :cond_51

    .line 638
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v1

    const-string v2, "HEAD"

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/RefDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    :cond_35
    if-eqz v1, :cond_51

    .line 639
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v2

    if-nez v2, :cond_3e

    goto :goto_51

    .line 640
    :cond_3e
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    .line 641
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 642
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 647
    :cond_51
    :goto_51
    :try_start_51
    new-instance v0, Lorg/eclipse/jgit/lib/RefUpdate$2;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/RefUpdate$2;-><init>(Lorg/eclipse/jgit/lib/RefUpdate;)V

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->updateImpl(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/RefUpdate$Store;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_5c} :catch_5d

    return-object p1

    :catch_5d
    move-exception p1

    .line 654
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 655
    throw p1
.end method

.method public disableRefLog()V
    .registers 2

    const/4 v0, 0x0

    .line 448
    iput-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogMessage:Ljava/lang/String;

    const/4 v0, 0x0

    .line 449
    iput-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogIncludeResult:Z

    return-void
.end method

.method protected abstract doDelete(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract doLink(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract doUpdate(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 549
    iput-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->force:Z

    .line 550
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->update()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    return-object v0
.end method

.method public getExpectedOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 335
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->expValue:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 277
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 295
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->newValue:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 484
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->oldValue:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method protected getPushCertificate()Lorg/eclipse/jgit/transport/PushCertificate;
    .registers 2

    .line 519
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

    return-object v0
.end method

.method public getRef()Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    .line 286
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method protected abstract getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;
.end method

.method public getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 377
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogIdent:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object v0
.end method

.method public getRefLogMessage()Ljava/lang/String;
    .registers 2

    .line 403
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogMessage:Ljava/lang/String;

    return-object v0
.end method

.method protected abstract getRepository()Lorg/eclipse/jgit/lib/Repository;
.end method

.method public getResult()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 2

    .line 530
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0
.end method

.method public isDetachingSymbolicRef()Z
    .registers 2

    .line 312
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->detachingSymbolicRef:Z

    return v0
.end method

.method protected isForceRefLog()Z
    .registers 2

    .line 469
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->forceRefLog:Z

    return v0
.end method

.method public isForceUpdate()Z
    .registers 2

    .line 358
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->force:Z

    return v0
.end method

.method protected isRefLogIncludingResult()Z
    .registers 2

    .line 412
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogIncludeResult:Z

    return v0
.end method

.method public link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "refs/"

    .line 673
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_90

    .line 675
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->checkConflicting:Z

    if-eqz v0, :cond_1e

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->isNameConflicting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 676
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 678
    :cond_1e
    :try_start_1e
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->tryLock(Z)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 679
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_26} :catch_86
    .catchall {:try_start_1e .. :try_end_26} :catchall_84

    .line 700
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    .line 681
    :cond_2a
    :try_start_2a
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_54

    .line 682
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v1

    if-eqz v1, :cond_54

    .line 683
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    .line 684
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_54

    .line 685
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_50} :catch_86
    .catchall {:try_start_2a .. :try_end_50} :catchall_84

    .line 700
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    :cond_54
    if-eqz v0, :cond_63

    .line 688
    :try_start_56
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_63

    .line 689
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setOldObjectId(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 691
    :cond_63
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_7a

    .line 692
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_7a

    .line 693
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 695
    :cond_7a
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->doLink(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_80
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_80} :catch_86
    .catchall {:try_start_56 .. :try_end_80} :catchall_84

    .line 700
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    return-object p1

    :catchall_84
    move-exception p1

    goto :goto_8c

    :catch_86
    move-exception p1

    .line 697
    :try_start_87
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 698
    throw p1
    :try_end_8c
    .catchall {:try_start_87 .. :try_end_8c} :catchall_84

    .line 700
    :goto_8c
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->unlock()V

    .line 701
    throw p1

    .line 674
    :cond_90
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->illegalArgumentNotA:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setCheckConflicting(Z)V
    .registers 2

    .line 769
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->checkConflicting:Z

    return-void
.end method

.method public setDetachingSymbolicRef()V
    .registers 2

    const/4 v0, 0x1

    .line 302
    iput-boolean v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->detachingSymbolicRef:Z

    return-void
.end method

.method public setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    if-eqz p1, :cond_7

    .line 349
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->expValue:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method public setForceRefLog(Z)V
    .registers 2

    .line 459
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->forceRefLog:Z

    return-void
.end method

.method public setForceUpdate(Z)V
    .registers 2

    .line 368
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->force:Z

    return-void
.end method

.method public setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 322
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->newValue:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method protected setOldObjectId(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 2

    .line 494
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->oldValue:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method public setPushCertificate(Lorg/eclipse/jgit/transport/PushCertificate;)V
    .registers 2

    .line 507
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

    return-void
.end method

.method public setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V
    .registers 2

    .line 393
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogIdent:Lorg/eclipse/jgit/lib/PersonIdent;

    return-void
.end method

.method public setRefLogMessage(Ljava/lang/String;Z)V
    .registers 3

    if-nez p1, :cond_8

    if-nez p2, :cond_8

    .line 434
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->disableRefLog()V

    goto :goto_18

    :cond_8
    if-nez p1, :cond_14

    if-eqz p2, :cond_14

    const-string p1, ""

    .line 436
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogMessage:Ljava/lang/String;

    const/4 p1, 0x1

    .line 437
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogIncludeResult:Z

    goto :goto_18

    .line 439
    :cond_14
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogMessage:Ljava/lang/String;

    .line 440
    iput-boolean p2, p0, Lorg/eclipse/jgit/lib/RefUpdate;->refLogIncludeResult:Z

    :goto_18
    return-void
.end method

.method protected abstract tryLock(Z)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract unlock()V
.end method

.method public update()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 569
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_1b

    const/4 v2, 0x0

    .line 570
    :try_start_b
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 571
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v2
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_16

    .line 572
    :try_start_12
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v2

    :catchall_16
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_1b
    .catchall {:try_start_12 .. :try_end_1b} :catchall_1b

    :catchall_1b
    move-exception v1

    if-eqz v0, :cond_24

    if-eq v0, v1, :cond_25

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_25

    :cond_24
    move-object v0, v1

    :cond_25
    :goto_25
    throw v0
.end method

.method public update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 588
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->requireCanDoUpdate()V

    .line 590
    :try_start_3
    new-instance v0, Lorg/eclipse/jgit/lib/RefUpdate$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/RefUpdate$1;-><init>(Lorg/eclipse/jgit/lib/RefUpdate;)V

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->updateImpl(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/RefUpdate$Store;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_e} :catch_f

    return-object p1

    :catch_f
    move-exception p1

    .line 599
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 600
    throw p1
.end method

###### Class org.eclipse.jgit.lib.RefUpdate.AnonymousClass1 (org.eclipse.jgit.lib.RefUpdate$1)
.class Lorg/eclipse/jgit/lib/RefUpdate$1;
.super Lorg/eclipse/jgit/lib/RefUpdate$Store;
.source "RefUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/lib/RefUpdate;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/RefUpdate;)V
    .registers 2

    .line 590
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate$1;->this$0:Lorg/eclipse/jgit/lib/RefUpdate;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/RefUpdate$Store;-><init>(Lorg/eclipse/jgit/lib/RefUpdate$Store;)V

    return-void
.end method


# virtual methods
.method execute(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 593
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-ne p1, v0, :cond_5

    return-object p1

    .line 595
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate$1;->this$0:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->doUpdate(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.lib.RefUpdate.AnonymousClass2 (org.eclipse.jgit.lib.RefUpdate$2)
.class Lorg/eclipse/jgit/lib/RefUpdate$2;
.super Lorg/eclipse/jgit/lib/RefUpdate$Store;
.source "RefUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/lib/RefUpdate;->delete(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/lib/RefUpdate;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/RefUpdate;)V
    .registers 2

    .line 647
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefUpdate$2;->this$0:Lorg/eclipse/jgit/lib/RefUpdate;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/RefUpdate$Store;-><init>(Lorg/eclipse/jgit/lib/RefUpdate$Store;)V

    return-void
.end method


# virtual methods
.method execute(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 650
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefUpdate$2;->this$0:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->doDelete(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.lib.RefUpdate.Result (org.eclipse.jgit.lib.RefUpdate$Result)
.class public final enum Lorg/eclipse/jgit/lib/RefUpdate$Result;
.super Ljava/lang/Enum;
.source "RefUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RefUpdate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Result"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/RefUpdate$Result;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum FAST_FORWARD:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum NOT_ATTEMPTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum REJECTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum REJECTED_OTHER_REASON:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field public static final enum RENAMED:Lorg/eclipse/jgit/lib/RefUpdate$Result;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 37
    new-instance v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v1, "NOT_ATTEMPTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 38
    sput-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 40
    new-instance v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v3, "LOCK_FAILURE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 48
    sput-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 50
    new-instance v3, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v5, "NO_CHANGE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 56
    sput-object v3, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 58
    new-instance v5, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v7, "NEW"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 64
    sput-object v5, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 66
    new-instance v7, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v9, "FORCED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 74
    sput-object v7, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 76
    new-instance v9, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v11, "FAST_FORWARD"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 82
    sput-object v9, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FAST_FORWARD:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 84
    new-instance v11, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v13, "REJECTED"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 96
    sput-object v11, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 98
    new-instance v13, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v15, "REJECTED_CURRENT_BRANCH"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 103
    sput-object v13, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 105
    new-instance v15, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v14, "IO_FAILURE"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 114
    sput-object v15, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 116
    new-instance v14, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v12, "RENAMED"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 120
    sput-object v14, Lorg/eclipse/jgit/lib/RefUpdate$Result;->RENAMED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 122
    new-instance v12, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v10, "REJECTED_MISSING_OBJECT"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 131
    sput-object v12, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 133
    new-instance v10, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const-string v8, "REJECTED_OTHER_REASON"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6}, Lorg/eclipse/jgit/lib/RefUpdate$Result;-><init>(Ljava/lang/String;I)V

    .line 138
    sput-object v10, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const/16 v8, 0xc

    new-array v8, v8, [Lorg/eclipse/jgit/lib/RefUpdate$Result;

    aput-object v0, v8, v2

    aput-object v1, v8, v4

    const/4 v0, 0x2

    aput-object v3, v8, v0

    const/4 v0, 0x3

    aput-object v5, v8, v0

    const/4 v0, 0x4

    aput-object v7, v8, v0

    const/4 v0, 0x5

    aput-object v9, v8, v0

    const/4 v0, 0x6

    aput-object v11, v8, v0

    const/4 v0, 0x7

    aput-object v13, v8, v0

    const/16 v0, 0x8

    aput-object v15, v8, v0

    const/16 v0, 0x9

    aput-object v14, v8, v0

    const/16 v0, 0xa

    aput-object v12, v8, v0

    aput-object v10, v8, v6

    .line 36
    sput-object v8, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 36
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/RefUpdate$Result;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/RefUpdate$Result;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.lib.RefUpdate.Store (org.eclipse.jgit.lib.RefUpdate$Store)
.class abstract Lorg/eclipse/jgit/lib/RefUpdate$Store;
.super Ljava/lang/Object;
.source "RefUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RefUpdate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "Store"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 797
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/lib/RefUpdate$Store;)V
    .registers 2

    .line 797
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/RefUpdate$Store;-><init>()V

    return-void
.end method


# virtual methods
.method abstract execute(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
