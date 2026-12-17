###### Class org.eclipse.jgit.api.GitCommand (org.eclipse.jgit.api.GitCommand)
.class public abstract Lorg/eclipse/jgit/api/GitCommand;
.super Ljava/lang/Object;
.source "GitCommand.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private callable:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected final repo:Lorg/eclipse/jgit/lib/Repository;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/GitCommand;->callable:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 87
    iput-object p1, p0, Lorg/eclipse/jgit/api/GitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method


# virtual methods
.method public abstract call()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation
.end method

.method protected checkCallable()V
    .registers 6

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/api/GitCommand;->callable:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 123
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 124
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->commandWasCalledInTheWrongState:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 125
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 123
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/api/GitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method protected setCallable(Z)V
    .registers 3

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/api/GitCommand;->callable:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
