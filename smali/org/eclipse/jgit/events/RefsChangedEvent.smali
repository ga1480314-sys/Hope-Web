###### Class org.eclipse.jgit.events.RefsChangedEvent (org.eclipse.jgit.events.RefsChangedEvent)
.class public Lorg/eclipse/jgit/events/RefsChangedEvent;
.super Lorg/eclipse/jgit/events/RepositoryEvent;
.source "RefsChangedEvent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/events/RepositoryEvent<",
        "Lorg/eclipse/jgit/events/RefsChangedListener;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Lorg/eclipse/jgit/events/RepositoryEvent;-><init>()V

    return-void
.end method


# virtual methods
.method public dispatch(Lorg/eclipse/jgit/events/RefsChangedListener;)V
    .registers 2

    .line 26
    invoke-interface {p1, p0}, Lorg/eclipse/jgit/events/RefsChangedListener;->onRefsChanged(Lorg/eclipse/jgit/events/RefsChangedEvent;)V

    return-void
.end method

.method public bridge synthetic dispatch(Lorg/eclipse/jgit/events/RepositoryListener;)V
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/events/RefsChangedListener;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/events/RefsChangedEvent;->dispatch(Lorg/eclipse/jgit/events/RefsChangedListener;)V

    return-void
.end method

.method public getListenerType()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lorg/eclipse/jgit/events/RefsChangedListener;",
            ">;"
        }
    .end annotation

    .line 20
    const-class v0, Lorg/eclipse/jgit/events/RefsChangedListener;

    return-object v0
.end method
