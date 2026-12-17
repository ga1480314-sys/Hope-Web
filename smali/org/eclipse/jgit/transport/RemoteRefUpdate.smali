###### Class org.eclipse.jgit.transport.RemoteRefUpdate (org.eclipse.jgit.transport.RemoteRefUpdate)
.class public Lorg/eclipse/jgit/transport/RemoteRefUpdate;
.super Ljava/lang/Object;
.source "RemoteRefUpdate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;
    }
.end annotation


# instance fields
.field private expectedOldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

.field private fastForward:Z

.field private final forceUpdate:Z

.field private final localDb:Lorg/eclipse/jgit/lib/Repository;

.field private localUpdate:Lorg/eclipse/jgit/lib/RefUpdate;

.field private message:Ljava/lang/String;

.field private final newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final remoteName:Ljava/lang/String;

.field private final srcRef:Ljava/lang/String;

.field private status:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

.field private final trackingRefUpdate:Lorg/eclipse/jgit/transport/TrackingRefUpdate;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_7

    .line 164
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    goto :goto_b

    .line 165
    :cond_7
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    :goto_b
    move-object v4, v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move v6, p4

    move-object v7, p5

    move-object v8, p6

    .line 166
    invoke-direct/range {v1 .. v8}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;ZLjava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;ZLjava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p4, :cond_92

    const/4 v0, 0x1

    if-nez p3, :cond_20

    if-nez p2, :cond_b

    goto :goto_20

    .line 265
    :cond_b
    new-instance p1, Ljava/io/IOException;

    .line 266
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->sourceRefDoesntResolveToAnyObject:Ljava/lang/String;

    new-array p4, v0, [Ljava/lang/Object;

    const/4 p5, 0x0

    aput-object p2, p4, p5

    .line 265
    invoke-static {p3, p4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_20
    :goto_20
    const/4 v1, 0x0

    if-eqz p2, :cond_26

    .line 269
    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->srcRef:Ljava/lang/String;

    goto :goto_3b

    :cond_26
    if-eqz p3, :cond_39

    .line 270
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p2

    if-nez p2, :cond_39

    .line 271
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->srcRef:Ljava/lang/String;

    goto :goto_3b

    .line 273
    :cond_39
    iput-object v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->srcRef:Ljava/lang/String;

    :goto_3b
    if-eqz p3, :cond_40

    .line 276
    iput-object p3, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    goto :goto_46

    .line 278
    :cond_40
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 280
    :goto_46
    iput-object p4, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->remoteName:Ljava/lang/String;

    .line 281
    iput-boolean p5, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->forceUpdate:Z

    if-eqz p6, :cond_87

    if-eqz p1, :cond_87

    .line 283
    invoke-virtual {p1, p6}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->localUpdate:Lorg/eclipse/jgit/lib/RefUpdate;

    .line 284
    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    .line 285
    iget-object p2, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->localUpdate:Lorg/eclipse/jgit/lib/RefUpdate;

    const-string p3, "push"

    invoke-virtual {p2, p3, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 286
    iget-object p2, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->localUpdate:Lorg/eclipse/jgit/lib/RefUpdate;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 287
    new-instance p2, Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    const/4 v1, 0x1

    .line 291
    iget-object p3, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->localUpdate:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/RefUpdate;->getOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    if-eqz p3, :cond_77

    .line 292
    iget-object p3, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->localUpdate:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/RefUpdate;->getOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    goto :goto_7b

    .line 293
    :cond_77
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    :goto_7b
    move-object v4, p3

    .line 294
    iget-object v5, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    move-object v0, p2

    move-object v2, p4

    move-object v3, p6

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;-><init>(ZLjava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 287
    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->trackingRefUpdate:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    goto :goto_89

    .line 296
    :cond_87
    iput-object v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->trackingRefUpdate:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    .line 297
    :goto_89
    iput-object p1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->localDb:Lorg/eclipse/jgit/lib/Repository;

    .line 298
    iput-object p7, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->expectedOldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 299
    sget-object p1, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->status:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    return-void

    .line 263
    :cond_92
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->remoteNameCannotBeNull:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/Ref;Ljava/lang/String;ZLjava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_9

    .line 210
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    goto :goto_a

    :cond_9
    move-object v4, v0

    :goto_a
    if-eqz p2, :cond_10

    .line 211
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    :cond_10
    move-object v5, v0

    move-object v2, p0

    move-object v3, p1

    move-object v6, p3

    move v7, p4

    move-object v8, p5

    move-object/from16 v9, p6

    .line 212
    invoke-direct/range {v2 .. v9}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;ZLjava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/transport/RemoteRefUpdate;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 321
    iget-object v1, p1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->localDb:Lorg/eclipse/jgit/lib/Repository;

    iget-object v2, p1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->srcRef:Ljava/lang/String;

    iget-object v3, p1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->remoteName:Ljava/lang/String;

    iget-boolean v4, p1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->forceUpdate:Z

    .line 322
    iget-object p1, p1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->trackingRefUpdate:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    .line 323
    :cond_e
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->getLocalName()Ljava/lang/String;

    move-result-object p1

    :goto_12
    move-object v5, p1

    move-object v0, p0

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method


# virtual methods
.method public getExpectedOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 333
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->expectedOldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    .line 444
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 353
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getRemoteName()Ljava/lang/String;
    .registers 2

    .line 371
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->remoteName:Ljava/lang/String;

    return-object v0
.end method

.method public getSrcRef()Ljava/lang/String;
    .registers 2

    .line 393
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->srcRef:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;
    .registers 2

    .line 422
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->status:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    return-object v0
.end method

.method public getTrackingRefUpdate()Lorg/eclipse/jgit/transport/TrackingRefUpdate;
    .registers 2

    .line 380
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->trackingRefUpdate:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    return-object v0
.end method

.method public hasTrackingRefUpdate()Z
    .registers 2

    .line 403
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->trackingRefUpdate:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isDelete()Z
    .registers 3

    .line 362
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    return v0
.end method

.method public isExpectingOldObjectId()Z
    .registers 2

    .line 344
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->expectedOldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isFastForward()Z
    .registers 2

    .line 433
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->fastForward:Z

    return v0
.end method

.method public isForceUpdate()Z
    .registers 2

    .line 413
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->forceUpdate:Z

    return v0
.end method

.method setExpectedOldObjectId(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 2

    .line 448
    iput-object p1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->expectedOldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method setFastForward(Z)V
    .registers 2

    .line 456
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->fastForward:Z

    return-void
.end method

.method setMessage(Ljava/lang/String;)V
    .registers 2

    .line 460
    iput-object p1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->message:Ljava/lang/String;

    return-void
.end method

.method setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V
    .registers 2

    .line 452
    iput-object p1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->status:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 482
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RemoteRefUpdate[remoteName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 483
    iget-object v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->remoteName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    .line 484
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 485
    iget-object v2, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->status:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 486
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 487
    iget-object v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->expectedOldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    const-string v2, "(null)"

    if-eqz v1, :cond_28

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v1

    goto :goto_29

    :cond_28
    move-object v1, v2

    :goto_29
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "..."

    .line 488
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 489
    iget-object v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v1, :cond_3b

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    :cond_3b
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 490
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->fastForward:Z

    const-string v2, ""

    if-eqz v1, :cond_48

    const-string v1, ", fastForward"

    goto :goto_49

    :cond_48
    move-object v1, v2

    :goto_49
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", srcRef="

    .line 491
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->srcRef:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 492
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->forceUpdate:Z

    if-eqz v1, :cond_5f

    const-string v2, ", forceUpdate"

    :cond_5f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", message="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 493
    iget-object v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->message:Ljava/lang/String;

    if-eqz v1, :cond_83

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->message:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_85

    :cond_83
    const-string v1, "null"

    :goto_85
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 482
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected updateTrackingRef(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 472
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->isDelete()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 473
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->trackingRefUpdate:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->localUpdate:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->delete(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    goto :goto_1d

    .line 475
    :cond_12
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->trackingRefUpdate:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->localUpdate:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    :goto_1d
    return-void
.end method

###### Class org.eclipse.jgit.transport.RemoteRefUpdate.Status (org.eclipse.jgit.transport.RemoteRefUpdate$Status)
.class public final enum Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;
.super Ljava/lang/Enum;
.source "RemoteRefUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/RemoteRefUpdate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AWAITING_REPORT:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

.field public static final enum NON_EXISTING:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

.field public static final enum NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

.field public static final enum OK:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

.field public static final enum REJECTED_NODELETE:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

.field public static final enum REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

.field public static final enum REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

.field public static final enum REJECTED_REMOTE_CHANGED:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

.field public static final enum UP_TO_DATE:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 43
    new-instance v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const-string v1, "NOT_ATTEMPTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;-><init>(Ljava/lang/String;I)V

    .line 47
    sput-object v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    .line 49
    new-instance v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const-string v3, "UP_TO_DATE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;-><init>(Ljava/lang/String;I)V

    .line 52
    sput-object v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->UP_TO_DATE:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    .line 54
    new-instance v3, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const-string v5, "REJECTED_NONFASTFORWARD"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;-><init>(Ljava/lang/String;I)V

    .line 58
    sput-object v3, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    .line 60
    new-instance v5, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const-string v7, "REJECTED_NODELETE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;-><init>(Ljava/lang/String;I)V

    .line 64
    sput-object v5, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_NODELETE:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    .line 66
    new-instance v7, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const-string v9, "REJECTED_REMOTE_CHANGED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;-><init>(Ljava/lang/String;I)V

    .line 70
    sput-object v7, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_REMOTE_CHANGED:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    .line 72
    new-instance v9, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const-string v11, "REJECTED_OTHER_REASON"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;-><init>(Ljava/lang/String;I)V

    .line 76
    sput-object v9, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    .line 78
    new-instance v11, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const-string v13, "NON_EXISTING"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;-><init>(Ljava/lang/String;I)V

    .line 82
    sput-object v11, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->NON_EXISTING:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    .line 84
    new-instance v13, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const-string v15, "AWAITING_REPORT"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;-><init>(Ljava/lang/String;I)V

    .line 88
    sput-object v13, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->AWAITING_REPORT:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    .line 90
    new-instance v15, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const-string v14, "OK"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;-><init>(Ljava/lang/String;I)V

    .line 93
    sput-object v15, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->OK:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const/16 v14, 0x9

    new-array v14, v14, [Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    aput-object v0, v14, v2

    aput-object v1, v14, v4

    aput-object v3, v14, v6

    aput-object v5, v14, v8

    aput-object v7, v14, v10

    const/4 v0, 0x5

    aput-object v9, v14, v0

    const/4 v0, 0x6

    aput-object v11, v14, v0

    const/4 v0, 0x7

    aput-object v13, v14, v0

    aput-object v15, v14, v12

    .line 42
    sput-object v14, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
