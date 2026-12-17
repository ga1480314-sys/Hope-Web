###### Class org.eclipse.jgit.events.ConfigChangedEvent (org.eclipse.jgit.events.ConfigChangedEvent)
.class public Lorg/eclipse/jgit/events/ConfigChangedEvent;
.super Lorg/eclipse/jgit/events/RepositoryEvent;
.source "ConfigChangedEvent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/events/RepositoryEvent<",
        "Lorg/eclipse/jgit/events/ConfigChangedListener;",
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
.method public dispatch(Lorg/eclipse/jgit/events/ConfigChangedListener;)V
    .registers 2

    .line 26
    invoke-interface {p1, p0}, Lorg/eclipse/jgit/events/ConfigChangedListener;->onConfigChanged(Lorg/eclipse/jgit/events/ConfigChangedEvent;)V

    return-void
.end method

.method public bridge synthetic dispatch(Lorg/eclipse/jgit/events/RepositoryListener;)V
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/events/ConfigChangedListener;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/events/ConfigChangedEvent;->dispatch(Lorg/eclipse/jgit/events/ConfigChangedListener;)V

    return-void
.end method

.method public getListenerType()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lorg/eclipse/jgit/events/ConfigChangedListener;",
            ">;"
        }
    .end annotation

    .line 20
    const-class v0, Lorg/eclipse/jgit/events/ConfigChangedListener;

    return-object v0
.end method
