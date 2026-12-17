###### Class org.eclipse.jgit.events.RepositoryEvent (org.eclipse.jgit.events.RepositoryEvent)
.class public abstract Lorg/eclipse/jgit/events/RepositoryEvent;
.super Ljava/lang/Object;
.source "RepositoryEvent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/eclipse/jgit/events/RepositoryListener;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private repository:Lorg/eclipse/jgit/lib/Repository;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract dispatch(Lorg/eclipse/jgit/events/RepositoryListener;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public abstract getListenerType()Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end method

.method public getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 46
    iget-object v0, p0, Lorg/eclipse/jgit/events/RepositoryEvent;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method public setRepository(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 36
    iget-object v0, p0, Lorg/eclipse/jgit/events/RepositoryEvent;->repository:Lorg/eclipse/jgit/lib/Repository;

    if-nez v0, :cond_6

    .line 37
    iput-object p1, p0, Lorg/eclipse/jgit/events/RepositoryEvent;->repository:Lorg/eclipse/jgit/lib/Repository;

    :cond_6
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 68
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 69
    iget-object v1, p0, Lorg/eclipse/jgit/events/RepositoryEvent;->repository:Lorg/eclipse/jgit/lib/Repository;

    if-nez v1, :cond_d

    return-object v0

    .line 71
    :cond_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/events/RepositoryEvent;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
