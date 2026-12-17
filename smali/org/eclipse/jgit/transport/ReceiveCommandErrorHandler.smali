###### Class org.eclipse.jgit.transport.ReceiveCommandErrorHandler (org.eclipse.jgit.transport.ReceiveCommandErrorHandler)
.class public interface abstract Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;
.super Ljava/lang/Object;
.source "ReceiveCommandErrorHandler.java"


# virtual methods
.method public handleBatchRefUpdateException(Ljava/util/List;Ljava/io/IOException;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;",
            "Ljava/io/IOException;",
            ")V"
        }
    .end annotation

    .line 77
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 78
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v1, v2, :cond_4

    .line 79
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->reject(Ljava/io/IOException;)V

    goto :goto_4
.end method

.method public handleFastForwardCheckException(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/io/IOException;)V
    .registers 4

    .line 60
    instance-of v0, p2, Lorg/eclipse/jgit/errors/MissingObjectException;

    if-eqz v0, :cond_e

    .line 61
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto :goto_13

    .line 63
    :cond_e
    sget-object p2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    :goto_13
    return-void
.end method

.method public handleNewIdValidationException(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/io/IOException;)V
    .registers 4

    .line 34
    sget-object p2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    return-void
.end method

.method public handleOldIdValidationException(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/io/IOException;)V
    .registers 4

    .line 47
    sget-object p2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    return-void
.end method
