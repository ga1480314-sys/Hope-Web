###### Class org.eclipse.jgit.events.WorkingTreeModifiedEvent (org.eclipse.jgit.events.WorkingTreeModifiedEvent)
.class public Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;
.super Lorg/eclipse/jgit/events/RepositoryEvent;
.source "WorkingTreeModifiedEvent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/events/RepositoryEvent<",
        "Lorg/eclipse/jgit/events/WorkingTreeModifiedListener;",
        ">;"
    }
.end annotation


# instance fields
.field private deleted:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private modified:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Collection;Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Lorg/eclipse/jgit/events/RepositoryEvent;-><init>()V

    .line 43
    iput-object p1, p0, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->modified:Ljava/util/Collection;

    .line 44
    iput-object p2, p0, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->deleted:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method public bridge synthetic dispatch(Lorg/eclipse/jgit/events/RepositoryListener;)V
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/events/WorkingTreeModifiedListener;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->dispatch(Lorg/eclipse/jgit/events/WorkingTreeModifiedListener;)V

    return-void
.end method

.method public dispatch(Lorg/eclipse/jgit/events/WorkingTreeModifiedListener;)V
    .registers 2

    .line 99
    invoke-interface {p1, p0}, Lorg/eclipse/jgit/events/WorkingTreeModifiedListener;->onWorkingTreeModified(Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;)V

    return-void
.end method

.method public getDeleted()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->deleted:Ljava/util/Collection;

    if-nez v0, :cond_a

    .line 84
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 85
    iput-object v0, p0, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->deleted:Ljava/util/Collection;

    :cond_a
    return-object v0
.end method

.method public getListenerType()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lorg/eclipse/jgit/events/WorkingTreeModifiedListener;",
            ">;"
        }
    .end annotation

    .line 93
    const-class v0, Lorg/eclipse/jgit/events/WorkingTreeModifiedListener;

    return-object v0
.end method

.method public getModified()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->modified:Ljava/util/Collection;

    if-nez v0, :cond_a

    .line 68
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 69
    iput-object v0, p0, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->modified:Ljava/util/Collection;

    :cond_a
    return-object v0
.end method

.method public isEmpty()Z
    .registers 2

    .line 54
    iget-object v0, p0, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->modified:Ljava/util/Collection;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 55
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->deleted:Ljava/util/Collection;

    if-eqz v0, :cond_17

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    return v0

    :cond_17
    :goto_17
    const/4 v0, 0x1

    return v0
.end method
