###### Class org.eclipse.jgit.events.ListenerList (org.eclipse.jgit.events.ListenerList)
.class public Lorg/eclipse/jgit/events/ListenerList;
.super Ljava/lang/Object;
.source "ListenerList.java"


# instance fields
.field private final lists:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lorg/eclipse/jgit/events/RepositoryListener;",
            ">;",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lorg/eclipse/jgit/events/ListenerHandle;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/events/ListenerList;->lists:Ljava/util/Map;

    return-void
.end method

.method private add(Lorg/eclipse/jgit/events/ListenerHandle;)V
    .registers 5

    .line 105
    iget-object v0, p0, Lorg/eclipse/jgit/events/ListenerList;->lists:Ljava/util/Map;

    iget-object v1, p1, Lorg/eclipse/jgit/events/ListenerHandle;->type:Ljava/lang/Class;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1f

    .line 109
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    .line 110
    iget-object v1, p0, Lorg/eclipse/jgit/events/ListenerList;->lists:Ljava/util/Map;

    iget-object v2, p1, Lorg/eclipse/jgit/events/ListenerHandle;->type:Ljava/lang/Class;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_1e

    goto :goto_1f

    :cond_1e
    move-object v0, v1

    .line 114
    :cond_1f
    :goto_1f
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public addConfigChangedListener(Lorg/eclipse/jgit/events/ConfigChangedListener;)Lorg/eclipse/jgit/events/ListenerHandle;
    .registers 3

    .line 68
    const-class v0, Lorg/eclipse/jgit/events/ConfigChangedListener;

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/events/ListenerList;->addListener(Ljava/lang/Class;Lorg/eclipse/jgit/events/RepositoryListener;)Lorg/eclipse/jgit/events/ListenerHandle;

    move-result-object p1

    return-object p1
.end method

.method public addIndexChangedListener(Lorg/eclipse/jgit/events/IndexChangedListener;)Lorg/eclipse/jgit/events/ListenerHandle;
    .registers 3

    .line 45
    const-class v0, Lorg/eclipse/jgit/events/IndexChangedListener;

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/events/ListenerList;->addListener(Ljava/lang/Class;Lorg/eclipse/jgit/events/RepositoryListener;)Lorg/eclipse/jgit/events/ListenerHandle;

    move-result-object p1

    return-object p1
.end method

.method public addListener(Ljava/lang/Class;Lorg/eclipse/jgit/events/RepositoryListener;)Lorg/eclipse/jgit/events/ListenerHandle;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/eclipse/jgit/events/RepositoryListener;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;TT;)",
            "Lorg/eclipse/jgit/events/ListenerHandle;"
        }
    .end annotation

    .line 82
    new-instance v0, Lorg/eclipse/jgit/events/ListenerHandle;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/events/ListenerHandle;-><init>(Lorg/eclipse/jgit/events/ListenerList;Ljava/lang/Class;Lorg/eclipse/jgit/events/RepositoryListener;)V

    .line 83
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/events/ListenerList;->add(Lorg/eclipse/jgit/events/ListenerHandle;)V

    return-object v0
.end method

.method public addRefsChangedListener(Lorg/eclipse/jgit/events/RefsChangedListener;)Lorg/eclipse/jgit/events/ListenerHandle;
    .registers 3

    .line 56
    const-class v0, Lorg/eclipse/jgit/events/RefsChangedListener;

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/events/ListenerList;->addListener(Ljava/lang/Class;Lorg/eclipse/jgit/events/RepositoryListener;)Lorg/eclipse/jgit/events/ListenerHandle;

    move-result-object p1

    return-object p1
.end method

.method public addWorkingTreeModifiedListener(Lorg/eclipse/jgit/events/WorkingTreeModifiedListener;)Lorg/eclipse/jgit/events/ListenerHandle;
    .registers 3

    .line 34
    const-class v0, Lorg/eclipse/jgit/events/WorkingTreeModifiedListener;

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/events/ListenerList;->addListener(Ljava/lang/Class;Lorg/eclipse/jgit/events/RepositoryListener;)Lorg/eclipse/jgit/events/ListenerHandle;

    move-result-object p1

    return-object p1
.end method

.method public dispatch(Lorg/eclipse/jgit/events/RepositoryEvent;)V
    .registers 4

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/events/ListenerList;->lists:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/eclipse/jgit/events/RepositoryEvent;->getListenerType()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_25

    .line 99
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_19

    goto :goto_25

    :cond_19
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/events/ListenerHandle;

    .line 100
    iget-object v1, v1, Lorg/eclipse/jgit/events/ListenerHandle;->listener:Lorg/eclipse/jgit/events/RepositoryListener;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/events/RepositoryEvent;->dispatch(Lorg/eclipse/jgit/events/RepositoryListener;)V

    goto :goto_12

    :cond_25
    :goto_25
    return-void
.end method

.method remove(Lorg/eclipse/jgit/events/ListenerHandle;)V
    .registers 4

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/events/ListenerList;->lists:Ljava/util/Map;

    iget-object v1, p1, Lorg/eclipse/jgit/events/ListenerHandle;->type:Ljava/lang/Class;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_f

    .line 120
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_f
    return-void
.end method
