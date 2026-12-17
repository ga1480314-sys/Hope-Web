###### Class org.eclipse.jgit.events.IndexChangedEvent (org.eclipse.jgit.events.IndexChangedEvent)
.class public Lorg/eclipse/jgit/events/IndexChangedEvent;
.super Lorg/eclipse/jgit/events/RepositoryEvent;
.source "IndexChangedEvent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/events/RepositoryEvent<",
        "Lorg/eclipse/jgit/events/IndexChangedListener;",
        ">;"
    }
.end annotation


# instance fields
.field private internal:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    .line 27
    invoke-direct {p0}, Lorg/eclipse/jgit/events/RepositoryEvent;-><init>()V

    .line 28
    iput-boolean p1, p0, Lorg/eclipse/jgit/events/IndexChangedEvent;->internal:Z

    return-void
.end method


# virtual methods
.method public dispatch(Lorg/eclipse/jgit/events/IndexChangedListener;)V
    .registers 2

    .line 48
    invoke-interface {p1, p0}, Lorg/eclipse/jgit/events/IndexChangedListener;->onIndexChanged(Lorg/eclipse/jgit/events/IndexChangedEvent;)V

    return-void
.end method

.method public bridge synthetic dispatch(Lorg/eclipse/jgit/events/RepositoryListener;)V
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/events/IndexChangedListener;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/events/IndexChangedEvent;->dispatch(Lorg/eclipse/jgit/events/IndexChangedListener;)V

    return-void
.end method

.method public getListenerType()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lorg/eclipse/jgit/events/IndexChangedListener;",
            ">;"
        }
    .end annotation

    .line 42
    const-class v0, Lorg/eclipse/jgit/events/IndexChangedListener;

    return-object v0
.end method

.method public isInternal()Z
    .registers 2

    .line 36
    iget-boolean v0, p0, Lorg/eclipse/jgit/events/IndexChangedEvent;->internal:Z

    return v0
.end method
