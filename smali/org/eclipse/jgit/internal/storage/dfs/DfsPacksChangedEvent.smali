###### Class org.eclipse.jgit.internal.storage.dfs.DfsPacksChangedEvent (org.eclipse.jgit.internal.storage.dfs.DfsPacksChangedEvent)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedEvent;
.super Lorg/eclipse/jgit/events/RepositoryEvent;
.source "DfsPacksChangedEvent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/events/RepositoryEvent<",
        "Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedListener;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Lorg/eclipse/jgit/events/RepositoryEvent;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic dispatch(Lorg/eclipse/jgit/events/RepositoryListener;)V
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedListener;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedEvent;->dispatch(Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedListener;)V

    return-void
.end method

.method public dispatch(Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedListener;)V
    .registers 2

    .line 30
    invoke-interface {p1, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedListener;->onPacksChanged(Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedEvent;)V

    return-void
.end method

.method public getListenerType()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedListener;",
            ">;"
        }
    .end annotation

    .line 24
    const-class v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedListener;

    return-object v0
.end method
