###### Class org.eclipse.jgit.internal.storage.dfs.DfsReftableStack (org.eclipse.jgit.internal.storage.dfs.DfsReftableStack)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;
.super Ljava/lang/Object;
.source "DfsReftableStack.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;",
            ">;"
        }
    .end annotation
.end field

.field private final tables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(I)V
    .registers 3

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->files:Ljava/util/List;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->tables:Ljava/util/List;

    return-void
.end method

.method public static open(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Ljava/util/List;)Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;-><init>(I)V

    .line 42
    :try_start_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_14

    return-object v0

    :cond_14
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    .line 43
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->files:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->tables:Ljava/util/List;

    invoke-virtual {v1, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->open(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_28
    .catchall {:try_start_9 .. :try_end_28} :catchall_29

    goto :goto_d

    :catchall_29
    move-exception p0

    .line 50
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->close()V

    .line 52
    throw p0
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->tables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    .line 88
    :try_start_13
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_16} :catch_6

    goto :goto_6
.end method

.method public files()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->files:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public readers()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->tables:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
