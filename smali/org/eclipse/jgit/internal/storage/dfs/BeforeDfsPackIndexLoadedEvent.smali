###### Class org.eclipse.jgit.internal.storage.dfs.BeforeDfsPackIndexLoadedEvent (org.eclipse.jgit.internal.storage.dfs.BeforeDfsPackIndexLoadedEvent)
.class public Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedEvent;
.super Lorg/eclipse/jgit/events/RepositoryEvent;
.source "BeforeDfsPackIndexLoadedEvent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/events/RepositoryEvent<",
        "Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedListener;",
        ">;"
    }
.end annotation


# instance fields
.field private final pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)V
    .registers 2

    .line 31
    invoke-direct {p0}, Lorg/eclipse/jgit/events/RepositoryEvent;-><init>()V

    .line 32
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedEvent;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    return-void
.end method


# virtual methods
.method public bridge synthetic dispatch(Lorg/eclipse/jgit/events/RepositoryListener;)V
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedListener;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedEvent;->dispatch(Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedListener;)V

    return-void
.end method

.method public dispatch(Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedListener;)V
    .registers 2

    .line 53
    invoke-interface {p1, p0}, Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedListener;->onBeforeDfsPackIndexLoaded(Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedEvent;)V

    return-void
.end method

.method public getListenerType()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedListener;",
            ">;"
        }
    .end annotation

    .line 47
    const-class v0, Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedListener;

    return-object v0
.end method

.method public getPackFile()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;
    .registers 2

    .line 41
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedEvent;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    return-object v0
.end method
